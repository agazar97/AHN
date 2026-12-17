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
    LDI16 RP2,0x0817 ; LDI16 RP2,2071
.org 0x100F
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1011
    INC16 RP0 ; INC16 RP0
.org 0x1013
    DEC16 RP2 ; DEC16 RP2
.org 0x1015
    BNE -8 ; BNE __clear
.org 0x1017
    CALL 0x102F ; CALL 4143
.org 0x101A
    CALL 0x1149 ; CALL 4425
.org 0x101D
    CALL 0x1243 ; CALL 4675
.org 0x1020
    CALL 0x1AAE ; CALL 6830
.org 0x1023
    CALL 0x1FFE ; CALL 8190
.org 0x1026
    CALL 0x222A ; CALL 8746
.org 0x1029
    CALL 0x1072 ; CALL 4210
.org 0x102C
    HALT ; HALT
.org 0x102D
    JR -3 ; JR __stop
.org 0x102F
    RET ; main.c:14      RET
.org 0x1030
    LDI16 RP1,0x000A ; main.c:18      LDI16 RP1,10
.org 0x1034
    SUB16 RP3,RP1 ; main.c:19      SUB16 RP3,RP1
.org 0x1036
    LDI16 RP1,0xA000 ; main.c:20      LDI16 RP1,0xA000
.org 0x103A
    CMP16 RP3,RP1 ; main.c:21      CMP16 RP3,RP1
.org 0x103C
    BHS +3 ; main.c:22      BHS +3
.org 0x103E
    JMP 0x1142 ; main.c:23      JMP __frame_fault
.org 0x1041
    LDS16 RP0,[SP+2] ; main.c:24      LDS16 RP0,[SP+2]
.org 0x1044
    STXI16 [RP3+0],RP0 ; main.c:25      STXI16 [RP3+0],RP0
.org 0x1047
    LDXI16 RP0,[RP3+0] ; main.c:28      LDXI16 RP0,[RP3+0]
.org 0x104A
    LDI16 RP1,0x0010 ; main.c:29      LDI16 RP1,16
.org 0x104E
    ADD16 RP0,RP1 ; main.c:30      ADD16 RP0,RP1
.org 0x1050
    LDX16 RP0,[RP0] ; main.c:31      LDX16 RP0,[RP0]
.org 0x1052
    PUSH16 RP0 ; main.c:32      PUSH16 RP0
.org 0x1054
    LDXI16 RP0,[RP3+0] ; main.c:33      LDXI16 RP0,[RP3+0]
.org 0x1057
    PUSH16 RP0 ; main.c:34      PUSH16 RP0
.org 0x1059
    CALL 0x1515 ; main.c:35      CALL c_7374726C656E
.org 0x105C
    ADJSP +2 ; main.c:36      ADJSP +2
.org 0x105E
    MOV16 RP1,RP0 ; main.c:37      MOV16 RP1,RP0
.org 0x1060
    POP16 RP0 ; main.c:38      POP16 RP0
.org 0x1062
    ADD16 RP0,RP1 ; main.c:39      ADD16 RP0,RP1
.org 0x1064
    JMP 0x106B ; main.c:40      JMP L_1
.org 0x1067
    LDI16 RP0,0x0000 ; main.c:42      LDI16 RP0,0
.org 0x106B
    LDI16 RP1,0x000A ; main.c:44      LDI16 RP1,10
.org 0x106F
    ADD16 RP3,RP1 ; main.c:45      ADD16 RP3,RP1
.org 0x1071
    RET ; main.c:46      RET
.org 0x1072
    LDI16 RP1,0x000A ; main.c:50      LDI16 RP1,10
.org 0x1076
    SUB16 RP3,RP1 ; main.c:51      SUB16 RP3,RP1
.org 0x1078
    LDI16 RP1,0xA000 ; main.c:52      LDI16 RP1,0xA000
.org 0x107C
    CMP16 RP3,RP1 ; main.c:53      CMP16 RP3,RP1
.org 0x107E
    BHS +3 ; main.c:54      BHS +3
.org 0x1080
    JMP 0x1142 ; main.c:55      JMP __frame_fault
.org 0x1083
    LDI16 RP0,0x0001 ; main.c:58      LDI16 RP0,0x0001
.org 0x1087
    PUSH16 RP0 ; main.c:59      PUSH16 RP0
.org 0x1089
    LDI16 RP0,0x0014 ; main.c:60      LDI16 RP0,0x0014
.org 0x108D
    PUSH16 RP0 ; main.c:61      PUSH16 RP0
.org 0x108F
    CALL 0x239B ; main.c:62      CALL c_63616C6C6F63
.org 0x1092
    ADJSP +4 ; main.c:63      ADJSP +4
.org 0x1094
    STXI16 [RP3+0],RP0 ; main.c:64      STXI16 [RP3+0],RP0
.org 0x1097
    LDXI16 RP0,[RP3+0] ; main.c:67      LDXI16 RP0,[RP3+0]
.org 0x109A
    OR R0,R1 ; main.c:68      OR R0,R1
.org 0x109C
    LDI16 RP0,0x0000 ; main.c:69      LDI16 RP0,0
.org 0x10A0
    BNE +2 ; main.c:70      BNE +2
.org 0x10A2
    INC16 RP0 ; main.c:71      INC16 RP0
.org 0x10A4
    OR R0,R1 ; main.c:72      OR R0,R1
.org 0x10A6
    BNE +3 ; main.c:73      BNE +3
.org 0x10A8
    JMP 0x10B2 ; main.c:74      JMP L_8
.org 0x10AB
    LDI16 RP0,0xFFFF ; main.c:75      LDI16 RP0,0xFFFF
.org 0x10AF
    JMP 0x113B ; main.c:76      JMP L_4
.org 0x10B2
    LDXI16 RP0,[RP3+0] ; main.c:79      LDXI16 RP0,[RP3+0]
.org 0x10B5
    PUSH16 RP0 ; main.c:80      PUSH16 RP0
.org 0x10B7
    LDI16 RP0,0x1145 ; main.c:81      LDI16 RP0,str_0
.org 0x10BB
    PUSH16 RP0 ; main.c:82      PUSH16 RP0
.org 0x10BD
    CALL 0x114A ; main.c:83      CALL c_66696C6C5F7061636B6574
.org 0x10C0
    ADJSP +4 ; main.c:84      ADJSP +4
.org 0x10C2
    LDXI16 RP0,[RP3+0] ; main.c:86      LDXI16 RP0,[RP3+0]
.org 0x10C5
    PUSH16 RP0 ; main.c:87      PUSH16 RP0
.org 0x10C7
    LDI16 RP0,0x001C ; main.c:88      LDI16 RP0,0x001C
.org 0x10CB
    PUSH16 RP0 ; main.c:89      PUSH16 RP0
.org 0x10CD
    CALL 0x2478 ; main.c:90      CALL c_7265616C6C6F63
.org 0x10D0
    ADJSP +4 ; main.c:91      ADJSP +4
.org 0x10D2
    STXI16 [RP3+2],RP0 ; main.c:92      STXI16 [RP3+2],RP0
.org 0x10D5
    LDXI16 RP0,[RP3+2] ; main.c:95      LDXI16 RP0,[RP3+2]
.org 0x10D8
    OR R0,R1 ; main.c:96      OR R0,R1
.org 0x10DA
    LDI16 RP0,0x0000 ; main.c:97      LDI16 RP0,0
.org 0x10DE
    BNE +2 ; main.c:98      BNE +2
.org 0x10E0
    INC16 RP0 ; main.c:99      INC16 RP0
.org 0x10E2
    OR R0,R1 ; main.c:100      OR R0,R1
.org 0x10E4
    BNE +3 ; main.c:101      BNE +3
.org 0x10E6
    JMP 0x10FA ; main.c:102      JMP L_11
.org 0x10E9
    LDXI16 RP0,[RP3+0] ; main.c:104      LDXI16 RP0,[RP3+0]
.org 0x10EC
    PUSH16 RP0 ; main.c:105      PUSH16 RP0
.org 0x10EE
    CALL 0x2590 ; main.c:106      CALL c_66726565
.org 0x10F1
    ADJSP +2 ; main.c:107      ADJSP +2
.org 0x10F3
    LDI16 RP0,0xFFFE ; main.c:109      LDI16 RP0,0xFFFE
.org 0x10F7
    JMP 0x113B ; main.c:110      JMP L_4
.org 0x10FA
    LDI16 RP0,0x8000 ; main.c:114      LDI16 RP0,c_6C617374
.org 0x10FE
    PUSH16 RP0 ; main.c:115      PUSH16 RP0
.org 0x1100
    LDXI16 RP0,[RP3+2] ; main.c:116      LDXI16 RP0,[RP3+2]
.org 0x1103
    MOV16 RP1,RP0 ; main.c:117      MOV16 RP1,RP0
.org 0x1105
    POP16 RP0 ; main.c:118      POP16 RP0
.org 0x1107
    PUSH16 RP0 ; main.c:119      PUSH16 RP0
.org 0x1109
    PUSH16 RP3 ; main.c:120      PUSH16 RP3
.org 0x110B
    LDI16 RP2,0x0014 ; main.c:121      LDI16 RP2,20
.org 0x110F
    LDX R6,[RP1] ; main.c:123      LDX R6,[RP1]
.org 0x1111
    STX [RP0],R6 ; main.c:124      STX [RP0],R6
.org 0x1113
    INC16 RP0 ; main.c:125      INC16 RP0
.org 0x1115
    INC16 RP1 ; main.c:126      INC16 RP1
.org 0x1117
    DEC16 RP2 ; main.c:127      DEC16 RP2
.org 0x1119
    BNE -12 ; main.c:128      BNE L_14
.org 0x111B
    POP16 RP3 ; main.c:129      POP16 RP3
.org 0x111D
    POP16 RP0 ; main.c:130      POP16 RP0
.org 0x111F
    LDXI16 RP0,[RP3+2] ; main.c:132      LDXI16 RP0,[RP3+2]
.org 0x1122
    PUSH16 RP0 ; main.c:133      PUSH16 RP0
.org 0x1124
    CALL 0x2590 ; main.c:134      CALL c_66726565
.org 0x1127
    ADJSP +2 ; main.c:135      ADJSP +2
.org 0x1129
    LDI16 RP0,0x8000 ; main.c:137      LDI16 RP0,c_6C617374
.org 0x112D
    PUSH16 RP0 ; main.c:138      PUSH16 RP0
.org 0x112F
    CALL 0x1030 ; main.c:139      CALL fn_packet_score_16
.org 0x1132
    ADJSP +2 ; main.c:140      ADJSP +2
.org 0x1134
    JMP 0x113B ; main.c:141      JMP L_4
.org 0x1137
    LDI16 RP0,0x0000 ; main.c:143      LDI16 RP0,0
.org 0x113B
    LDI16 RP1,0x000A ; main.c:145      LDI16 RP1,10
.org 0x113F
    ADD16 RP3,RP1 ; main.c:146      ADD16 RP3,RP1
.org 0x1141
    RET ; main.c:147      RET
.org 0x1142
    HALT ; main.c:149      HALT
.org 0x1143
    JR -3 ; main.c:150      JR __frame_fault
.org 0x1145
    .byte 0x61,0x68,0x6E,0x00
.org 0x1149
    RET ; packet.c:11      RET
.org 0x114A
    LDI16 RP1,0x000A ; packet.c:15      LDI16 RP1,10
.org 0x114E
    SUB16 RP3,RP1 ; packet.c:16      SUB16 RP3,RP1
.org 0x1150
    LDI16 RP1,0xA000 ; packet.c:17      LDI16 RP1,0xA000
.org 0x1154
    CMP16 RP3,RP1 ; packet.c:18      CMP16 RP3,RP1
.org 0x1156
    BHS +3 ; packet.c:19      BHS +3
.org 0x1158
    JMP 0x123B ; packet.c:20      JMP __frame_fault
.org 0x115B
    LDS16 RP0,[SP+4] ; packet.c:21      LDS16 RP0,[SP+4]
.org 0x115E
    STXI16 [RP3+0],RP0 ; packet.c:22      STXI16 [RP3+0],RP0
.org 0x1161
    LDS16 RP0,[SP+2] ; packet.c:23      LDS16 RP0,[SP+2]
.org 0x1164
    STXI16 [RP3+2],RP0 ; packet.c:24      STXI16 [RP3+2],RP0
.org 0x1167
    LDXI16 RP0,[RP3+0] ; packet.c:27      LDXI16 RP0,[RP3+0]
.org 0x116A
    PUSH16 RP0 ; packet.c:28      PUSH16 RP0
.org 0x116C
    LDXI16 RP0,[RP3+2] ; packet.c:29      LDXI16 RP0,[RP3+2]
.org 0x116F
    PUSH16 RP0 ; packet.c:30      PUSH16 RP0
.org 0x1171
    CALL 0x1567 ; packet.c:31      CALL c_737472637079
.org 0x1174
    ADJSP +4 ; packet.c:32      ADJSP +4
.org 0x1176
    LDXI16 RP0,[RP3+0] ; packet.c:34      LDXI16 RP0,[RP3+0]
.org 0x1179
    STXI16 [RP3+4],RP0 ; packet.c:35      STXI16 [RP3+4],RP0
.org 0x117C
    LDXI16 RP0,[RP3+4] ; packet.c:38      LDXI16 RP0,[RP3+4]
.org 0x117F
    LDX R0,[RP0] ; packet.c:39      LDX R0,[RP0]
.org 0x1181
    LDI R1,0x00 ; packet.c:40      LDI R1,0
.org 0x1184
    OR R0,R1 ; packet.c:41      OR R0,R1
.org 0x1186
    BNE +3 ; packet.c:42      BNE +3
.org 0x1188
    JMP 0x11B1 ; packet.c:43      JMP L_8
.org 0x118B
    LDXI16 RP0,[RP3+4] ; packet.c:45      LDXI16 RP0,[RP3+4]
.org 0x118E
    PUSH16 RP0 ; packet.c:46      PUSH16 RP0
.org 0x1190
    LDXI16 RP0,[RP3+4] ; packet.c:47      LDXI16 RP0,[RP3+4]
.org 0x1193
    LDX R0,[RP0] ; packet.c:48      LDX R0,[RP0]
.org 0x1195
    LDI R1,0x00 ; packet.c:49      LDI R1,0
.org 0x1198
    PUSH16 RP0 ; packet.c:50      PUSH16 RP0
.org 0x119A
    CALL 0x1FB6 ; packet.c:51      CALL c_746F7570706572
.org 0x119D
    ADJSP +2 ; packet.c:52      ADJSP +2
.org 0x119F
    LDI R1,0x00 ; packet.c:53      LDI R1,0
.org 0x11A2
    POP16 RP1 ; packet.c:54      POP16 RP1
.org 0x11A4
    STX [RP1],R0 ; packet.c:55      STX [RP1],R0
.org 0x11A6
    LDXI16 RP0,[RP3+4] ; packet.c:59      LDXI16 RP0,[RP3+4]
.org 0x11A9
    INC16 RP0 ; packet.c:60      INC16 RP0
.org 0x11AB
    STXI16 [RP3+4],RP0 ; packet.c:61      STXI16 [RP3+4],RP0
.org 0x11AE
    JMP 0x117C ; packet.c:62      JMP L_6
.org 0x11B1
    LDXI16 RP0,[RP3+0] ; packet.c:66      LDXI16 RP0,[RP3+0]
.org 0x11B4
    PUSH16 RP0 ; packet.c:67      PUSH16 RP0
.org 0x11B6
    LDI16 RP0,0x123E ; packet.c:68      LDI16 RP0,str_0
.org 0x11BA
    PUSH16 RP0 ; packet.c:69      PUSH16 RP0
.org 0x11BC
    CALL 0x1693 ; packet.c:70      CALL c_737472636174
.org 0x11BF
    ADJSP +4 ; packet.c:71      ADJSP +4
.org 0x11C1
    LDXI16 RP0,[RP3+0] ; packet.c:73      LDXI16 RP0,[RP3+0]
.org 0x11C4
    LDI16 RP1,0x0010 ; packet.c:74      LDI16 RP1,16
.org 0x11C8
    ADD16 RP0,RP1 ; packet.c:75      ADD16 RP0,RP1
.org 0x11CA
    PUSH16 RP0 ; packet.c:76      PUSH16 RP0
.org 0x11CC
    LDI16 RP0,0x1240 ; packet.c:77      LDI16 RP0,str_1
.org 0x11D0
    PUSH16 RP0 ; packet.c:78      PUSH16 RP0
.org 0x11D2
    CALL 0x2049 ; packet.c:79      CALL c_61746F69
.org 0x11D5
    ADJSP +2 ; packet.c:80      ADJSP +2
.org 0x11D7
    POP16 RP1 ; packet.c:81      POP16 RP1
.org 0x11D9
    STX16 [RP1],RP0 ; packet.c:82      STX16 [RP1],RP0
.org 0x11DB
    LDXI16 RP0,[RP3+0] ; packet.c:84      LDXI16 RP0,[RP3+0]
.org 0x11DE
    LDI16 RP1,0x0012 ; packet.c:85      LDI16 RP1,18
.org 0x11E2
    ADD16 RP0,RP1 ; packet.c:86      ADD16 RP0,RP1
.org 0x11E4
    PUSH16 RP0 ; packet.c:87      PUSH16 RP0
.org 0x11E6
    LDI16 RP0,0x0001 ; packet.c:88      LDI16 RP0,0x0001
.org 0x11EA
    POP16 RP1 ; packet.c:89      POP16 RP1
.org 0x11EC
    STX16 [RP1],RP0 ; packet.c:90      STX16 [RP1],RP0
.org 0x11EE
    LDI16 RP0,0x0000 ; packet.c:92      LDI16 RP0,0
.org 0x11F2
    LDI16 RP1,0x000A ; packet.c:94      LDI16 RP1,10
.org 0x11F6
    ADD16 RP3,RP1 ; packet.c:95      ADD16 RP3,RP1
.org 0x11F8
    RET ; packet.c:96      RET
.org 0x11F9
    LDI16 RP1,0x000A ; packet.c:100      LDI16 RP1,10
.org 0x11FD
    SUB16 RP3,RP1 ; packet.c:101      SUB16 RP3,RP1
.org 0x11FF
    LDI16 RP1,0xA000 ; packet.c:102      LDI16 RP1,0xA000
.org 0x1203
    CMP16 RP3,RP1 ; packet.c:103      CMP16 RP3,RP1
.org 0x1205
    BHS +3 ; packet.c:104      BHS +3
.org 0x1207
    JMP 0x123B ; packet.c:105      JMP __frame_fault
.org 0x120A
    LDS16 RP0,[SP+2] ; packet.c:106      LDS16 RP0,[SP+2]
.org 0x120D
    STXI16 [RP3+0],RP0 ; packet.c:107      STXI16 [RP3+0],RP0
.org 0x1210
    LDXI16 RP0,[RP3+0] ; packet.c:110      LDXI16 RP0,[RP3+0]
.org 0x1213
    LDI16 RP1,0x0010 ; packet.c:111      LDI16 RP1,16
.org 0x1217
    ADD16 RP0,RP1 ; packet.c:112      ADD16 RP0,RP1
.org 0x1219
    LDX16 RP0,[RP0] ; packet.c:113      LDX16 RP0,[RP0]
.org 0x121B
    PUSH16 RP0 ; packet.c:114      PUSH16 RP0
.org 0x121D
    LDXI16 RP0,[RP3+0] ; packet.c:115      LDXI16 RP0,[RP3+0]
.org 0x1220
    PUSH16 RP0 ; packet.c:116      PUSH16 RP0
.org 0x1222
    CALL 0x1515 ; packet.c:117      CALL c_7374726C656E
.org 0x1225
    ADJSP +2 ; packet.c:118      ADJSP +2
.org 0x1227
    MOV16 RP1,RP0 ; packet.c:119      MOV16 RP1,RP0
.org 0x1229
    POP16 RP0 ; packet.c:120      POP16 RP0
.org 0x122B
    ADD16 RP0,RP1 ; packet.c:121      ADD16 RP0,RP1
.org 0x122D
    JMP 0x1234 ; packet.c:122      JMP L_10
.org 0x1230
    LDI16 RP0,0x0000 ; packet.c:124      LDI16 RP0,0
.org 0x1234
    LDI16 RP1,0x000A ; packet.c:126      LDI16 RP1,10
.org 0x1238
    ADD16 RP3,RP1 ; packet.c:127      ADD16 RP3,RP1
.org 0x123A
    RET ; packet.c:128      RET
.org 0x123B
    HALT ; packet.c:130      HALT
.org 0x123C
    JR -3 ; packet.c:131      JR __frame_fault
.org 0x123E
    .byte 0x38,0x00
.org 0x1240
    .byte 0x33,0x38,0x00
.org 0x1243
    RET ; ahn8_string.c:20      RET
.org 0x1244
    LDI16 RP1,0x000A ; ahn8_string.c:24      LDI16 RP1,10
.org 0x1248
    SUB16 RP3,RP1 ; ahn8_string.c:25      SUB16 RP3,RP1
.org 0x124A
    LDI16 RP1,0xA000 ; ahn8_string.c:26      LDI16 RP1,0xA000
.org 0x124E
    CMP16 RP3,RP1 ; ahn8_string.c:27      CMP16 RP3,RP1
.org 0x1250
    BHS +3 ; ahn8_string.c:28      BHS +3
.org 0x1252
    JMP 0x1AAB ; ahn8_string.c:29      JMP __frame_fault
.org 0x1255
    LDS16 RP0,[SP+6] ; ahn8_string.c:30      LDS16 RP0,[SP+6]
.org 0x1258
    STXI16 [RP3+0],RP0 ; ahn8_string.c:31      STXI16 [RP3+0],RP0
.org 0x125B
    LDS16 RP0,[SP+4] ; ahn8_string.c:32      LDS16 RP0,[SP+4]
.org 0x125E
    STXI16 [RP3+2],RP0 ; ahn8_string.c:33      STXI16 [RP3+2],RP0
.org 0x1261
    LDS16 RP0,[SP+2] ; ahn8_string.c:34      LDS16 RP0,[SP+2]
.org 0x1264
    STXI16 [RP3+4],RP0 ; ahn8_string.c:35      STXI16 [RP3+4],RP0
.org 0x1267
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:38      LDXI16 RP0,[RP3+0]
.org 0x126A
    STXI16 [RP3+6],RP0 ; ahn8_string.c:39      STXI16 [RP3+6],RP0
.org 0x126D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:42      LDXI16 RP0,[RP3+2]
.org 0x1270
    STXI16 [RP3+8],RP0 ; ahn8_string.c:43      STXI16 [RP3+8],RP0
.org 0x1273
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:47      LDXI16 RP0,[RP3+4]
.org 0x1276
    MOV16 RP2,RP0 ; ahn8_string.c:48      MOV16 RP2,RP0
.org 0x1278
    DEC16 RP0 ; ahn8_string.c:49      DEC16 RP0
.org 0x127A
    STXI16 [RP3+4],RP0 ; ahn8_string.c:50      STXI16 [RP3+4],RP0
.org 0x127D
    MOV16 RP0,RP2 ; ahn8_string.c:51      MOV16 RP0,RP2
.org 0x127F
    OR R0,R1 ; ahn8_string.c:52      OR R0,R1
.org 0x1281
    BNE +3 ; ahn8_string.c:53      BNE +3
.org 0x1283
    JMP 0x12AF ; ahn8_string.c:54      JMP L_9
.org 0x1286
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:55      LDXI16 RP0,[RP3+6]
.org 0x1289
    MOV16 RP2,RP0 ; ahn8_string.c:56      MOV16 RP2,RP0
.org 0x128B
    INC16 RP0 ; ahn8_string.c:57      INC16 RP0
.org 0x128D
    STXI16 [RP3+6],RP0 ; ahn8_string.c:58      STXI16 [RP3+6],RP0
.org 0x1290
    MOV16 RP0,RP2 ; ahn8_string.c:59      MOV16 RP0,RP2
.org 0x1292
    PUSH16 RP0 ; ahn8_string.c:60      PUSH16 RP0
.org 0x1294
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:61      LDXI16 RP0,[RP3+8]
.org 0x1297
    MOV16 RP2,RP0 ; ahn8_string.c:62      MOV16 RP2,RP0
.org 0x1299
    INC16 RP0 ; ahn8_string.c:63      INC16 RP0
.org 0x129B
    STXI16 [RP3+8],RP0 ; ahn8_string.c:64      STXI16 [RP3+8],RP0
.org 0x129E
    MOV16 RP0,RP2 ; ahn8_string.c:65      MOV16 RP0,RP2
.org 0x12A0
    LDX R0,[RP0] ; ahn8_string.c:66      LDX R0,[RP0]
.org 0x12A2
    LDI R1,0x00 ; ahn8_string.c:67      LDI R1,0
.org 0x12A5
    LDI R1,0x00 ; ahn8_string.c:68      LDI R1,0
.org 0x12A8
    POP16 RP1 ; ahn8_string.c:69      POP16 RP1
.org 0x12AA
    STX [RP1],R0 ; ahn8_string.c:70      STX [RP1],R0
.org 0x12AC
    JMP 0x1273 ; ahn8_string.c:72      JMP L_7
.org 0x12AF
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:76      LDXI16 RP0,[RP3+0]
.org 0x12B2
    JMP 0x12B9 ; ahn8_string.c:77      JMP L_1
.org 0x12B5
    LDI16 RP0,0x0000 ; ahn8_string.c:79      LDI16 RP0,0
.org 0x12B9
    LDI16 RP1,0x000A ; ahn8_string.c:81      LDI16 RP1,10
.org 0x12BD
    ADD16 RP3,RP1 ; ahn8_string.c:82      ADD16 RP3,RP1
.org 0x12BF
    RET ; ahn8_string.c:83      RET
.org 0x12C0
    LDI16 RP1,0x000A ; ahn8_string.c:87      LDI16 RP1,10
.org 0x12C4
    SUB16 RP3,RP1 ; ahn8_string.c:88      SUB16 RP3,RP1
.org 0x12C6
    LDI16 RP1,0xA000 ; ahn8_string.c:89      LDI16 RP1,0xA000
.org 0x12CA
    CMP16 RP3,RP1 ; ahn8_string.c:90      CMP16 RP3,RP1
.org 0x12CC
    BHS +3 ; ahn8_string.c:91      BHS +3
.org 0x12CE
    JMP 0x1AAB ; ahn8_string.c:92      JMP __frame_fault
.org 0x12D1
    LDS16 RP0,[SP+6] ; ahn8_string.c:93      LDS16 RP0,[SP+6]
.org 0x12D4
    STXI16 [RP3+0],RP0 ; ahn8_string.c:94      STXI16 [RP3+0],RP0
.org 0x12D7
    LDS16 RP0,[SP+4] ; ahn8_string.c:95      LDS16 RP0,[SP+4]
.org 0x12DA
    STXI16 [RP3+2],RP0 ; ahn8_string.c:96      STXI16 [RP3+2],RP0
.org 0x12DD
    LDS16 RP0,[SP+2] ; ahn8_string.c:97      LDS16 RP0,[SP+2]
.org 0x12E0
    STXI16 [RP3+4],RP0 ; ahn8_string.c:98      STXI16 [RP3+4],RP0
.org 0x12E3
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:101      LDXI16 RP0,[RP3+0]
.org 0x12E6
    STXI16 [RP3+6],RP0 ; ahn8_string.c:102      STXI16 [RP3+6],RP0
.org 0x12E9
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:105      LDXI16 RP0,[RP3+2]
.org 0x12EC
    STXI16 [RP3+8],RP0 ; ahn8_string.c:106      STXI16 [RP3+8],RP0
.org 0x12EF
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:109      LDXI16 RP0,[RP3+6]
.org 0x12F2
    PUSH16 RP0 ; ahn8_string.c:110      PUSH16 RP0
.org 0x12F4
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:111      LDXI16 RP0,[RP3+8]
.org 0x12F7
    MOV16 RP1,RP0 ; ahn8_string.c:112      MOV16 RP1,RP0
.org 0x12F9
    POP16 RP0 ; ahn8_string.c:113      POP16 RP0
.org 0x12FB
    CMP16 RP0,RP1 ; ahn8_string.c:114      CMP16 RP0,RP1
.org 0x12FD
    BLO +3 ; ahn8_string.c:115      BLO +3
.org 0x12FF
    JMP 0x1341 ; ahn8_string.c:116      JMP L_15
.org 0x1302
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:119      LDXI16 RP0,[RP3+4]
.org 0x1305
    MOV16 RP2,RP0 ; ahn8_string.c:120      MOV16 RP2,RP0
.org 0x1307
    DEC16 RP0 ; ahn8_string.c:121      DEC16 RP0
.org 0x1309
    STXI16 [RP3+4],RP0 ; ahn8_string.c:122      STXI16 [RP3+4],RP0
.org 0x130C
    MOV16 RP0,RP2 ; ahn8_string.c:123      MOV16 RP0,RP2
.org 0x130E
    OR R0,R1 ; ahn8_string.c:124      OR R0,R1
.org 0x1310
    BNE +3 ; ahn8_string.c:125      BNE +3
.org 0x1312
    JMP 0x133E ; ahn8_string.c:126      JMP L_21
.org 0x1315
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:127      LDXI16 RP0,[RP3+6]
.org 0x1318
    MOV16 RP2,RP0 ; ahn8_string.c:128      MOV16 RP2,RP0
.org 0x131A
    INC16 RP0 ; ahn8_string.c:129      INC16 RP0
.org 0x131C
    STXI16 [RP3+6],RP0 ; ahn8_string.c:130      STXI16 [RP3+6],RP0
.org 0x131F
    MOV16 RP0,RP2 ; ahn8_string.c:131      MOV16 RP0,RP2
.org 0x1321
    PUSH16 RP0 ; ahn8_string.c:132      PUSH16 RP0
.org 0x1323
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:133      LDXI16 RP0,[RP3+8]
.org 0x1326
    MOV16 RP2,RP0 ; ahn8_string.c:134      MOV16 RP2,RP0
.org 0x1328
    INC16 RP0 ; ahn8_string.c:135      INC16 RP0
.org 0x132A
    STXI16 [RP3+8],RP0 ; ahn8_string.c:136      STXI16 [RP3+8],RP0
.org 0x132D
    MOV16 RP0,RP2 ; ahn8_string.c:137      MOV16 RP0,RP2
.org 0x132F
    LDX R0,[RP0] ; ahn8_string.c:138      LDX R0,[RP0]
.org 0x1331
    LDI R1,0x00 ; ahn8_string.c:139      LDI R1,0
.org 0x1334
    LDI R1,0x00 ; ahn8_string.c:140      LDI R1,0
.org 0x1337
    POP16 RP1 ; ahn8_string.c:141      POP16 RP1
.org 0x1339
    STX [RP1],R0 ; ahn8_string.c:142      STX [RP1],R0
.org 0x133B
    JMP 0x1302 ; ahn8_string.c:144      JMP L_19
.org 0x133E
    JMP 0x138B ; ahn8_string.c:148      JMP L_16
.org 0x1341
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:151      LDXI16 RP0,[RP3+6]
.org 0x1344
    LDXI16 RP1,[RP3+4] ; ahn8_string.c:152      LDXI16 RP1,[RP3+4]
.org 0x1347
    ADD16 RP0,RP1 ; ahn8_string.c:153      ADD16 RP0,RP1
.org 0x1349
    STXI16 [RP3+6],RP0 ; ahn8_string.c:154      STXI16 [RP3+6],RP0
.org 0x134C
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:155      LDXI16 RP0,[RP3+8]
.org 0x134F
    LDXI16 RP1,[RP3+4] ; ahn8_string.c:156      LDXI16 RP1,[RP3+4]
.org 0x1352
    ADD16 RP0,RP1 ; ahn8_string.c:157      ADD16 RP0,RP1
.org 0x1354
    STXI16 [RP3+8],RP0 ; ahn8_string.c:158      STXI16 [RP3+8],RP0
.org 0x1357
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:161      LDXI16 RP0,[RP3+4]
.org 0x135A
    MOV16 RP2,RP0 ; ahn8_string.c:162      MOV16 RP2,RP0
.org 0x135C
    DEC16 RP0 ; ahn8_string.c:163      DEC16 RP0
.org 0x135E
    STXI16 [RP3+4],RP0 ; ahn8_string.c:164      STXI16 [RP3+4],RP0
.org 0x1361
    MOV16 RP0,RP2 ; ahn8_string.c:165      MOV16 RP0,RP2
.org 0x1363
    OR R0,R1 ; ahn8_string.c:166      OR R0,R1
.org 0x1365
    BNE +3 ; ahn8_string.c:167      BNE +3
.org 0x1367
    JMP 0x138B ; ahn8_string.c:168      JMP L_26
.org 0x136A
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:169      LDXI16 RP0,[RP3+6]
.org 0x136D
    DEC16 RP0 ; ahn8_string.c:170      DEC16 RP0
.org 0x136F
    STXI16 [RP3+6],RP0 ; ahn8_string.c:171      STXI16 [RP3+6],RP0
.org 0x1372
    PUSH16 RP0 ; ahn8_string.c:172      PUSH16 RP0
.org 0x1374
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:173      LDXI16 RP0,[RP3+8]
.org 0x1377
    DEC16 RP0 ; ahn8_string.c:174      DEC16 RP0
.org 0x1379
    STXI16 [RP3+8],RP0 ; ahn8_string.c:175      STXI16 [RP3+8],RP0
.org 0x137C
    LDX R0,[RP0] ; ahn8_string.c:176      LDX R0,[RP0]
.org 0x137E
    LDI R1,0x00 ; ahn8_string.c:177      LDI R1,0
.org 0x1381
    LDI R1,0x00 ; ahn8_string.c:178      LDI R1,0
.org 0x1384
    POP16 RP1 ; ahn8_string.c:179      POP16 RP1
.org 0x1386
    STX [RP1],R0 ; ahn8_string.c:180      STX [RP1],R0
.org 0x1388
    JMP 0x1357 ; ahn8_string.c:182      JMP L_24
.org 0x138B
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:188      LDXI16 RP0,[RP3+0]
.org 0x138E
    JMP 0x1395 ; ahn8_string.c:189      JMP L_10
.org 0x1391
    LDI16 RP0,0x0000 ; ahn8_string.c:191      LDI16 RP0,0
.org 0x1395
    LDI16 RP1,0x000A ; ahn8_string.c:193      LDI16 RP1,10
.org 0x1399
    ADD16 RP3,RP1 ; ahn8_string.c:194      ADD16 RP3,RP1
.org 0x139B
    RET ; ahn8_string.c:195      RET
.org 0x139C
    LDI16 RP1,0x0008 ; ahn8_string.c:199      LDI16 RP1,8
.org 0x13A0
    SUB16 RP3,RP1 ; ahn8_string.c:200      SUB16 RP3,RP1
.org 0x13A2
    LDI16 RP1,0xA000 ; ahn8_string.c:201      LDI16 RP1,0xA000
.org 0x13A6
    CMP16 RP3,RP1 ; ahn8_string.c:202      CMP16 RP3,RP1
.org 0x13A8
    BHS +3 ; ahn8_string.c:203      BHS +3
.org 0x13AA
    JMP 0x1AAB ; ahn8_string.c:204      JMP __frame_fault
.org 0x13AD
    LDS16 RP0,[SP+6] ; ahn8_string.c:205      LDS16 RP0,[SP+6]
.org 0x13B0
    STXI16 [RP3+0],RP0 ; ahn8_string.c:206      STXI16 [RP3+0],RP0
.org 0x13B3
    LDS16 RP0,[SP+4] ; ahn8_string.c:207      LDS16 RP0,[SP+4]
.org 0x13B6
    STXI16 [RP3+2],RP0 ; ahn8_string.c:208      STXI16 [RP3+2],RP0
.org 0x13B9
    LDS16 RP0,[SP+2] ; ahn8_string.c:209      LDS16 RP0,[SP+2]
.org 0x13BC
    STXI16 [RP3+4],RP0 ; ahn8_string.c:210      STXI16 [RP3+4],RP0
.org 0x13BF
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:213      LDXI16 RP0,[RP3+0]
.org 0x13C2
    STXI16 [RP3+6],RP0 ; ahn8_string.c:214      STXI16 [RP3+6],RP0
.org 0x13C5
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:218      LDXI16 RP0,[RP3+4]
.org 0x13C8
    MOV16 RP2,RP0 ; ahn8_string.c:219      MOV16 RP2,RP0
.org 0x13CA
    DEC16 RP0 ; ahn8_string.c:220      DEC16 RP0
.org 0x13CC
    STXI16 [RP3+4],RP0 ; ahn8_string.c:221      STXI16 [RP3+4],RP0
.org 0x13CF
    MOV16 RP0,RP2 ; ahn8_string.c:222      MOV16 RP0,RP2
.org 0x13D1
    OR R0,R1 ; ahn8_string.c:223      OR R0,R1
.org 0x13D3
    BNE +3 ; ahn8_string.c:224      BNE +3
.org 0x13D5
    JMP 0x13F6 ; ahn8_string.c:225      JMP L_34
.org 0x13D8
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:226      LDXI16 RP0,[RP3+6]
.org 0x13DB
    MOV16 RP2,RP0 ; ahn8_string.c:227      MOV16 RP2,RP0
.org 0x13DD
    INC16 RP0 ; ahn8_string.c:228      INC16 RP0
.org 0x13DF
    STXI16 [RP3+6],RP0 ; ahn8_string.c:229      STXI16 [RP3+6],RP0
.org 0x13E2
    MOV16 RP0,RP2 ; ahn8_string.c:230      MOV16 RP0,RP2
.org 0x13E4
    PUSH16 RP0 ; ahn8_string.c:231      PUSH16 RP0
.org 0x13E6
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:232      LDXI16 RP0,[RP3+2]
.org 0x13E9
    LDI R1,0x00 ; ahn8_string.c:233      LDI R1,0
.org 0x13EC
    LDI R1,0x00 ; ahn8_string.c:234      LDI R1,0
.org 0x13EF
    POP16 RP1 ; ahn8_string.c:235      POP16 RP1
.org 0x13F1
    STX [RP1],R0 ; ahn8_string.c:236      STX [RP1],R0
.org 0x13F3
    JMP 0x13C5 ; ahn8_string.c:238      JMP L_32
.org 0x13F6
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:242      LDXI16 RP0,[RP3+0]
.org 0x13F9
    JMP 0x1400 ; ahn8_string.c:243      JMP L_27
.org 0x13FC
    LDI16 RP0,0x0000 ; ahn8_string.c:245      LDI16 RP0,0
.org 0x1400
    LDI16 RP1,0x0008 ; ahn8_string.c:247      LDI16 RP1,8
.org 0x1404
    ADD16 RP3,RP1 ; ahn8_string.c:248      ADD16 RP3,RP1
.org 0x1406
    RET ; ahn8_string.c:249      RET
.org 0x1407
    LDI16 RP1,0x000C ; ahn8_string.c:253      LDI16 RP1,12
.org 0x140B
    SUB16 RP3,RP1 ; ahn8_string.c:254      SUB16 RP3,RP1
.org 0x140D
    LDI16 RP1,0xA000 ; ahn8_string.c:255      LDI16 RP1,0xA000
.org 0x1411
    CMP16 RP3,RP1 ; ahn8_string.c:256      CMP16 RP3,RP1
.org 0x1413
    BHS +3 ; ahn8_string.c:257      BHS +3
.org 0x1415
    JMP 0x1AAB ; ahn8_string.c:258      JMP __frame_fault
.org 0x1418
    LDS16 RP0,[SP+6] ; ahn8_string.c:259      LDS16 RP0,[SP+6]
.org 0x141B
    STXI16 [RP3+0],RP0 ; ahn8_string.c:260      STXI16 [RP3+0],RP0
.org 0x141E
    LDS16 RP0,[SP+4] ; ahn8_string.c:261      LDS16 RP0,[SP+4]
.org 0x1421
    STXI16 [RP3+2],RP0 ; ahn8_string.c:262      STXI16 [RP3+2],RP0
.org 0x1424
    LDS16 RP0,[SP+2] ; ahn8_string.c:263      LDS16 RP0,[SP+2]
.org 0x1427
    STXI16 [RP3+4],RP0 ; ahn8_string.c:264      STXI16 [RP3+4],RP0
.org 0x142A
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:267      LDXI16 RP0,[RP3+0]
.org 0x142D
    STXI16 [RP3+6],RP0 ; ahn8_string.c:268      STXI16 [RP3+6],RP0
.org 0x1430
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:270      LDXI16 RP0,[RP3+2]
.org 0x1433
    STXI16 [RP3+8],RP0 ; ahn8_string.c:271      STXI16 [RP3+8],RP0
.org 0x1436
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:275      LDXI16 RP0,[RP3+4]
.org 0x1439
    MOV16 RP2,RP0 ; ahn8_string.c:276      MOV16 RP2,RP0
.org 0x143B
    DEC16 RP0 ; ahn8_string.c:277      DEC16 RP0
.org 0x143D
    STXI16 [RP3+4],RP0 ; ahn8_string.c:278      STXI16 [RP3+4],RP0
.org 0x1440
    MOV16 RP0,RP2 ; ahn8_string.c:279      MOV16 RP0,RP2
.org 0x1442
    OR R0,R1 ; ahn8_string.c:280      OR R0,R1
.org 0x1444
    BNE +3 ; ahn8_string.c:281      BNE +3
.org 0x1446
    JMP 0x1489 ; ahn8_string.c:282      JMP L_43
.org 0x1449
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:284      LDXI16 RP0,[RP3+6]
.org 0x144C
    MOV16 RP2,RP0 ; ahn8_string.c:285      MOV16 RP2,RP0
.org 0x144E
    INC16 RP0 ; ahn8_string.c:286      INC16 RP0
.org 0x1450
    STXI16 [RP3+6],RP0 ; ahn8_string.c:287      STXI16 [RP3+6],RP0
.org 0x1453
    MOV16 RP0,RP2 ; ahn8_string.c:288      MOV16 RP0,RP2
.org 0x1455
    LDX R0,[RP0] ; ahn8_string.c:289      LDX R0,[RP0]
.org 0x1457
    LDI R1,0x00 ; ahn8_string.c:290      LDI R1,0
.org 0x145A
    PUSH16 RP0 ; ahn8_string.c:291      PUSH16 RP0
.org 0x145C
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:292      LDXI16 RP0,[RP3+8]
.org 0x145F
    MOV16 RP2,RP0 ; ahn8_string.c:293      MOV16 RP2,RP0
.org 0x1461
    INC16 RP0 ; ahn8_string.c:294      INC16 RP0
.org 0x1463
    STXI16 [RP3+8],RP0 ; ahn8_string.c:295      STXI16 [RP3+8],RP0
.org 0x1466
    MOV16 RP0,RP2 ; ahn8_string.c:296      MOV16 RP0,RP2
.org 0x1468
    LDX R0,[RP0] ; ahn8_string.c:297      LDX R0,[RP0]
.org 0x146A
    LDI R1,0x00 ; ahn8_string.c:298      LDI R1,0
.org 0x146D
    MOV16 RP1,RP0 ; ahn8_string.c:299      MOV16 RP1,RP0
.org 0x146F
    POP16 RP0 ; ahn8_string.c:300      POP16 RP0
.org 0x1471
    SUB16 RP0,RP1 ; ahn8_string.c:301      SUB16 RP0,RP1
.org 0x1473
    STXI16 [RP3+10],RP0 ; ahn8_string.c:302      STXI16 [RP3+10],RP0
.org 0x1476
    LDXI16 RP0,[RP3+10] ; ahn8_string.c:305      LDXI16 RP0,[RP3+10]
.org 0x1479
    OR R0,R1 ; ahn8_string.c:306      OR R0,R1
.org 0x147B
    BNE +3 ; ahn8_string.c:307      BNE +3
.org 0x147D
    JMP 0x1486 ; ahn8_string.c:308      JMP L_46
.org 0x1480
    LDXI16 RP0,[RP3+10] ; ahn8_string.c:309      LDXI16 RP0,[RP3+10]
.org 0x1483
    JMP 0x1494 ; ahn8_string.c:310      JMP L_35
.org 0x1486
    JMP 0x1436 ; ahn8_string.c:315      JMP L_41
.org 0x1489
    LDI16 RP0,0x0000 ; ahn8_string.c:319      LDI16 RP0,0x0000
.org 0x148D
    JMP 0x1494 ; ahn8_string.c:320      JMP L_35
.org 0x1490
    LDI16 RP0,0x0000 ; ahn8_string.c:322      LDI16 RP0,0
.org 0x1494
    LDI16 RP1,0x000C ; ahn8_string.c:324      LDI16 RP1,12
.org 0x1498
    ADD16 RP3,RP1 ; ahn8_string.c:325      ADD16 RP3,RP1
.org 0x149A
    RET ; ahn8_string.c:326      RET
.org 0x149B
    LDI16 RP1,0x0008 ; ahn8_string.c:330      LDI16 RP1,8
.org 0x149F
    SUB16 RP3,RP1 ; ahn8_string.c:331      SUB16 RP3,RP1
.org 0x14A1
    LDI16 RP1,0xA000 ; ahn8_string.c:332      LDI16 RP1,0xA000
.org 0x14A5
    CMP16 RP3,RP1 ; ahn8_string.c:333      CMP16 RP3,RP1
.org 0x14A7
    BHS +3 ; ahn8_string.c:334      BHS +3
.org 0x14A9
    JMP 0x1AAB ; ahn8_string.c:335      JMP __frame_fault
.org 0x14AC
    LDS16 RP0,[SP+6] ; ahn8_string.c:336      LDS16 RP0,[SP+6]
.org 0x14AF
    STXI16 [RP3+0],RP0 ; ahn8_string.c:337      STXI16 [RP3+0],RP0
.org 0x14B2
    LDS16 RP0,[SP+4] ; ahn8_string.c:338      LDS16 RP0,[SP+4]
.org 0x14B5
    STXI16 [RP3+2],RP0 ; ahn8_string.c:339      STXI16 [RP3+2],RP0
.org 0x14B8
    LDS16 RP0,[SP+2] ; ahn8_string.c:340      LDS16 RP0,[SP+2]
.org 0x14BB
    STXI16 [RP3+4],RP0 ; ahn8_string.c:341      STXI16 [RP3+4],RP0
.org 0x14BE
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:344      LDXI16 RP0,[RP3+0]
.org 0x14C1
    STXI16 [RP3+6],RP0 ; ahn8_string.c:345      STXI16 [RP3+6],RP0
.org 0x14C4
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:349      LDXI16 RP0,[RP3+4]
.org 0x14C7
    MOV16 RP2,RP0 ; ahn8_string.c:350      MOV16 RP2,RP0
.org 0x14C9
    DEC16 RP0 ; ahn8_string.c:351      DEC16 RP0
.org 0x14CB
    STXI16 [RP3+4],RP0 ; ahn8_string.c:352      STXI16 [RP3+4],RP0
.org 0x14CE
    MOV16 RP0,RP2 ; ahn8_string.c:353      MOV16 RP0,RP2
.org 0x14D0
    OR R0,R1 ; ahn8_string.c:354      OR R0,R1
.org 0x14D2
    BNE +3 ; ahn8_string.c:355      BNE +3
.org 0x14D4
    JMP 0x1503 ; ahn8_string.c:356      JMP L_55
.org 0x14D7
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:358      LDXI16 RP0,[RP3+6]
.org 0x14DA
    LDX R0,[RP0] ; ahn8_string.c:359      LDX R0,[RP0]
.org 0x14DC
    LDI R1,0x00 ; ahn8_string.c:360      LDI R1,0
.org 0x14DF
    PUSH16 RP0 ; ahn8_string.c:361      PUSH16 RP0
.org 0x14E1
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:362      LDXI16 RP0,[RP3+2]
.org 0x14E4
    LDI R1,0x00 ; ahn8_string.c:363      LDI R1,0
.org 0x14E7
    MOV16 RP1,RP0 ; ahn8_string.c:364      MOV16 RP1,RP0
.org 0x14E9
    POP16 RP0 ; ahn8_string.c:365      POP16 RP0
.org 0x14EB
    CMP16 RP0,RP1 ; ahn8_string.c:366      CMP16 RP0,RP1
.org 0x14ED
    BEQ +3 ; ahn8_string.c:367      BEQ +3
.org 0x14EF
    JMP 0x14F8 ; ahn8_string.c:368      JMP L_57
.org 0x14F2
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:369      LDXI16 RP0,[RP3+6]
.org 0x14F5
    JMP 0x150E ; ahn8_string.c:370      JMP L_48
.org 0x14F8
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:373      LDXI16 RP0,[RP3+6]
.org 0x14FB
    INC16 RP0 ; ahn8_string.c:374      INC16 RP0
.org 0x14FD
    STXI16 [RP3+6],RP0 ; ahn8_string.c:375      STXI16 [RP3+6],RP0
.org 0x1500
    JMP 0x14C4 ; ahn8_string.c:379      JMP L_53
.org 0x1503
    LDI16 RP0,0x0000 ; ahn8_string.c:383      LDI16 RP0,0x0000
.org 0x1507
    JMP 0x150E ; ahn8_string.c:384      JMP L_48
.org 0x150A
    LDI16 RP0,0x0000 ; ahn8_string.c:386      LDI16 RP0,0
.org 0x150E
    LDI16 RP1,0x0008 ; ahn8_string.c:388      LDI16 RP1,8
.org 0x1512
    ADD16 RP3,RP1 ; ahn8_string.c:389      ADD16 RP3,RP1
.org 0x1514
    RET ; ahn8_string.c:390      RET
.org 0x1515
    LDI16 RP1,0x0008 ; ahn8_string.c:394      LDI16 RP1,8
.org 0x1519
    SUB16 RP3,RP1 ; ahn8_string.c:395      SUB16 RP3,RP1
.org 0x151B
    LDI16 RP1,0xA000 ; ahn8_string.c:396      LDI16 RP1,0xA000
.org 0x151F
    CMP16 RP3,RP1 ; ahn8_string.c:397      CMP16 RP3,RP1
.org 0x1521
    BHS +3 ; ahn8_string.c:398      BHS +3
.org 0x1523
    JMP 0x1AAB ; ahn8_string.c:399      JMP __frame_fault
.org 0x1526
    LDS16 RP0,[SP+2] ; ahn8_string.c:400      LDS16 RP0,[SP+2]
.org 0x1529
    STXI16 [RP3+0],RP0 ; ahn8_string.c:401      STXI16 [RP3+0],RP0
.org 0x152C
    LDI16 RP0,0x0000 ; ahn8_string.c:404      LDI16 RP0,0x0000
.org 0x1530
    STXI16 [RP3+2],RP0 ; ahn8_string.c:405      STXI16 [RP3+2],RP0
.org 0x1533
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:409      LDXI16 RP0,[RP3+0]
.org 0x1536
    MOV16 RP2,RP0 ; ahn8_string.c:410      MOV16 RP2,RP0
.org 0x1538
    INC16 RP0 ; ahn8_string.c:411      INC16 RP0
.org 0x153A
    STXI16 [RP3+0],RP0 ; ahn8_string.c:412      STXI16 [RP3+0],RP0
.org 0x153D
    MOV16 RP0,RP2 ; ahn8_string.c:413      MOV16 RP0,RP2
.org 0x153F
    LDX R0,[RP0] ; ahn8_string.c:414      LDX R0,[RP0]
.org 0x1541
    LDI R1,0x00 ; ahn8_string.c:415      LDI R1,0
.org 0x1544
    OR R0,R1 ; ahn8_string.c:416      OR R0,R1
.org 0x1546
    BNE +3 ; ahn8_string.c:417      BNE +3
.org 0x1548
    JMP 0x1556 ; ahn8_string.c:418      JMP L_66
.org 0x154B
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:419      LDXI16 RP0,[RP3+2]
.org 0x154E
    INC16 RP0 ; ahn8_string.c:420      INC16 RP0
.org 0x1550
    STXI16 [RP3+2],RP0 ; ahn8_string.c:421      STXI16 [RP3+2],RP0
.org 0x1553
    JMP 0x1533 ; ahn8_string.c:423      JMP L_64
.org 0x1556
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:427      LDXI16 RP0,[RP3+2]
.org 0x1559
    JMP 0x1560 ; ahn8_string.c:428      JMP L_59
.org 0x155C
    LDI16 RP0,0x0000 ; ahn8_string.c:430      LDI16 RP0,0
.org 0x1560
    LDI16 RP1,0x0008 ; ahn8_string.c:432      LDI16 RP1,8
.org 0x1564
    ADD16 RP3,RP1 ; ahn8_string.c:433      ADD16 RP3,RP1
.org 0x1566
    RET ; ahn8_string.c:434      RET
.org 0x1567
    LDI16 RP1,0x0008 ; ahn8_string.c:438      LDI16 RP1,8
.org 0x156B
    SUB16 RP3,RP1 ; ahn8_string.c:439      SUB16 RP3,RP1
.org 0x156D
    LDI16 RP1,0xA000 ; ahn8_string.c:440      LDI16 RP1,0xA000
.org 0x1571
    CMP16 RP3,RP1 ; ahn8_string.c:441      CMP16 RP3,RP1
.org 0x1573
    BHS +3 ; ahn8_string.c:442      BHS +3
.org 0x1575
    JMP 0x1AAB ; ahn8_string.c:443      JMP __frame_fault
.org 0x1578
    LDS16 RP0,[SP+4] ; ahn8_string.c:444      LDS16 RP0,[SP+4]
.org 0x157B
    STXI16 [RP3+0],RP0 ; ahn8_string.c:445      STXI16 [RP3+0],RP0
.org 0x157E
    LDS16 RP0,[SP+2] ; ahn8_string.c:446      LDS16 RP0,[SP+2]
.org 0x1581
    STXI16 [RP3+2],RP0 ; ahn8_string.c:447      STXI16 [RP3+2],RP0
.org 0x1584
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:450      LDXI16 RP0,[RP3+0]
.org 0x1587
    STXI16 [RP3+4],RP0 ; ahn8_string.c:451      STXI16 [RP3+4],RP0
.org 0x158A
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:455      LDXI16 RP0,[RP3+0]
.org 0x158D
    MOV16 RP2,RP0 ; ahn8_string.c:456      MOV16 RP2,RP0
.org 0x158F
    INC16 RP0 ; ahn8_string.c:457      INC16 RP0
.org 0x1591
    STXI16 [RP3+0],RP0 ; ahn8_string.c:458      STXI16 [RP3+0],RP0
.org 0x1594
    MOV16 RP0,RP2 ; ahn8_string.c:459      MOV16 RP0,RP2
.org 0x1596
    PUSH16 RP0 ; ahn8_string.c:460      PUSH16 RP0
.org 0x1598
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:461      LDXI16 RP0,[RP3+2]
.org 0x159B
    MOV16 RP2,RP0 ; ahn8_string.c:462      MOV16 RP2,RP0
.org 0x159D
    INC16 RP0 ; ahn8_string.c:463      INC16 RP0
.org 0x159F
    STXI16 [RP3+2],RP0 ; ahn8_string.c:464      STXI16 [RP3+2],RP0
.org 0x15A2
    MOV16 RP0,RP2 ; ahn8_string.c:465      MOV16 RP0,RP2
.org 0x15A4
    LDX R0,[RP0] ; ahn8_string.c:466      LDX R0,[RP0]
.org 0x15A6
    LDI R1,0x00 ; ahn8_string.c:467      LDI R1,0
.org 0x15A9
    LDI R1,0x00 ; ahn8_string.c:468      LDI R1,0
.org 0x15AC
    POP16 RP1 ; ahn8_string.c:469      POP16 RP1
.org 0x15AE
    STX [RP1],R0 ; ahn8_string.c:470      STX [RP1],R0
.org 0x15B0
    LDI16 RP1,0x0000 ; ahn8_string.c:471      LDI16 RP1,0x0000
.org 0x15B4
    CMP16 RP0,RP1 ; ahn8_string.c:472      CMP16 RP0,RP1
.org 0x15B6
    BNE +3 ; ahn8_string.c:473      BNE +3
.org 0x15B8
    JMP 0x15BE ; ahn8_string.c:474      JMP L_74
.org 0x15BB
    JMP 0x158A ; ahn8_string.c:477      JMP L_72
.org 0x15BE
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:481      LDXI16 RP0,[RP3+4]
.org 0x15C1
    JMP 0x15C8 ; ahn8_string.c:482      JMP L_67
.org 0x15C4
    LDI16 RP0,0x0000 ; ahn8_string.c:484      LDI16 RP0,0
.org 0x15C8
    LDI16 RP1,0x0008 ; ahn8_string.c:486      LDI16 RP1,8
.org 0x15CC
    ADD16 RP3,RP1 ; ahn8_string.c:487      ADD16 RP3,RP1
.org 0x15CE
    RET ; ahn8_string.c:488      RET
.org 0x15CF
    LDI16 RP1,0x0008 ; ahn8_string.c:492      LDI16 RP1,8
.org 0x15D3
    SUB16 RP3,RP1 ; ahn8_string.c:493      SUB16 RP3,RP1
.org 0x15D5
    LDI16 RP1,0xA000 ; ahn8_string.c:494      LDI16 RP1,0xA000
.org 0x15D9
    CMP16 RP3,RP1 ; ahn8_string.c:495      CMP16 RP3,RP1
.org 0x15DB
    BHS +3 ; ahn8_string.c:496      BHS +3
.org 0x15DD
    JMP 0x1AAB ; ahn8_string.c:497      JMP __frame_fault
.org 0x15E0
    LDS16 RP0,[SP+6] ; ahn8_string.c:498      LDS16 RP0,[SP+6]
.org 0x15E3
    STXI16 [RP3+0],RP0 ; ahn8_string.c:499      STXI16 [RP3+0],RP0
.org 0x15E6
    LDS16 RP0,[SP+4] ; ahn8_string.c:500      LDS16 RP0,[SP+4]
.org 0x15E9
    STXI16 [RP3+2],RP0 ; ahn8_string.c:501      STXI16 [RP3+2],RP0
.org 0x15EC
    LDS16 RP0,[SP+2] ; ahn8_string.c:502      LDS16 RP0,[SP+2]
.org 0x15EF
    STXI16 [RP3+4],RP0 ; ahn8_string.c:503      STXI16 [RP3+4],RP0
.org 0x15F2
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:506      LDXI16 RP0,[RP3+0]
.org 0x15F5
    STXI16 [RP3+6],RP0 ; ahn8_string.c:507      STXI16 [RP3+6],RP0
.org 0x15F8
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:511      LDXI16 RP0,[RP3+4]
.org 0x15FB
    OR R0,R1 ; ahn8_string.c:512      OR R0,R1
.org 0x15FD
    BNE +3 ; ahn8_string.c:513      BNE +3
.org 0x15FF
    JMP 0x1617 ; ahn8_string.c:514      JMP L_84
.org 0x1602
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:515      LDXI16 RP0,[RP3+2]
.org 0x1605
    LDX R0,[RP0] ; ahn8_string.c:516      LDX R0,[RP0]
.org 0x1607
    LDI R1,0x00 ; ahn8_string.c:517      LDI R1,0
.org 0x160A
    OR R0,R1 ; ahn8_string.c:518      OR R0,R1
.org 0x160C
    LDI16 RP0,0x0000 ; ahn8_string.c:519      LDI16 RP0,0
.org 0x1610
    BEQ +2 ; ahn8_string.c:520      BEQ +2
.org 0x1612
    INC16 RP0 ; ahn8_string.c:521      INC16 RP0
.org 0x1614
    JMP 0x161B ; ahn8_string.c:522      JMP L_85
.org 0x1617
    LDI16 RP0,0x0000 ; ahn8_string.c:524      LDI16 RP0,0
.org 0x161B
    OR R0,R1 ; ahn8_string.c:526      OR R0,R1
.org 0x161D
    BNE +3 ; ahn8_string.c:527      BNE +3
.org 0x161F
    JMP 0x1653 ; ahn8_string.c:528      JMP L_83
.org 0x1622
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:529      LDXI16 RP0,[RP3+0]
.org 0x1625
    MOV16 RP2,RP0 ; ahn8_string.c:530      MOV16 RP2,RP0
.org 0x1627
    INC16 RP0 ; ahn8_string.c:531      INC16 RP0
.org 0x1629
    STXI16 [RP3+0],RP0 ; ahn8_string.c:532      STXI16 [RP3+0],RP0
.org 0x162C
    MOV16 RP0,RP2 ; ahn8_string.c:533      MOV16 RP0,RP2
.org 0x162E
    PUSH16 RP0 ; ahn8_string.c:534      PUSH16 RP0
.org 0x1630
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:535      LDXI16 RP0,[RP3+2]
.org 0x1633
    MOV16 RP2,RP0 ; ahn8_string.c:536      MOV16 RP2,RP0
.org 0x1635
    INC16 RP0 ; ahn8_string.c:537      INC16 RP0
.org 0x1637
    STXI16 [RP3+2],RP0 ; ahn8_string.c:538      STXI16 [RP3+2],RP0
.org 0x163A
    MOV16 RP0,RP2 ; ahn8_string.c:539      MOV16 RP0,RP2
.org 0x163C
    LDX R0,[RP0] ; ahn8_string.c:540      LDX R0,[RP0]
.org 0x163E
    LDI R1,0x00 ; ahn8_string.c:541      LDI R1,0
.org 0x1641
    LDI R1,0x00 ; ahn8_string.c:542      LDI R1,0
.org 0x1644
    POP16 RP1 ; ahn8_string.c:543      POP16 RP1
.org 0x1646
    STX [RP1],R0 ; ahn8_string.c:544      STX [RP1],R0
.org 0x1648
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:545      LDXI16 RP0,[RP3+4]
.org 0x164B
    DEC16 RP0 ; ahn8_string.c:546      DEC16 RP0
.org 0x164D
    STXI16 [RP3+4],RP0 ; ahn8_string.c:547      STXI16 [RP3+4],RP0
.org 0x1650
    JMP 0x15F8 ; ahn8_string.c:550      JMP L_81
.org 0x1653
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:555      LDXI16 RP0,[RP3+4]
.org 0x1656
    MOV16 RP2,RP0 ; ahn8_string.c:556      MOV16 RP2,RP0
.org 0x1658
    DEC16 RP0 ; ahn8_string.c:557      DEC16 RP0
.org 0x165A
    STXI16 [RP3+4],RP0 ; ahn8_string.c:558      STXI16 [RP3+4],RP0
.org 0x165D
    MOV16 RP0,RP2 ; ahn8_string.c:559      MOV16 RP0,RP2
.org 0x165F
    OR R0,R1 ; ahn8_string.c:560      OR R0,R1
.org 0x1661
    BNE +3 ; ahn8_string.c:561      BNE +3
.org 0x1663
    JMP 0x1682 ; ahn8_string.c:562      JMP L_90
.org 0x1666
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:563      LDXI16 RP0,[RP3+0]
.org 0x1669
    MOV16 RP2,RP0 ; ahn8_string.c:564      MOV16 RP2,RP0
.org 0x166B
    INC16 RP0 ; ahn8_string.c:565      INC16 RP0
.org 0x166D
    STXI16 [RP3+0],RP0 ; ahn8_string.c:566      STXI16 [RP3+0],RP0
.org 0x1670
    MOV16 RP0,RP2 ; ahn8_string.c:567      MOV16 RP0,RP2
.org 0x1672
    PUSH16 RP0 ; ahn8_string.c:568      PUSH16 RP0
.org 0x1674
    LDI16 RP0,0x0000 ; ahn8_string.c:569      LDI16 RP0,0x0000
.org 0x1678
    LDI R1,0x00 ; ahn8_string.c:570      LDI R1,0
.org 0x167B
    POP16 RP1 ; ahn8_string.c:571      POP16 RP1
.org 0x167D
    STX [RP1],R0 ; ahn8_string.c:572      STX [RP1],R0
.org 0x167F
    JMP 0x1653 ; ahn8_string.c:574      JMP L_88
.org 0x1682
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:578      LDXI16 RP0,[RP3+6]
.org 0x1685
    JMP 0x168C ; ahn8_string.c:579      JMP L_76
.org 0x1688
    LDI16 RP0,0x0000 ; ahn8_string.c:581      LDI16 RP0,0
.org 0x168C
    LDI16 RP1,0x0008 ; ahn8_string.c:583      LDI16 RP1,8
.org 0x1690
    ADD16 RP3,RP1 ; ahn8_string.c:584      ADD16 RP3,RP1
.org 0x1692
    RET ; ahn8_string.c:585      RET
.org 0x1693
    LDI16 RP1,0x000A ; ahn8_string.c:589      LDI16 RP1,10
.org 0x1697
    SUB16 RP3,RP1 ; ahn8_string.c:590      SUB16 RP3,RP1
.org 0x1699
    LDI16 RP1,0xA000 ; ahn8_string.c:591      LDI16 RP1,0xA000
.org 0x169D
    CMP16 RP3,RP1 ; ahn8_string.c:592      CMP16 RP3,RP1
.org 0x169F
    BHS +3 ; ahn8_string.c:593      BHS +3
.org 0x16A1
    JMP 0x1AAB ; ahn8_string.c:594      JMP __frame_fault
.org 0x16A4
    LDS16 RP0,[SP+4] ; ahn8_string.c:595      LDS16 RP0,[SP+4]
.org 0x16A7
    STXI16 [RP3+0],RP0 ; ahn8_string.c:596      STXI16 [RP3+0],RP0
.org 0x16AA
    LDS16 RP0,[SP+2] ; ahn8_string.c:597      LDS16 RP0,[SP+2]
.org 0x16AD
    STXI16 [RP3+2],RP0 ; ahn8_string.c:598      STXI16 [RP3+2],RP0
.org 0x16B0
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:601      LDXI16 RP0,[RP3+0]
.org 0x16B3
    STXI16 [RP3+4],RP0 ; ahn8_string.c:602      STXI16 [RP3+4],RP0
.org 0x16B6
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:606      LDXI16 RP0,[RP3+0]
.org 0x16B9
    LDX R0,[RP0] ; ahn8_string.c:607      LDX R0,[RP0]
.org 0x16BB
    LDI R1,0x00 ; ahn8_string.c:608      LDI R1,0
.org 0x16BE
    OR R0,R1 ; ahn8_string.c:609      OR R0,R1
.org 0x16C0
    BNE +3 ; ahn8_string.c:610      BNE +3
.org 0x16C2
    JMP 0x16D0 ; ahn8_string.c:611      JMP L_98
.org 0x16C5
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:612      LDXI16 RP0,[RP3+0]
.org 0x16C8
    INC16 RP0 ; ahn8_string.c:613      INC16 RP0
.org 0x16CA
    STXI16 [RP3+0],RP0 ; ahn8_string.c:614      STXI16 [RP3+0],RP0
.org 0x16CD
    JMP 0x16B6 ; ahn8_string.c:616      JMP L_96
.org 0x16D0
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:620      LDXI16 RP0,[RP3+0]
.org 0x16D3
    PUSH16 RP0 ; ahn8_string.c:621      PUSH16 RP0
.org 0x16D5
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:622      LDXI16 RP0,[RP3+2]
.org 0x16D8
    PUSH16 RP0 ; ahn8_string.c:623      PUSH16 RP0
.org 0x16DA
    CALL 0x1567 ; ahn8_string.c:624      CALL c_737472637079
.org 0x16DD
    ADJSP +4 ; ahn8_string.c:625      ADJSP +4
.org 0x16DF
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:627      LDXI16 RP0,[RP3+4]
.org 0x16E2
    JMP 0x16E9 ; ahn8_string.c:628      JMP L_91
.org 0x16E5
    LDI16 RP0,0x0000 ; ahn8_string.c:630      LDI16 RP0,0
.org 0x16E9
    LDI16 RP1,0x000A ; ahn8_string.c:632      LDI16 RP1,10
.org 0x16ED
    ADD16 RP3,RP1 ; ahn8_string.c:633      ADD16 RP3,RP1
.org 0x16EF
    RET ; ahn8_string.c:634      RET
.org 0x16F0
    LDI16 RP1,0x0008 ; ahn8_string.c:638      LDI16 RP1,8
.org 0x16F4
    SUB16 RP3,RP1 ; ahn8_string.c:639      SUB16 RP3,RP1
.org 0x16F6
    LDI16 RP1,0xA000 ; ahn8_string.c:640      LDI16 RP1,0xA000
.org 0x16FA
    CMP16 RP3,RP1 ; ahn8_string.c:641      CMP16 RP3,RP1
.org 0x16FC
    BHS +3 ; ahn8_string.c:642      BHS +3
.org 0x16FE
    JMP 0x1AAB ; ahn8_string.c:643      JMP __frame_fault
.org 0x1701
    LDS16 RP0,[SP+6] ; ahn8_string.c:644      LDS16 RP0,[SP+6]
.org 0x1704
    STXI16 [RP3+0],RP0 ; ahn8_string.c:645      STXI16 [RP3+0],RP0
.org 0x1707
    LDS16 RP0,[SP+4] ; ahn8_string.c:646      LDS16 RP0,[SP+4]
.org 0x170A
    STXI16 [RP3+2],RP0 ; ahn8_string.c:647      STXI16 [RP3+2],RP0
.org 0x170D
    LDS16 RP0,[SP+2] ; ahn8_string.c:648      LDS16 RP0,[SP+2]
.org 0x1710
    STXI16 [RP3+4],RP0 ; ahn8_string.c:649      STXI16 [RP3+4],RP0
.org 0x1713
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:652      LDXI16 RP0,[RP3+0]
.org 0x1716
    STXI16 [RP3+6],RP0 ; ahn8_string.c:653      STXI16 [RP3+6],RP0
.org 0x1719
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:657      LDXI16 RP0,[RP3+0]
.org 0x171C
    LDX R0,[RP0] ; ahn8_string.c:658      LDX R0,[RP0]
.org 0x171E
    LDI R1,0x00 ; ahn8_string.c:659      LDI R1,0
.org 0x1721
    OR R0,R1 ; ahn8_string.c:660      OR R0,R1
.org 0x1723
    BNE +3 ; ahn8_string.c:661      BNE +3
.org 0x1725
    JMP 0x1733 ; ahn8_string.c:662      JMP L_106
.org 0x1728
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:663      LDXI16 RP0,[RP3+0]
.org 0x172B
    INC16 RP0 ; ahn8_string.c:664      INC16 RP0
.org 0x172D
    STXI16 [RP3+0],RP0 ; ahn8_string.c:665      STXI16 [RP3+0],RP0
.org 0x1730
    JMP 0x1719 ; ahn8_string.c:667      JMP L_104
.org 0x1733
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:672      LDXI16 RP0,[RP3+4]
.org 0x1736
    OR R0,R1 ; ahn8_string.c:673      OR R0,R1
.org 0x1738
    BNE +3 ; ahn8_string.c:674      BNE +3
.org 0x173A
    JMP 0x1752 ; ahn8_string.c:675      JMP L_111
.org 0x173D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:676      LDXI16 RP0,[RP3+2]
.org 0x1740
    LDX R0,[RP0] ; ahn8_string.c:677      LDX R0,[RP0]
.org 0x1742
    LDI R1,0x00 ; ahn8_string.c:678      LDI R1,0
.org 0x1745
    OR R0,R1 ; ahn8_string.c:679      OR R0,R1
.org 0x1747
    LDI16 RP0,0x0000 ; ahn8_string.c:680      LDI16 RP0,0
.org 0x174B
    BEQ +2 ; ahn8_string.c:681      BEQ +2
.org 0x174D
    INC16 RP0 ; ahn8_string.c:682      INC16 RP0
.org 0x174F
    JMP 0x1756 ; ahn8_string.c:683      JMP L_112
.org 0x1752
    LDI16 RP0,0x0000 ; ahn8_string.c:685      LDI16 RP0,0
.org 0x1756
    OR R0,R1 ; ahn8_string.c:687      OR R0,R1
.org 0x1758
    BNE +3 ; ahn8_string.c:688      BNE +3
.org 0x175A
    JMP 0x178E ; ahn8_string.c:689      JMP L_110
.org 0x175D
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:690      LDXI16 RP0,[RP3+0]
.org 0x1760
    MOV16 RP2,RP0 ; ahn8_string.c:691      MOV16 RP2,RP0
.org 0x1762
    INC16 RP0 ; ahn8_string.c:692      INC16 RP0
.org 0x1764
    STXI16 [RP3+0],RP0 ; ahn8_string.c:693      STXI16 [RP3+0],RP0
.org 0x1767
    MOV16 RP0,RP2 ; ahn8_string.c:694      MOV16 RP0,RP2
.org 0x1769
    PUSH16 RP0 ; ahn8_string.c:695      PUSH16 RP0
.org 0x176B
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:696      LDXI16 RP0,[RP3+2]
.org 0x176E
    MOV16 RP2,RP0 ; ahn8_string.c:697      MOV16 RP2,RP0
.org 0x1770
    INC16 RP0 ; ahn8_string.c:698      INC16 RP0
.org 0x1772
    STXI16 [RP3+2],RP0 ; ahn8_string.c:699      STXI16 [RP3+2],RP0
.org 0x1775
    MOV16 RP0,RP2 ; ahn8_string.c:700      MOV16 RP0,RP2
.org 0x1777
    LDX R0,[RP0] ; ahn8_string.c:701      LDX R0,[RP0]
.org 0x1779
    LDI R1,0x00 ; ahn8_string.c:702      LDI R1,0
.org 0x177C
    LDI R1,0x00 ; ahn8_string.c:703      LDI R1,0
.org 0x177F
    POP16 RP1 ; ahn8_string.c:704      POP16 RP1
.org 0x1781
    STX [RP1],R0 ; ahn8_string.c:705      STX [RP1],R0
.org 0x1783
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:706      LDXI16 RP0,[RP3+4]
.org 0x1786
    DEC16 RP0 ; ahn8_string.c:707      DEC16 RP0
.org 0x1788
    STXI16 [RP3+4],RP0 ; ahn8_string.c:708      STXI16 [RP3+4],RP0
.org 0x178B
    JMP 0x1733 ; ahn8_string.c:711      JMP L_108
.org 0x178E
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:715      LDXI16 RP0,[RP3+0]
.org 0x1791
    PUSH16 RP0 ; ahn8_string.c:716      PUSH16 RP0
.org 0x1793
    LDI16 RP0,0x0000 ; ahn8_string.c:717      LDI16 RP0,0x0000
.org 0x1797
    LDI R1,0x00 ; ahn8_string.c:718      LDI R1,0
.org 0x179A
    POP16 RP1 ; ahn8_string.c:719      POP16 RP1
.org 0x179C
    STX [RP1],R0 ; ahn8_string.c:720      STX [RP1],R0
.org 0x179E
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:722      LDXI16 RP0,[RP3+6]
.org 0x17A1
    JMP 0x17A8 ; ahn8_string.c:723      JMP L_99
.org 0x17A4
    LDI16 RP0,0x0000 ; ahn8_string.c:725      LDI16 RP0,0
.org 0x17A8
    LDI16 RP1,0x0008 ; ahn8_string.c:727      LDI16 RP1,8
.org 0x17AC
    ADD16 RP3,RP1 ; ahn8_string.c:728      ADD16 RP3,RP1
.org 0x17AE
    RET ; ahn8_string.c:729      RET
.org 0x17AF
    LDI16 RP1,0x0008 ; ahn8_string.c:733      LDI16 RP1,8
.org 0x17B3
    SUB16 RP3,RP1 ; ahn8_string.c:734      SUB16 RP3,RP1
.org 0x17B5
    LDI16 RP1,0xA000 ; ahn8_string.c:735      LDI16 RP1,0xA000
.org 0x17B9
    CMP16 RP3,RP1 ; ahn8_string.c:736      CMP16 RP3,RP1
.org 0x17BB
    BHS +3 ; ahn8_string.c:737      BHS +3
.org 0x17BD
    JMP 0x1AAB ; ahn8_string.c:738      JMP __frame_fault
.org 0x17C0
    LDS16 RP0,[SP+4] ; ahn8_string.c:739      LDS16 RP0,[SP+4]
.org 0x17C3
    STXI16 [RP3+0],RP0 ; ahn8_string.c:740      STXI16 [RP3+0],RP0
.org 0x17C6
    LDS16 RP0,[SP+2] ; ahn8_string.c:741      LDS16 RP0,[SP+2]
.org 0x17C9
    STXI16 [RP3+2],RP0 ; ahn8_string.c:742      STXI16 [RP3+2],RP0
.org 0x17CC
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:746      LDXI16 RP0,[RP3+0]
.org 0x17CF
    LDX R0,[RP0] ; ahn8_string.c:747      LDX R0,[RP0]
.org 0x17D1
    LDI R1,0x00 ; ahn8_string.c:748      LDI R1,0
.org 0x17D4
    OR R0,R1 ; ahn8_string.c:749      OR R0,R1
.org 0x17D6
    BNE +3 ; ahn8_string.c:750      BNE +3
.org 0x17D8
    JMP 0x180A ; ahn8_string.c:751      JMP L_121
.org 0x17DB
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:752      LDXI16 RP0,[RP3+0]
.org 0x17DE
    LDX R0,[RP0] ; ahn8_string.c:753      LDX R0,[RP0]
.org 0x17E0
    LDI R1,0x00 ; ahn8_string.c:754      LDI R1,0
.org 0x17E3
    PUSH16 RP0 ; ahn8_string.c:755      PUSH16 RP0
.org 0x17E5
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:756      LDXI16 RP0,[RP3+2]
.org 0x17E8
    LDX R0,[RP0] ; ahn8_string.c:757      LDX R0,[RP0]
.org 0x17EA
    LDI R1,0x00 ; ahn8_string.c:758      LDI R1,0
.org 0x17ED
    MOV16 RP1,RP0 ; ahn8_string.c:759      MOV16 RP1,RP0
.org 0x17EF
    POP16 RP0 ; ahn8_string.c:760      POP16 RP0
.org 0x17F1
    CMP16 RP0,RP1 ; ahn8_string.c:761      CMP16 RP0,RP1
.org 0x17F3
    LDI16 RP0,0x0001 ; ahn8_string.c:762      LDI16 RP0,1
.org 0x17F7
    BEQ +4 ; ahn8_string.c:763      BEQ +4
.org 0x17F9
    LDI16 RP0,0x0000 ; ahn8_string.c:764      LDI16 RP0,0
.org 0x17FD
    OR R0,R1 ; ahn8_string.c:765      OR R0,R1
.org 0x17FF
    LDI16 RP0,0x0000 ; ahn8_string.c:766      LDI16 RP0,0
.org 0x1803
    BEQ +2 ; ahn8_string.c:767      BEQ +2
.org 0x1805
    INC16 RP0 ; ahn8_string.c:768      INC16 RP0
.org 0x1807
    JMP 0x180E ; ahn8_string.c:769      JMP L_122
.org 0x180A
    LDI16 RP0,0x0000 ; ahn8_string.c:771      LDI16 RP0,0
.org 0x180E
    OR R0,R1 ; ahn8_string.c:773      OR R0,R1
.org 0x1810
    BNE +3 ; ahn8_string.c:774      BNE +3
.org 0x1812
    JMP 0x1828 ; ahn8_string.c:775      JMP L_120
.org 0x1815
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:776      LDXI16 RP0,[RP3+0]
.org 0x1818
    INC16 RP0 ; ahn8_string.c:777      INC16 RP0
.org 0x181A
    STXI16 [RP3+0],RP0 ; ahn8_string.c:778      STXI16 [RP3+0],RP0
.org 0x181D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:779      LDXI16 RP0,[RP3+2]
.org 0x1820
    INC16 RP0 ; ahn8_string.c:780      INC16 RP0
.org 0x1822
    STXI16 [RP3+2],RP0 ; ahn8_string.c:781      STXI16 [RP3+2],RP0
.org 0x1825
    JMP 0x17CC ; ahn8_string.c:784      JMP L_118
.org 0x1828
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:788      LDXI16 RP0,[RP3+0]
.org 0x182B
    LDX R0,[RP0] ; ahn8_string.c:789      LDX R0,[RP0]
.org 0x182D
    LDI R1,0x00 ; ahn8_string.c:790      LDI R1,0
.org 0x1830
    PUSH16 RP0 ; ahn8_string.c:791      PUSH16 RP0
.org 0x1832
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:792      LDXI16 RP0,[RP3+2]
.org 0x1835
    LDX R0,[RP0] ; ahn8_string.c:793      LDX R0,[RP0]
.org 0x1837
    LDI R1,0x00 ; ahn8_string.c:794      LDI R1,0
.org 0x183A
    MOV16 RP1,RP0 ; ahn8_string.c:795      MOV16 RP1,RP0
.org 0x183C
    POP16 RP0 ; ahn8_string.c:796      POP16 RP0
.org 0x183E
    SUB16 RP0,RP1 ; ahn8_string.c:797      SUB16 RP0,RP1
.org 0x1840
    JMP 0x1847 ; ahn8_string.c:798      JMP L_114
.org 0x1843
    LDI16 RP0,0x0000 ; ahn8_string.c:800      LDI16 RP0,0
.org 0x1847
    LDI16 RP1,0x0008 ; ahn8_string.c:802      LDI16 RP1,8
.org 0x184B
    ADD16 RP3,RP1 ; ahn8_string.c:803      ADD16 RP3,RP1
.org 0x184D
    RET ; ahn8_string.c:804      RET
.org 0x184E
    LDI16 RP1,0x0008 ; ahn8_string.c:808      LDI16 RP1,8
.org 0x1852
    SUB16 RP3,RP1 ; ahn8_string.c:809      SUB16 RP3,RP1
.org 0x1854
    LDI16 RP1,0xA000 ; ahn8_string.c:810      LDI16 RP1,0xA000
.org 0x1858
    CMP16 RP3,RP1 ; ahn8_string.c:811      CMP16 RP3,RP1
.org 0x185A
    BHS +3 ; ahn8_string.c:812      BHS +3
.org 0x185C
    JMP 0x1AAB ; ahn8_string.c:813      JMP __frame_fault
.org 0x185F
    LDS16 RP0,[SP+6] ; ahn8_string.c:814      LDS16 RP0,[SP+6]
.org 0x1862
    STXI16 [RP3+0],RP0 ; ahn8_string.c:815      STXI16 [RP3+0],RP0
.org 0x1865
    LDS16 RP0,[SP+4] ; ahn8_string.c:816      LDS16 RP0,[SP+4]
.org 0x1868
    STXI16 [RP3+2],RP0 ; ahn8_string.c:817      STXI16 [RP3+2],RP0
.org 0x186B
    LDS16 RP0,[SP+2] ; ahn8_string.c:818      LDS16 RP0,[SP+2]
.org 0x186E
    STXI16 [RP3+4],RP0 ; ahn8_string.c:819      STXI16 [RP3+4],RP0
.org 0x1871
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:823      LDXI16 RP0,[RP3+4]
.org 0x1874
    MOV16 RP2,RP0 ; ahn8_string.c:824      MOV16 RP2,RP0
.org 0x1876
    DEC16 RP0 ; ahn8_string.c:825      DEC16 RP0
.org 0x1878
    STXI16 [RP3+4],RP0 ; ahn8_string.c:826      STXI16 [RP3+4],RP0
.org 0x187B
    MOV16 RP0,RP2 ; ahn8_string.c:827      MOV16 RP0,RP2
.org 0x187D
    OR R0,R1 ; ahn8_string.c:828      OR R0,R1
.org 0x187F
    BNE +3 ; ahn8_string.c:829      BNE +3
.org 0x1881
    JMP 0x18EC ; ahn8_string.c:830      JMP L_130
.org 0x1884
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:832      LDXI16 RP0,[RP3+0]
.org 0x1887
    LDX R0,[RP0] ; ahn8_string.c:833      LDX R0,[RP0]
.org 0x1889
    LDI R1,0x00 ; ahn8_string.c:834      LDI R1,0
.org 0x188C
    PUSH16 RP0 ; ahn8_string.c:835      PUSH16 RP0
.org 0x188E
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:836      LDXI16 RP0,[RP3+2]
.org 0x1891
    LDX R0,[RP0] ; ahn8_string.c:837      LDX R0,[RP0]
.org 0x1893
    LDI R1,0x00 ; ahn8_string.c:838      LDI R1,0
.org 0x1896
    MOV16 RP1,RP0 ; ahn8_string.c:839      MOV16 RP1,RP0
.org 0x1898
    POP16 RP0 ; ahn8_string.c:840      POP16 RP0
.org 0x189A
    SUB16 RP0,RP1 ; ahn8_string.c:841      SUB16 RP0,RP1
.org 0x189C
    STXI16 [RP3+6],RP0 ; ahn8_string.c:842      STXI16 [RP3+6],RP0
.org 0x189F
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:845      LDXI16 RP0,[RP3+6]
.org 0x18A2
    OR R0,R1 ; ahn8_string.c:846      OR R0,R1
.org 0x18A4
    BEQ +3 ; ahn8_string.c:847      BEQ +3
.org 0x18A6
    JMP 0x18C8 ; ahn8_string.c:848      JMP L_135
.org 0x18A9
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:849      LDXI16 RP0,[RP3+0]
.org 0x18AC
    LDX R0,[RP0] ; ahn8_string.c:850      LDX R0,[RP0]
.org 0x18AE
    LDI R1,0x00 ; ahn8_string.c:851      LDI R1,0
.org 0x18B1
    OR R0,R1 ; ahn8_string.c:852      OR R0,R1
.org 0x18B3
    LDI16 RP0,0x0000 ; ahn8_string.c:853      LDI16 RP0,0
.org 0x18B7
    BNE +2 ; ahn8_string.c:854      BNE +2
.org 0x18B9
    INC16 RP0 ; ahn8_string.c:855      INC16 RP0
.org 0x18BB
    OR R0,R1 ; ahn8_string.c:856      OR R0,R1
.org 0x18BD
    LDI16 RP0,0x0000 ; ahn8_string.c:857      LDI16 RP0,0
.org 0x18C1
    BEQ +2 ; ahn8_string.c:858      BEQ +2
.org 0x18C3
    INC16 RP0 ; ahn8_string.c:859      INC16 RP0
.org 0x18C5
    JMP 0x18CC ; ahn8_string.c:860      JMP L_136
.org 0x18C8
    LDI16 RP0,0x0001 ; ahn8_string.c:862      LDI16 RP0,1
.org 0x18CC
    OR R0,R1 ; ahn8_string.c:864      OR R0,R1
.org 0x18CE
    BNE +3 ; ahn8_string.c:865      BNE +3
.org 0x18D0
    JMP 0x18D9 ; ahn8_string.c:866      JMP L_133
.org 0x18D3
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:867      LDXI16 RP0,[RP3+6]
.org 0x18D6
    JMP 0x18F7 ; ahn8_string.c:868      JMP L_124
.org 0x18D9
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:871      LDXI16 RP0,[RP3+0]
.org 0x18DC
    INC16 RP0 ; ahn8_string.c:872      INC16 RP0
.org 0x18DE
    STXI16 [RP3+0],RP0 ; ahn8_string.c:873      STXI16 [RP3+0],RP0
.org 0x18E1
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:874      LDXI16 RP0,[RP3+2]
.org 0x18E4
    INC16 RP0 ; ahn8_string.c:875      INC16 RP0
.org 0x18E6
    STXI16 [RP3+2],RP0 ; ahn8_string.c:876      STXI16 [RP3+2],RP0
.org 0x18E9
    JMP 0x1871 ; ahn8_string.c:880      JMP L_128
.org 0x18EC
    LDI16 RP0,0x0000 ; ahn8_string.c:884      LDI16 RP0,0x0000
.org 0x18F0
    JMP 0x18F7 ; ahn8_string.c:885      JMP L_124
.org 0x18F3
    LDI16 RP0,0x0000 ; ahn8_string.c:887      LDI16 RP0,0
.org 0x18F7
    LDI16 RP1,0x0008 ; ahn8_string.c:889      LDI16 RP1,8
.org 0x18FB
    ADD16 RP3,RP1 ; ahn8_string.c:890      ADD16 RP3,RP1
.org 0x18FD
    RET ; ahn8_string.c:891      RET
.org 0x18FE
    LDI16 RP1,0x0008 ; ahn8_string.c:895      LDI16 RP1,8
.org 0x1902
    SUB16 RP3,RP1 ; ahn8_string.c:896      SUB16 RP3,RP1
.org 0x1904
    LDI16 RP1,0xA000 ; ahn8_string.c:897      LDI16 RP1,0xA000
.org 0x1908
    CMP16 RP3,RP1 ; ahn8_string.c:898      CMP16 RP3,RP1
.org 0x190A
    BHS +3 ; ahn8_string.c:899      BHS +3
.org 0x190C
    JMP 0x1AAB ; ahn8_string.c:900      JMP __frame_fault
.org 0x190F
    LDS16 RP0,[SP+4] ; ahn8_string.c:901      LDS16 RP0,[SP+4]
.org 0x1912
    STXI16 [RP3+0],RP0 ; ahn8_string.c:902      STXI16 [RP3+0],RP0
.org 0x1915
    LDS16 RP0,[SP+2] ; ahn8_string.c:903      LDS16 RP0,[SP+2]
.org 0x1918
    STXI16 [RP3+2],RP0 ; ahn8_string.c:904      STXI16 [RP3+2],RP0
.org 0x191B
    LDI16 RP0,0x0001 ; ahn8_string.c:908      LDI16 RP0,0x0001
.org 0x191F
    OR R0,R1 ; ahn8_string.c:909      OR R0,R1
.org 0x1921
    BNE +3 ; ahn8_string.c:910      BNE +3
.org 0x1923
    JMP 0x1972 ; ahn8_string.c:911      JMP L_143
.org 0x1926
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:913      LDXI16 RP0,[RP3+0]
.org 0x1929
    LDX R0,[RP0] ; ahn8_string.c:914      LDX R0,[RP0]
.org 0x192B
    LDI R1,0x00 ; ahn8_string.c:915      LDI R1,0
.org 0x192E
    PUSH16 RP0 ; ahn8_string.c:916      PUSH16 RP0
.org 0x1930
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:917      LDXI16 RP0,[RP3+2]
.org 0x1933
    LDI R1,0x00 ; ahn8_string.c:918      LDI R1,0
.org 0x1936
    MOV16 RP1,RP0 ; ahn8_string.c:919      MOV16 RP1,RP0
.org 0x1938
    POP16 RP0 ; ahn8_string.c:920      POP16 RP0
.org 0x193A
    CMP16 RP0,RP1 ; ahn8_string.c:921      CMP16 RP0,RP1
.org 0x193C
    BEQ +3 ; ahn8_string.c:922      BEQ +3
.org 0x193E
    JMP 0x1947 ; ahn8_string.c:923      JMP L_145
.org 0x1941
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:924      LDXI16 RP0,[RP3+0]
.org 0x1944
    JMP 0x197D ; ahn8_string.c:925      JMP L_137
.org 0x1947
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:928      LDXI16 RP0,[RP3+0]
.org 0x194A
    LDX R0,[RP0] ; ahn8_string.c:929      LDX R0,[RP0]
.org 0x194C
    LDI R1,0x00 ; ahn8_string.c:930      LDI R1,0
.org 0x194F
    OR R0,R1 ; ahn8_string.c:931      OR R0,R1
.org 0x1951
    LDI16 RP0,0x0000 ; ahn8_string.c:932      LDI16 RP0,0
.org 0x1955
    BNE +2 ; ahn8_string.c:933      BNE +2
.org 0x1957
    INC16 RP0 ; ahn8_string.c:934      INC16 RP0
.org 0x1959
    OR R0,R1 ; ahn8_string.c:935      OR R0,R1
.org 0x195B
    BNE +3 ; ahn8_string.c:936      BNE +3
.org 0x195D
    JMP 0x1967 ; ahn8_string.c:937      JMP L_147
.org 0x1960
    LDI16 RP0,0x0000 ; ahn8_string.c:938      LDI16 RP0,0x0000
.org 0x1964
    JMP 0x197D ; ahn8_string.c:939      JMP L_137
.org 0x1967
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:942      LDXI16 RP0,[RP3+0]
.org 0x196A
    INC16 RP0 ; ahn8_string.c:943      INC16 RP0
.org 0x196C
    STXI16 [RP3+0],RP0 ; ahn8_string.c:944      STXI16 [RP3+0],RP0
.org 0x196F
    JMP 0x191B ; ahn8_string.c:948      JMP L_141
.org 0x1972
    LDI16 RP0,0x0000 ; ahn8_string.c:952      LDI16 RP0,0x0000
.org 0x1976
    JMP 0x197D ; ahn8_string.c:953      JMP L_137
.org 0x1979
    LDI16 RP0,0x0000 ; ahn8_string.c:955      LDI16 RP0,0
.org 0x197D
    LDI16 RP1,0x0008 ; ahn8_string.c:957      LDI16 RP1,8
.org 0x1981
    ADD16 RP3,RP1 ; ahn8_string.c:958      ADD16 RP3,RP1
.org 0x1983
    RET ; ahn8_string.c:959      RET
.org 0x1984
    LDI16 RP1,0x0008 ; ahn8_string.c:963      LDI16 RP1,8
.org 0x1988
    SUB16 RP3,RP1 ; ahn8_string.c:964      SUB16 RP3,RP1
.org 0x198A
    LDI16 RP1,0xA000 ; ahn8_string.c:965      LDI16 RP1,0xA000
.org 0x198E
    CMP16 RP3,RP1 ; ahn8_string.c:966      CMP16 RP3,RP1
.org 0x1990
    BHS +3 ; ahn8_string.c:967      BHS +3
.org 0x1992
    JMP 0x1AAB ; ahn8_string.c:968      JMP __frame_fault
.org 0x1995
    LDS16 RP0,[SP+4] ; ahn8_string.c:969      LDS16 RP0,[SP+4]
.org 0x1998
    STXI16 [RP3+0],RP0 ; ahn8_string.c:970      STXI16 [RP3+0],RP0
.org 0x199B
    LDS16 RP0,[SP+2] ; ahn8_string.c:971      LDS16 RP0,[SP+2]
.org 0x199E
    STXI16 [RP3+2],RP0 ; ahn8_string.c:972      STXI16 [RP3+2],RP0
.org 0x19A1
    LDI16 RP0,0x0000 ; ahn8_string.c:975      LDI16 RP0,0x0000
.org 0x19A5
    STXI16 [RP3+4],RP0 ; ahn8_string.c:976      STXI16 [RP3+4],RP0
.org 0x19A8
    LDI16 RP0,0x0001 ; ahn8_string.c:980      LDI16 RP0,0x0001
.org 0x19AC
    OR R0,R1 ; ahn8_string.c:981      OR R0,R1
.org 0x19AE
    BNE +3 ; ahn8_string.c:982      BNE +3
.org 0x19B0
    JMP 0x19FE ; ahn8_string.c:983      JMP L_156
.org 0x19B3
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:985      LDXI16 RP0,[RP3+0]
.org 0x19B6
    LDX R0,[RP0] ; ahn8_string.c:986      LDX R0,[RP0]
.org 0x19B8
    LDI R1,0x00 ; ahn8_string.c:987      LDI R1,0
.org 0x19BB
    PUSH16 RP0 ; ahn8_string.c:988      PUSH16 RP0
.org 0x19BD
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:989      LDXI16 RP0,[RP3+2]
.org 0x19C0
    LDI R1,0x00 ; ahn8_string.c:990      LDI R1,0
.org 0x19C3
    MOV16 RP1,RP0 ; ahn8_string.c:991      MOV16 RP1,RP0
.org 0x19C5
    POP16 RP0 ; ahn8_string.c:992      POP16 RP0
.org 0x19C7
    CMP16 RP0,RP1 ; ahn8_string.c:993      CMP16 RP0,RP1
.org 0x19C9
    BEQ +3 ; ahn8_string.c:994      BEQ +3
.org 0x19CB
    JMP 0x19D4 ; ahn8_string.c:995      JMP L_158
.org 0x19CE
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:996      LDXI16 RP0,[RP3+0]
.org 0x19D1
    STXI16 [RP3+4],RP0 ; ahn8_string.c:997      STXI16 [RP3+4],RP0
.org 0x19D4
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1000      LDXI16 RP0,[RP3+0]
.org 0x19D7
    LDX R0,[RP0] ; ahn8_string.c:1001      LDX R0,[RP0]
.org 0x19D9
    LDI R1,0x00 ; ahn8_string.c:1002      LDI R1,0
.org 0x19DC
    OR R0,R1 ; ahn8_string.c:1003      OR R0,R1
.org 0x19DE
    LDI16 RP0,0x0000 ; ahn8_string.c:1004      LDI16 RP0,0
.org 0x19E2
    BNE +2 ; ahn8_string.c:1005      BNE +2
.org 0x19E4
    INC16 RP0 ; ahn8_string.c:1006      INC16 RP0
.org 0x19E6
    OR R0,R1 ; ahn8_string.c:1007      OR R0,R1
.org 0x19E8
    BNE +3 ; ahn8_string.c:1008      BNE +3
.org 0x19EA
    JMP 0x19F3 ; ahn8_string.c:1009      JMP L_160
.org 0x19ED
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:1010      LDXI16 RP0,[RP3+4]
.org 0x19F0
    JMP 0x1A09 ; ahn8_string.c:1011      JMP L_149
.org 0x19F3
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1014      LDXI16 RP0,[RP3+0]
.org 0x19F6
    INC16 RP0 ; ahn8_string.c:1015      INC16 RP0
.org 0x19F8
    STXI16 [RP3+0],RP0 ; ahn8_string.c:1016      STXI16 [RP3+0],RP0
.org 0x19FB
    JMP 0x19A8 ; ahn8_string.c:1020      JMP L_154
.org 0x19FE
    LDI16 RP0,0x0000 ; ahn8_string.c:1024      LDI16 RP0,0x0000
.org 0x1A02
    JMP 0x1A09 ; ahn8_string.c:1025      JMP L_149
.org 0x1A05
    LDI16 RP0,0x0000 ; ahn8_string.c:1027      LDI16 RP0,0
.org 0x1A09
    LDI16 RP1,0x0008 ; ahn8_string.c:1029      LDI16 RP1,8
.org 0x1A0D
    ADD16 RP3,RP1 ; ahn8_string.c:1030      ADD16 RP3,RP1
.org 0x1A0F
    RET ; ahn8_string.c:1031      RET
.org 0x1A10
    LDI16 RP1,0x000C ; ahn8_string.c:1035      LDI16 RP1,12
.org 0x1A14
    SUB16 RP3,RP1 ; ahn8_string.c:1036      SUB16 RP3,RP1
.org 0x1A16
    LDI16 RP1,0xA000 ; ahn8_string.c:1037      LDI16 RP1,0xA000
.org 0x1A1A
    CMP16 RP3,RP1 ; ahn8_string.c:1038      CMP16 RP3,RP1
.org 0x1A1C
    BHS +3 ; ahn8_string.c:1039      BHS +3
.org 0x1A1E
    JMP 0x1AAB ; ahn8_string.c:1040      JMP __frame_fault
.org 0x1A21
    LDS16 RP0,[SP+4] ; ahn8_string.c:1041      LDS16 RP0,[SP+4]
.org 0x1A24
    STXI16 [RP3+0],RP0 ; ahn8_string.c:1042      STXI16 [RP3+0],RP0
.org 0x1A27
    LDS16 RP0,[SP+2] ; ahn8_string.c:1043      LDS16 RP0,[SP+2]
.org 0x1A2A
    STXI16 [RP3+2],RP0 ; ahn8_string.c:1044      STXI16 [RP3+2],RP0
.org 0x1A2D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:1047      LDXI16 RP0,[RP3+2]
.org 0x1A30
    PUSH16 RP0 ; ahn8_string.c:1048      PUSH16 RP0
.org 0x1A32
    CALL 0x1515 ; ahn8_string.c:1049      CALL c_7374726C656E
.org 0x1A35
    ADJSP +2 ; ahn8_string.c:1050      ADJSP +2
.org 0x1A37
    STXI16 [RP3+4],RP0 ; ahn8_string.c:1051      STXI16 [RP3+4],RP0
.org 0x1A3A
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:1054      LDXI16 RP0,[RP3+4]
.org 0x1A3D
    OR R0,R1 ; ahn8_string.c:1055      OR R0,R1
.org 0x1A3F
    LDI16 RP0,0x0000 ; ahn8_string.c:1056      LDI16 RP0,0
.org 0x1A43
    BNE +2 ; ahn8_string.c:1057      BNE +2
.org 0x1A45
    INC16 RP0 ; ahn8_string.c:1058      INC16 RP0
.org 0x1A47
    OR R0,R1 ; ahn8_string.c:1059      OR R0,R1
.org 0x1A49
    BNE +3 ; ahn8_string.c:1060      BNE +3
.org 0x1A4B
    JMP 0x1A54 ; ahn8_string.c:1061      JMP L_166
.org 0x1A4E
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1062      LDXI16 RP0,[RP3+0]
.org 0x1A51
    JMP 0x1AA4 ; ahn8_string.c:1063      JMP L_162
.org 0x1A54
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1067      LDXI16 RP0,[RP3+0]
.org 0x1A57
    LDX R0,[RP0] ; ahn8_string.c:1068      LDX R0,[RP0]
.org 0x1A59
    LDI R1,0x00 ; ahn8_string.c:1069      LDI R1,0
.org 0x1A5C
    OR R0,R1 ; ahn8_string.c:1070      OR R0,R1
.org 0x1A5E
    BNE +3 ; ahn8_string.c:1071      BNE +3
.org 0x1A60
    JMP 0x1A99 ; ahn8_string.c:1072      JMP L_171
.org 0x1A63
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1074      LDXI16 RP0,[RP3+0]
.org 0x1A66
    PUSH16 RP0 ; ahn8_string.c:1075      PUSH16 RP0
.org 0x1A68
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:1076      LDXI16 RP0,[RP3+2]
.org 0x1A6B
    PUSH16 RP0 ; ahn8_string.c:1077      PUSH16 RP0
.org 0x1A6D
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:1078      LDXI16 RP0,[RP3+4]
.org 0x1A70
    PUSH16 RP0 ; ahn8_string.c:1079      PUSH16 RP0
.org 0x1A72
    CALL 0x184E ; ahn8_string.c:1080      CALL c_7374726E636D70
.org 0x1A75
    ADJSP +6 ; ahn8_string.c:1081      ADJSP +6
.org 0x1A77
    OR R0,R1 ; ahn8_string.c:1082      OR R0,R1
.org 0x1A79
    LDI16 RP0,0x0000 ; ahn8_string.c:1083      LDI16 RP0,0
.org 0x1A7D
    BNE +2 ; ahn8_string.c:1084      BNE +2
.org 0x1A7F
    INC16 RP0 ; ahn8_string.c:1085      INC16 RP0
.org 0x1A81
    OR R0,R1 ; ahn8_string.c:1086      OR R0,R1
.org 0x1A83
    BNE +3 ; ahn8_string.c:1087      BNE +3
.org 0x1A85
    JMP 0x1A8E ; ahn8_string.c:1088      JMP L_173
.org 0x1A88
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1089      LDXI16 RP0,[RP3+0]
.org 0x1A8B
    JMP 0x1AA4 ; ahn8_string.c:1090      JMP L_162
.org 0x1A8E
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1093      LDXI16 RP0,[RP3+0]
.org 0x1A91
    INC16 RP0 ; ahn8_string.c:1094      INC16 RP0
.org 0x1A93
    STXI16 [RP3+0],RP0 ; ahn8_string.c:1095      STXI16 [RP3+0],RP0
.org 0x1A96
    JMP 0x1A54 ; ahn8_string.c:1099      JMP L_169
.org 0x1A99
    LDI16 RP0,0x0000 ; ahn8_string.c:1103      LDI16 RP0,0x0000
.org 0x1A9D
    JMP 0x1AA4 ; ahn8_string.c:1104      JMP L_162
.org 0x1AA0
    LDI16 RP0,0x0000 ; ahn8_string.c:1106      LDI16 RP0,0
.org 0x1AA4
    LDI16 RP1,0x000C ; ahn8_string.c:1108      LDI16 RP1,12
.org 0x1AA8
    ADD16 RP3,RP1 ; ahn8_string.c:1109      ADD16 RP3,RP1
.org 0x1AAA
    RET ; ahn8_string.c:1110      RET
.org 0x1AAB
    HALT ; ahn8_string.c:1112      HALT
.org 0x1AAC
    JR -3 ; ahn8_string.c:1113      JR __frame_fault
.org 0x1AAE
    RET ; ahn8_ctype.c:19      RET
.org 0x1AAF
    LDI16 RP1,0x0008 ; ahn8_ctype.c:23      LDI16 RP1,8
.org 0x1AB3
    SUB16 RP3,RP1 ; ahn8_ctype.c:24      SUB16 RP3,RP1
.org 0x1AB5
    LDI16 RP1,0xA000 ; ahn8_ctype.c:25      LDI16 RP1,0xA000
.org 0x1AB9
    CMP16 RP3,RP1 ; ahn8_ctype.c:26      CMP16 RP3,RP1
.org 0x1ABB
    BHS +3 ; ahn8_ctype.c:27      BHS +3
.org 0x1ABD
    JMP 0x1FFB ; ahn8_ctype.c:28      JMP __frame_fault
.org 0x1AC0
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:29      LDS16 RP0,[SP+2]
.org 0x1AC3
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:30      STXI16 [RP3+0],RP0
.org 0x1AC6
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:33      LDXI16 RP0,[RP3+0]
.org 0x1AC9
    PUSH16 RP0 ; ahn8_ctype.c:34      PUSH16 RP0
.org 0x1ACB
    CALL 0x1B00 ; ahn8_ctype.c:35      CALL c_6973616C706861
.org 0x1ACE
    ADJSP +2 ; ahn8_ctype.c:36      ADJSP +2
.org 0x1AD0
    OR R0,R1 ; ahn8_ctype.c:37      OR R0,R1
.org 0x1AD2
    BEQ +3 ; ahn8_ctype.c:38      BEQ +3
.org 0x1AD4
    JMP 0x1AEE ; ahn8_ctype.c:39      JMP L_4
.org 0x1AD7
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:40      LDXI16 RP0,[RP3+0]
.org 0x1ADA
    PUSH16 RP0 ; ahn8_ctype.c:41      PUSH16 RP0
.org 0x1ADC
    CALL 0x1C2A ; ahn8_ctype.c:42      CALL c_69736469676974
.org 0x1ADF
    ADJSP +2 ; ahn8_ctype.c:43      ADJSP +2
.org 0x1AE1
    OR R0,R1 ; ahn8_ctype.c:44      OR R0,R1
.org 0x1AE3
    LDI16 RP0,0x0000 ; ahn8_ctype.c:45      LDI16 RP0,0
.org 0x1AE7
    BEQ +2 ; ahn8_ctype.c:46      BEQ +2
.org 0x1AE9
    INC16 RP0 ; ahn8_ctype.c:47      INC16 RP0
.org 0x1AEB
    JMP 0x1AF2 ; ahn8_ctype.c:48      JMP L_5
.org 0x1AEE
    LDI16 RP0,0x0001 ; ahn8_ctype.c:50      LDI16 RP0,1
.org 0x1AF2
    JMP 0x1AF9 ; ahn8_ctype.c:52      JMP L_1
.org 0x1AF5
    LDI16 RP0,0x0000 ; ahn8_ctype.c:54      LDI16 RP0,0
.org 0x1AF9
    LDI16 RP1,0x0008 ; ahn8_ctype.c:56      LDI16 RP1,8
.org 0x1AFD
    ADD16 RP3,RP1 ; ahn8_ctype.c:57      ADD16 RP3,RP1
.org 0x1AFF
    RET ; ahn8_ctype.c:58      RET
.org 0x1B00
    LDI16 RP1,0x0008 ; ahn8_ctype.c:62      LDI16 RP1,8
.org 0x1B04
    SUB16 RP3,RP1 ; ahn8_ctype.c:63      SUB16 RP3,RP1
.org 0x1B06
    LDI16 RP1,0xA000 ; ahn8_ctype.c:64      LDI16 RP1,0xA000
.org 0x1B0A
    CMP16 RP3,RP1 ; ahn8_ctype.c:65      CMP16 RP3,RP1
.org 0x1B0C
    BHS +3 ; ahn8_ctype.c:66      BHS +3
.org 0x1B0E
    JMP 0x1FFB ; ahn8_ctype.c:67      JMP __frame_fault
.org 0x1B11
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:68      LDS16 RP0,[SP+2]
.org 0x1B14
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:69      STXI16 [RP3+0],RP0
.org 0x1B17
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:72      LDXI16 RP0,[RP3+0]
.org 0x1B1A
    PUSH16 RP0 ; ahn8_ctype.c:73      PUSH16 RP0
.org 0x1B1C
    CALL 0x1CD8 ; ahn8_ctype.c:74      CALL c_69736C6F776572
.org 0x1B1F
    ADJSP +2 ; ahn8_ctype.c:75      ADJSP +2
.org 0x1B21
    OR R0,R1 ; ahn8_ctype.c:76      OR R0,R1
.org 0x1B23
    BEQ +3 ; ahn8_ctype.c:77      BEQ +3
.org 0x1B25
    JMP 0x1B3F ; ahn8_ctype.c:78      JMP L_9
.org 0x1B28
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:79      LDXI16 RP0,[RP3+0]
.org 0x1B2B
    PUSH16 RP0 ; ahn8_ctype.c:80      PUSH16 RP0
.org 0x1B2D
    CALL 0x1E57 ; ahn8_ctype.c:81      CALL c_69737570706572
.org 0x1B30
    ADJSP +2 ; ahn8_ctype.c:82      ADJSP +2
.org 0x1B32
    OR R0,R1 ; ahn8_ctype.c:83      OR R0,R1
.org 0x1B34
    LDI16 RP0,0x0000 ; ahn8_ctype.c:84      LDI16 RP0,0
.org 0x1B38
    BEQ +2 ; ahn8_ctype.c:85      BEQ +2
.org 0x1B3A
    INC16 RP0 ; ahn8_ctype.c:86      INC16 RP0
.org 0x1B3C
    JMP 0x1B43 ; ahn8_ctype.c:87      JMP L_10
.org 0x1B3F
    LDI16 RP0,0x0001 ; ahn8_ctype.c:89      LDI16 RP0,1
.org 0x1B43
    JMP 0x1B4A ; ahn8_ctype.c:91      JMP L_6
.org 0x1B46
    LDI16 RP0,0x0000 ; ahn8_ctype.c:93      LDI16 RP0,0
.org 0x1B4A
    LDI16 RP1,0x0008 ; ahn8_ctype.c:95      LDI16 RP1,8
.org 0x1B4E
    ADD16 RP3,RP1 ; ahn8_ctype.c:96      ADD16 RP3,RP1
.org 0x1B50
    RET ; ahn8_ctype.c:97      RET
.org 0x1B51
    LDI16 RP1,0x0008 ; ahn8_ctype.c:101      LDI16 RP1,8
.org 0x1B55
    SUB16 RP3,RP1 ; ahn8_ctype.c:102      SUB16 RP3,RP1
.org 0x1B57
    LDI16 RP1,0xA000 ; ahn8_ctype.c:103      LDI16 RP1,0xA000
.org 0x1B5B
    CMP16 RP3,RP1 ; ahn8_ctype.c:104      CMP16 RP3,RP1
.org 0x1B5D
    BHS +3 ; ahn8_ctype.c:105      BHS +3
.org 0x1B5F
    JMP 0x1FFB ; ahn8_ctype.c:106      JMP __frame_fault
.org 0x1B62
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:107      LDS16 RP0,[SP+2]
.org 0x1B65
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:108      STXI16 [RP3+0],RP0
.org 0x1B68
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:111      LDXI16 RP0,[RP3+0]
.org 0x1B6B
    LDI16 RP1,0x0020 ; ahn8_ctype.c:112      LDI16 RP1,0x0020
.org 0x1B6F
    CMP16 RP0,RP1 ; ahn8_ctype.c:113      CMP16 RP0,RP1
.org 0x1B71
    BNE +3 ; ahn8_ctype.c:114      BNE +3
.org 0x1B73
    JMP 0x1B96 ; ahn8_ctype.c:115      JMP L_14
.org 0x1B76
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:116      LDXI16 RP0,[RP3+0]
.org 0x1B79
    LDI16 RP1,0x0009 ; ahn8_ctype.c:117      LDI16 RP1,0x0009
.org 0x1B7D
    CMP16 RP0,RP1 ; ahn8_ctype.c:118      CMP16 RP0,RP1
.org 0x1B7F
    LDI16 RP0,0x0001 ; ahn8_ctype.c:119      LDI16 RP0,1
.org 0x1B83
    BEQ +4 ; ahn8_ctype.c:120      BEQ +4
.org 0x1B85
    LDI16 RP0,0x0000 ; ahn8_ctype.c:121      LDI16 RP0,0
.org 0x1B89
    OR R0,R1 ; ahn8_ctype.c:122      OR R0,R1
.org 0x1B8B
    LDI16 RP0,0x0000 ; ahn8_ctype.c:123      LDI16 RP0,0
.org 0x1B8F
    BEQ +2 ; ahn8_ctype.c:124      BEQ +2
.org 0x1B91
    INC16 RP0 ; ahn8_ctype.c:125      INC16 RP0
.org 0x1B93
    JMP 0x1B9A ; ahn8_ctype.c:126      JMP L_15
.org 0x1B96
    LDI16 RP0,0x0001 ; ahn8_ctype.c:128      LDI16 RP0,1
.org 0x1B9A
    JMP 0x1BA1 ; ahn8_ctype.c:130      JMP L_11
.org 0x1B9D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:132      LDI16 RP0,0
.org 0x1BA1
    LDI16 RP1,0x0008 ; ahn8_ctype.c:134      LDI16 RP1,8
.org 0x1BA5
    ADD16 RP3,RP1 ; ahn8_ctype.c:135      ADD16 RP3,RP1
.org 0x1BA7
    RET ; ahn8_ctype.c:136      RET
.org 0x1BA8
    LDI16 RP1,0x0008 ; ahn8_ctype.c:140      LDI16 RP1,8
.org 0x1BAC
    SUB16 RP3,RP1 ; ahn8_ctype.c:141      SUB16 RP3,RP1
.org 0x1BAE
    LDI16 RP1,0xA000 ; ahn8_ctype.c:142      LDI16 RP1,0xA000
.org 0x1BB2
    CMP16 RP3,RP1 ; ahn8_ctype.c:143      CMP16 RP3,RP1
.org 0x1BB4
    BHS +3 ; ahn8_ctype.c:144      BHS +3
.org 0x1BB6
    JMP 0x1FFB ; ahn8_ctype.c:145      JMP __frame_fault
.org 0x1BB9
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:146      LDS16 RP0,[SP+2]
.org 0x1BBC
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:147      STXI16 [RP3+0],RP0
.org 0x1BBF
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:150      LDXI16 RP0,[RP3+0]
.org 0x1BC2
    LDI16 RP1,0x0000 ; ahn8_ctype.c:151      LDI16 RP1,0x0000
.org 0x1BC6
    CMP16 RP0,RP1 ; ahn8_ctype.c:152      CMP16 RP0,RP1
.org 0x1BC8
    BGE +3 ; ahn8_ctype.c:153      BGE +3
.org 0x1BCA
    JMP 0x1BED ; ahn8_ctype.c:154      JMP L_21
.org 0x1BCD
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:155      LDXI16 RP0,[RP3+0]
.org 0x1BD0
    LDI16 RP1,0x0020 ; ahn8_ctype.c:156      LDI16 RP1,0x0020
.org 0x1BD4
    CMP16 RP0,RP1 ; ahn8_ctype.c:157      CMP16 RP0,RP1
.org 0x1BD6
    LDI16 RP0,0x0001 ; ahn8_ctype.c:158      LDI16 RP0,1
.org 0x1BDA
    BLT +4 ; ahn8_ctype.c:159      BLT +4
.org 0x1BDC
    LDI16 RP0,0x0000 ; ahn8_ctype.c:160      LDI16 RP0,0
.org 0x1BE0
    OR R0,R1 ; ahn8_ctype.c:161      OR R0,R1
.org 0x1BE2
    LDI16 RP0,0x0000 ; ahn8_ctype.c:162      LDI16 RP0,0
.org 0x1BE6
    BEQ +2 ; ahn8_ctype.c:163      BEQ +2
.org 0x1BE8
    INC16 RP0 ; ahn8_ctype.c:164      INC16 RP0
.org 0x1BEA
    JMP 0x1BF1 ; ahn8_ctype.c:165      JMP L_22
.org 0x1BED
    LDI16 RP0,0x0000 ; ahn8_ctype.c:167      LDI16 RP0,0
.org 0x1BF1
    OR R0,R1 ; ahn8_ctype.c:169      OR R0,R1
.org 0x1BF3
    BEQ +3 ; ahn8_ctype.c:170      BEQ +3
.org 0x1BF5
    JMP 0x1C18 ; ahn8_ctype.c:171      JMP L_19
.org 0x1BF8
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:172      LDXI16 RP0,[RP3+0]
.org 0x1BFB
    LDI16 RP1,0x007F ; ahn8_ctype.c:173      LDI16 RP1,0x007F
.org 0x1BFF
    CMP16 RP0,RP1 ; ahn8_ctype.c:174      CMP16 RP0,RP1
.org 0x1C01
    LDI16 RP0,0x0001 ; ahn8_ctype.c:175      LDI16 RP0,1
.org 0x1C05
    BEQ +4 ; ahn8_ctype.c:176      BEQ +4
.org 0x1C07
    LDI16 RP0,0x0000 ; ahn8_ctype.c:177      LDI16 RP0,0
.org 0x1C0B
    OR R0,R1 ; ahn8_ctype.c:178      OR R0,R1
.org 0x1C0D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:179      LDI16 RP0,0
.org 0x1C11
    BEQ +2 ; ahn8_ctype.c:180      BEQ +2
.org 0x1C13
    INC16 RP0 ; ahn8_ctype.c:181      INC16 RP0
.org 0x1C15
    JMP 0x1C1C ; ahn8_ctype.c:182      JMP L_20
.org 0x1C18
    LDI16 RP0,0x0001 ; ahn8_ctype.c:184      LDI16 RP0,1
.org 0x1C1C
    JMP 0x1C23 ; ahn8_ctype.c:186      JMP L_16
.org 0x1C1F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:188      LDI16 RP0,0
.org 0x1C23
    LDI16 RP1,0x0008 ; ahn8_ctype.c:190      LDI16 RP1,8
.org 0x1C27
    ADD16 RP3,RP1 ; ahn8_ctype.c:191      ADD16 RP3,RP1
.org 0x1C29
    RET ; ahn8_ctype.c:192      RET
.org 0x1C2A
    LDI16 RP1,0x0008 ; ahn8_ctype.c:196      LDI16 RP1,8
.org 0x1C2E
    SUB16 RP3,RP1 ; ahn8_ctype.c:197      SUB16 RP3,RP1
.org 0x1C30
    LDI16 RP1,0xA000 ; ahn8_ctype.c:198      LDI16 RP1,0xA000
.org 0x1C34
    CMP16 RP3,RP1 ; ahn8_ctype.c:199      CMP16 RP3,RP1
.org 0x1C36
    BHS +3 ; ahn8_ctype.c:200      BHS +3
.org 0x1C38
    JMP 0x1FFB ; ahn8_ctype.c:201      JMP __frame_fault
.org 0x1C3B
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:202      LDS16 RP0,[SP+2]
.org 0x1C3E
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:203      STXI16 [RP3+0],RP0
.org 0x1C41
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:206      LDXI16 RP0,[RP3+0]
.org 0x1C44
    LDI16 RP1,0x0030 ; ahn8_ctype.c:207      LDI16 RP1,0x0030
.org 0x1C48
    CMP16 RP0,RP1 ; ahn8_ctype.c:208      CMP16 RP0,RP1
.org 0x1C4A
    BGE +3 ; ahn8_ctype.c:209      BGE +3
.org 0x1C4C
    JMP 0x1C6F ; ahn8_ctype.c:210      JMP L_26
.org 0x1C4F
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:211      LDXI16 RP0,[RP3+0]
.org 0x1C52
    LDI16 RP1,0x0039 ; ahn8_ctype.c:212      LDI16 RP1,0x0039
.org 0x1C56
    CMP16 RP0,RP1 ; ahn8_ctype.c:213      CMP16 RP0,RP1
.org 0x1C58
    LDI16 RP0,0x0001 ; ahn8_ctype.c:214      LDI16 RP0,1
.org 0x1C5C
    BLE +4 ; ahn8_ctype.c:215      BLE +4
.org 0x1C5E
    LDI16 RP0,0x0000 ; ahn8_ctype.c:216      LDI16 RP0,0
.org 0x1C62
    OR R0,R1 ; ahn8_ctype.c:217      OR R0,R1
.org 0x1C64
    LDI16 RP0,0x0000 ; ahn8_ctype.c:218      LDI16 RP0,0
.org 0x1C68
    BEQ +2 ; ahn8_ctype.c:219      BEQ +2
.org 0x1C6A
    INC16 RP0 ; ahn8_ctype.c:220      INC16 RP0
.org 0x1C6C
    JMP 0x1C73 ; ahn8_ctype.c:221      JMP L_27
.org 0x1C6F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:223      LDI16 RP0,0
.org 0x1C73
    JMP 0x1C7A ; ahn8_ctype.c:225      JMP L_23
.org 0x1C76
    LDI16 RP0,0x0000 ; ahn8_ctype.c:227      LDI16 RP0,0
.org 0x1C7A
    LDI16 RP1,0x0008 ; ahn8_ctype.c:229      LDI16 RP1,8
.org 0x1C7E
    ADD16 RP3,RP1 ; ahn8_ctype.c:230      ADD16 RP3,RP1
.org 0x1C80
    RET ; ahn8_ctype.c:231      RET
.org 0x1C81
    LDI16 RP1,0x0008 ; ahn8_ctype.c:235      LDI16 RP1,8
.org 0x1C85
    SUB16 RP3,RP1 ; ahn8_ctype.c:236      SUB16 RP3,RP1
.org 0x1C87
    LDI16 RP1,0xA000 ; ahn8_ctype.c:237      LDI16 RP1,0xA000
.org 0x1C8B
    CMP16 RP3,RP1 ; ahn8_ctype.c:238      CMP16 RP3,RP1
.org 0x1C8D
    BHS +3 ; ahn8_ctype.c:239      BHS +3
.org 0x1C8F
    JMP 0x1FFB ; ahn8_ctype.c:240      JMP __frame_fault
.org 0x1C92
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:241      LDS16 RP0,[SP+2]
.org 0x1C95
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:242      STXI16 [RP3+0],RP0
.org 0x1C98
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:245      LDXI16 RP0,[RP3+0]
.org 0x1C9B
    LDI16 RP1,0x0021 ; ahn8_ctype.c:246      LDI16 RP1,0x0021
.org 0x1C9F
    CMP16 RP0,RP1 ; ahn8_ctype.c:247      CMP16 RP0,RP1
.org 0x1CA1
    BGE +3 ; ahn8_ctype.c:248      BGE +3
.org 0x1CA3
    JMP 0x1CC6 ; ahn8_ctype.c:249      JMP L_31
.org 0x1CA6
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:250      LDXI16 RP0,[RP3+0]
.org 0x1CA9
    LDI16 RP1,0x007E ; ahn8_ctype.c:251      LDI16 RP1,0x007E
.org 0x1CAD
    CMP16 RP0,RP1 ; ahn8_ctype.c:252      CMP16 RP0,RP1
.org 0x1CAF
    LDI16 RP0,0x0001 ; ahn8_ctype.c:253      LDI16 RP0,1
.org 0x1CB3
    BLE +4 ; ahn8_ctype.c:254      BLE +4
.org 0x1CB5
    LDI16 RP0,0x0000 ; ahn8_ctype.c:255      LDI16 RP0,0
.org 0x1CB9
    OR R0,R1 ; ahn8_ctype.c:256      OR R0,R1
.org 0x1CBB
    LDI16 RP0,0x0000 ; ahn8_ctype.c:257      LDI16 RP0,0
.org 0x1CBF
    BEQ +2 ; ahn8_ctype.c:258      BEQ +2
.org 0x1CC1
    INC16 RP0 ; ahn8_ctype.c:259      INC16 RP0
.org 0x1CC3
    JMP 0x1CCA ; ahn8_ctype.c:260      JMP L_32
.org 0x1CC6
    LDI16 RP0,0x0000 ; ahn8_ctype.c:262      LDI16 RP0,0
.org 0x1CCA
    JMP 0x1CD1 ; ahn8_ctype.c:264      JMP L_28
.org 0x1CCD
    LDI16 RP0,0x0000 ; ahn8_ctype.c:266      LDI16 RP0,0
.org 0x1CD1
    LDI16 RP1,0x0008 ; ahn8_ctype.c:268      LDI16 RP1,8
.org 0x1CD5
    ADD16 RP3,RP1 ; ahn8_ctype.c:269      ADD16 RP3,RP1
.org 0x1CD7
    RET ; ahn8_ctype.c:270      RET
.org 0x1CD8
    LDI16 RP1,0x0008 ; ahn8_ctype.c:274      LDI16 RP1,8
.org 0x1CDC
    SUB16 RP3,RP1 ; ahn8_ctype.c:275      SUB16 RP3,RP1
.org 0x1CDE
    LDI16 RP1,0xA000 ; ahn8_ctype.c:276      LDI16 RP1,0xA000
.org 0x1CE2
    CMP16 RP3,RP1 ; ahn8_ctype.c:277      CMP16 RP3,RP1
.org 0x1CE4
    BHS +3 ; ahn8_ctype.c:278      BHS +3
.org 0x1CE6
    JMP 0x1FFB ; ahn8_ctype.c:279      JMP __frame_fault
.org 0x1CE9
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:280      LDS16 RP0,[SP+2]
.org 0x1CEC
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:281      STXI16 [RP3+0],RP0
.org 0x1CEF
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:284      LDXI16 RP0,[RP3+0]
.org 0x1CF2
    LDI16 RP1,0x0061 ; ahn8_ctype.c:285      LDI16 RP1,0x0061
.org 0x1CF6
    CMP16 RP0,RP1 ; ahn8_ctype.c:286      CMP16 RP0,RP1
.org 0x1CF8
    BGE +3 ; ahn8_ctype.c:287      BGE +3
.org 0x1CFA
    JMP 0x1D1D ; ahn8_ctype.c:288      JMP L_36
.org 0x1CFD
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:289      LDXI16 RP0,[RP3+0]
.org 0x1D00
    LDI16 RP1,0x007A ; ahn8_ctype.c:290      LDI16 RP1,0x007A
.org 0x1D04
    CMP16 RP0,RP1 ; ahn8_ctype.c:291      CMP16 RP0,RP1
.org 0x1D06
    LDI16 RP0,0x0001 ; ahn8_ctype.c:292      LDI16 RP0,1
.org 0x1D0A
    BLE +4 ; ahn8_ctype.c:293      BLE +4
.org 0x1D0C
    LDI16 RP0,0x0000 ; ahn8_ctype.c:294      LDI16 RP0,0
.org 0x1D10
    OR R0,R1 ; ahn8_ctype.c:295      OR R0,R1
.org 0x1D12
    LDI16 RP0,0x0000 ; ahn8_ctype.c:296      LDI16 RP0,0
.org 0x1D16
    BEQ +2 ; ahn8_ctype.c:297      BEQ +2
.org 0x1D18
    INC16 RP0 ; ahn8_ctype.c:298      INC16 RP0
.org 0x1D1A
    JMP 0x1D21 ; ahn8_ctype.c:299      JMP L_37
.org 0x1D1D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:301      LDI16 RP0,0
.org 0x1D21
    JMP 0x1D28 ; ahn8_ctype.c:303      JMP L_33
.org 0x1D24
    LDI16 RP0,0x0000 ; ahn8_ctype.c:305      LDI16 RP0,0
.org 0x1D28
    LDI16 RP1,0x0008 ; ahn8_ctype.c:307      LDI16 RP1,8
.org 0x1D2C
    ADD16 RP3,RP1 ; ahn8_ctype.c:308      ADD16 RP3,RP1
.org 0x1D2E
    RET ; ahn8_ctype.c:309      RET
.org 0x1D2F
    LDI16 RP1,0x0008 ; ahn8_ctype.c:313      LDI16 RP1,8
.org 0x1D33
    SUB16 RP3,RP1 ; ahn8_ctype.c:314      SUB16 RP3,RP1
.org 0x1D35
    LDI16 RP1,0xA000 ; ahn8_ctype.c:315      LDI16 RP1,0xA000
.org 0x1D39
    CMP16 RP3,RP1 ; ahn8_ctype.c:316      CMP16 RP3,RP1
.org 0x1D3B
    BHS +3 ; ahn8_ctype.c:317      BHS +3
.org 0x1D3D
    JMP 0x1FFB ; ahn8_ctype.c:318      JMP __frame_fault
.org 0x1D40
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:319      LDS16 RP0,[SP+2]
.org 0x1D43
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:320      STXI16 [RP3+0],RP0
.org 0x1D46
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:323      LDXI16 RP0,[RP3+0]
.org 0x1D49
    LDI16 RP1,0x0020 ; ahn8_ctype.c:324      LDI16 RP1,0x0020
.org 0x1D4D
    CMP16 RP0,RP1 ; ahn8_ctype.c:325      CMP16 RP0,RP1
.org 0x1D4F
    BGE +3 ; ahn8_ctype.c:326      BGE +3
.org 0x1D51
    JMP 0x1D74 ; ahn8_ctype.c:327      JMP L_41
.org 0x1D54
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:328      LDXI16 RP0,[RP3+0]
.org 0x1D57
    LDI16 RP1,0x007E ; ahn8_ctype.c:329      LDI16 RP1,0x007E
.org 0x1D5B
    CMP16 RP0,RP1 ; ahn8_ctype.c:330      CMP16 RP0,RP1
.org 0x1D5D
    LDI16 RP0,0x0001 ; ahn8_ctype.c:331      LDI16 RP0,1
.org 0x1D61
    BLE +4 ; ahn8_ctype.c:332      BLE +4
.org 0x1D63
    LDI16 RP0,0x0000 ; ahn8_ctype.c:333      LDI16 RP0,0
.org 0x1D67
    OR R0,R1 ; ahn8_ctype.c:334      OR R0,R1
.org 0x1D69
    LDI16 RP0,0x0000 ; ahn8_ctype.c:335      LDI16 RP0,0
.org 0x1D6D
    BEQ +2 ; ahn8_ctype.c:336      BEQ +2
.org 0x1D6F
    INC16 RP0 ; ahn8_ctype.c:337      INC16 RP0
.org 0x1D71
    JMP 0x1D78 ; ahn8_ctype.c:338      JMP L_42
.org 0x1D74
    LDI16 RP0,0x0000 ; ahn8_ctype.c:340      LDI16 RP0,0
.org 0x1D78
    JMP 0x1D7F ; ahn8_ctype.c:342      JMP L_38
.org 0x1D7B
    LDI16 RP0,0x0000 ; ahn8_ctype.c:344      LDI16 RP0,0
.org 0x1D7F
    LDI16 RP1,0x0008 ; ahn8_ctype.c:346      LDI16 RP1,8
.org 0x1D83
    ADD16 RP3,RP1 ; ahn8_ctype.c:347      ADD16 RP3,RP1
.org 0x1D85
    RET ; ahn8_ctype.c:348      RET
.org 0x1D86
    LDI16 RP1,0x0008 ; ahn8_ctype.c:352      LDI16 RP1,8
.org 0x1D8A
    SUB16 RP3,RP1 ; ahn8_ctype.c:353      SUB16 RP3,RP1
.org 0x1D8C
    LDI16 RP1,0xA000 ; ahn8_ctype.c:354      LDI16 RP1,0xA000
.org 0x1D90
    CMP16 RP3,RP1 ; ahn8_ctype.c:355      CMP16 RP3,RP1
.org 0x1D92
    BHS +3 ; ahn8_ctype.c:356      BHS +3
.org 0x1D94
    JMP 0x1FFB ; ahn8_ctype.c:357      JMP __frame_fault
.org 0x1D97
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:358      LDS16 RP0,[SP+2]
.org 0x1D9A
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:359      STXI16 [RP3+0],RP0
.org 0x1D9D
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:362      LDXI16 RP0,[RP3+0]
.org 0x1DA0
    PUSH16 RP0 ; ahn8_ctype.c:363      PUSH16 RP0
.org 0x1DA2
    CALL 0x1C81 ; ahn8_ctype.c:364      CALL c_69736772617068
.org 0x1DA5
    ADJSP +2 ; ahn8_ctype.c:365      ADJSP +2
.org 0x1DA7
    OR R0,R1 ; ahn8_ctype.c:366      OR R0,R1
.org 0x1DA9
    BNE +3 ; ahn8_ctype.c:367      BNE +3
.org 0x1DAB
    JMP 0x1DCF ; ahn8_ctype.c:368      JMP L_46
.org 0x1DAE
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:369      LDXI16 RP0,[RP3+0]
.org 0x1DB1
    PUSH16 RP0 ; ahn8_ctype.c:370      PUSH16 RP0
.org 0x1DB3
    CALL 0x1AAF ; ahn8_ctype.c:371      CALL c_6973616C6E756D
.org 0x1DB6
    ADJSP +2 ; ahn8_ctype.c:372      ADJSP +2
.org 0x1DB8
    OR R0,R1 ; ahn8_ctype.c:373      OR R0,R1
.org 0x1DBA
    LDI16 RP0,0x0000 ; ahn8_ctype.c:374      LDI16 RP0,0
.org 0x1DBE
    BNE +2 ; ahn8_ctype.c:375      BNE +2
.org 0x1DC0
    INC16 RP0 ; ahn8_ctype.c:376      INC16 RP0
.org 0x1DC2
    OR R0,R1 ; ahn8_ctype.c:377      OR R0,R1
.org 0x1DC4
    LDI16 RP0,0x0000 ; ahn8_ctype.c:378      LDI16 RP0,0
.org 0x1DC8
    BEQ +2 ; ahn8_ctype.c:379      BEQ +2
.org 0x1DCA
    INC16 RP0 ; ahn8_ctype.c:380      INC16 RP0
.org 0x1DCC
    JMP 0x1DD3 ; ahn8_ctype.c:381      JMP L_47
.org 0x1DCF
    LDI16 RP0,0x0000 ; ahn8_ctype.c:383      LDI16 RP0,0
.org 0x1DD3
    JMP 0x1DDA ; ahn8_ctype.c:385      JMP L_43
.org 0x1DD6
    LDI16 RP0,0x0000 ; ahn8_ctype.c:387      LDI16 RP0,0
.org 0x1DDA
    LDI16 RP1,0x0008 ; ahn8_ctype.c:389      LDI16 RP1,8
.org 0x1DDE
    ADD16 RP3,RP1 ; ahn8_ctype.c:390      ADD16 RP3,RP1
.org 0x1DE0
    RET ; ahn8_ctype.c:391      RET
.org 0x1DE1
    LDI16 RP1,0x0008 ; ahn8_ctype.c:395      LDI16 RP1,8
.org 0x1DE5
    SUB16 RP3,RP1 ; ahn8_ctype.c:396      SUB16 RP3,RP1
.org 0x1DE7
    LDI16 RP1,0xA000 ; ahn8_ctype.c:397      LDI16 RP1,0xA000
.org 0x1DEB
    CMP16 RP3,RP1 ; ahn8_ctype.c:398      CMP16 RP3,RP1
.org 0x1DED
    BHS +3 ; ahn8_ctype.c:399      BHS +3
.org 0x1DEF
    JMP 0x1FFB ; ahn8_ctype.c:400      JMP __frame_fault
.org 0x1DF2
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:401      LDS16 RP0,[SP+2]
.org 0x1DF5
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:402      STXI16 [RP3+0],RP0
.org 0x1DF8
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:405      LDXI16 RP0,[RP3+0]
.org 0x1DFB
    LDI16 RP1,0x0020 ; ahn8_ctype.c:406      LDI16 RP1,0x0020
.org 0x1DFF
    CMP16 RP0,RP1 ; ahn8_ctype.c:407      CMP16 RP0,RP1
.org 0x1E01
    BNE +3 ; ahn8_ctype.c:408      BNE +3
.org 0x1E03
    JMP 0x1E45 ; ahn8_ctype.c:409      JMP L_51
.org 0x1E06
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:410      LDXI16 RP0,[RP3+0]
.org 0x1E09
    LDI16 RP1,0x0009 ; ahn8_ctype.c:411      LDI16 RP1,0x0009
.org 0x1E0D
    CMP16 RP0,RP1 ; ahn8_ctype.c:412      CMP16 RP0,RP1
.org 0x1E0F
    BGE +3 ; ahn8_ctype.c:413      BGE +3
.org 0x1E11
    JMP 0x1E34 ; ahn8_ctype.c:414      JMP L_53
.org 0x1E14
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:415      LDXI16 RP0,[RP3+0]
.org 0x1E17
    LDI16 RP1,0x000D ; ahn8_ctype.c:416      LDI16 RP1,0x000D
.org 0x1E1B
    CMP16 RP0,RP1 ; ahn8_ctype.c:417      CMP16 RP0,RP1
.org 0x1E1D
    LDI16 RP0,0x0001 ; ahn8_ctype.c:418      LDI16 RP0,1
.org 0x1E21
    BLE +4 ; ahn8_ctype.c:419      BLE +4
.org 0x1E23
    LDI16 RP0,0x0000 ; ahn8_ctype.c:420      LDI16 RP0,0
.org 0x1E27
    OR R0,R1 ; ahn8_ctype.c:421      OR R0,R1
.org 0x1E29
    LDI16 RP0,0x0000 ; ahn8_ctype.c:422      LDI16 RP0,0
.org 0x1E2D
    BEQ +2 ; ahn8_ctype.c:423      BEQ +2
.org 0x1E2F
    INC16 RP0 ; ahn8_ctype.c:424      INC16 RP0
.org 0x1E31
    JMP 0x1E38 ; ahn8_ctype.c:425      JMP L_54
.org 0x1E34
    LDI16 RP0,0x0000 ; ahn8_ctype.c:427      LDI16 RP0,0
.org 0x1E38
    OR R0,R1 ; ahn8_ctype.c:429      OR R0,R1
.org 0x1E3A
    LDI16 RP0,0x0000 ; ahn8_ctype.c:430      LDI16 RP0,0
.org 0x1E3E
    BEQ +2 ; ahn8_ctype.c:431      BEQ +2
.org 0x1E40
    INC16 RP0 ; ahn8_ctype.c:432      INC16 RP0
.org 0x1E42
    JMP 0x1E49 ; ahn8_ctype.c:433      JMP L_52
.org 0x1E45
    LDI16 RP0,0x0001 ; ahn8_ctype.c:435      LDI16 RP0,1
.org 0x1E49
    JMP 0x1E50 ; ahn8_ctype.c:437      JMP L_48
.org 0x1E4C
    LDI16 RP0,0x0000 ; ahn8_ctype.c:439      LDI16 RP0,0
.org 0x1E50
    LDI16 RP1,0x0008 ; ahn8_ctype.c:441      LDI16 RP1,8
.org 0x1E54
    ADD16 RP3,RP1 ; ahn8_ctype.c:442      ADD16 RP3,RP1
.org 0x1E56
    RET ; ahn8_ctype.c:443      RET
.org 0x1E57
    LDI16 RP1,0x0008 ; ahn8_ctype.c:447      LDI16 RP1,8
.org 0x1E5B
    SUB16 RP3,RP1 ; ahn8_ctype.c:448      SUB16 RP3,RP1
.org 0x1E5D
    LDI16 RP1,0xA000 ; ahn8_ctype.c:449      LDI16 RP1,0xA000
.org 0x1E61
    CMP16 RP3,RP1 ; ahn8_ctype.c:450      CMP16 RP3,RP1
.org 0x1E63
    BHS +3 ; ahn8_ctype.c:451      BHS +3
.org 0x1E65
    JMP 0x1FFB ; ahn8_ctype.c:452      JMP __frame_fault
.org 0x1E68
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:453      LDS16 RP0,[SP+2]
.org 0x1E6B
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:454      STXI16 [RP3+0],RP0
.org 0x1E6E
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:457      LDXI16 RP0,[RP3+0]
.org 0x1E71
    LDI16 RP1,0x0041 ; ahn8_ctype.c:458      LDI16 RP1,0x0041
.org 0x1E75
    CMP16 RP0,RP1 ; ahn8_ctype.c:459      CMP16 RP0,RP1
.org 0x1E77
    BGE +3 ; ahn8_ctype.c:460      BGE +3
.org 0x1E79
    JMP 0x1E9C ; ahn8_ctype.c:461      JMP L_58
.org 0x1E7C
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:462      LDXI16 RP0,[RP3+0]
.org 0x1E7F
    LDI16 RP1,0x005A ; ahn8_ctype.c:463      LDI16 RP1,0x005A
.org 0x1E83
    CMP16 RP0,RP1 ; ahn8_ctype.c:464      CMP16 RP0,RP1
.org 0x1E85
    LDI16 RP0,0x0001 ; ahn8_ctype.c:465      LDI16 RP0,1
.org 0x1E89
    BLE +4 ; ahn8_ctype.c:466      BLE +4
.org 0x1E8B
    LDI16 RP0,0x0000 ; ahn8_ctype.c:467      LDI16 RP0,0
.org 0x1E8F
    OR R0,R1 ; ahn8_ctype.c:468      OR R0,R1
.org 0x1E91
    LDI16 RP0,0x0000 ; ahn8_ctype.c:469      LDI16 RP0,0
.org 0x1E95
    BEQ +2 ; ahn8_ctype.c:470      BEQ +2
.org 0x1E97
    INC16 RP0 ; ahn8_ctype.c:471      INC16 RP0
.org 0x1E99
    JMP 0x1EA0 ; ahn8_ctype.c:472      JMP L_59
.org 0x1E9C
    LDI16 RP0,0x0000 ; ahn8_ctype.c:474      LDI16 RP0,0
.org 0x1EA0
    JMP 0x1EA7 ; ahn8_ctype.c:476      JMP L_55
.org 0x1EA3
    LDI16 RP0,0x0000 ; ahn8_ctype.c:478      LDI16 RP0,0
.org 0x1EA7
    LDI16 RP1,0x0008 ; ahn8_ctype.c:480      LDI16 RP1,8
.org 0x1EAB
    ADD16 RP3,RP1 ; ahn8_ctype.c:481      ADD16 RP3,RP1
.org 0x1EAD
    RET ; ahn8_ctype.c:482      RET
.org 0x1EAE
    LDI16 RP1,0x0008 ; ahn8_ctype.c:486      LDI16 RP1,8
.org 0x1EB2
    SUB16 RP3,RP1 ; ahn8_ctype.c:487      SUB16 RP3,RP1
.org 0x1EB4
    LDI16 RP1,0xA000 ; ahn8_ctype.c:488      LDI16 RP1,0xA000
.org 0x1EB8
    CMP16 RP3,RP1 ; ahn8_ctype.c:489      CMP16 RP3,RP1
.org 0x1EBA
    BHS +3 ; ahn8_ctype.c:490      BHS +3
.org 0x1EBC
    JMP 0x1FFB ; ahn8_ctype.c:491      JMP __frame_fault
.org 0x1EBF
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:492      LDS16 RP0,[SP+2]
.org 0x1EC2
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:493      STXI16 [RP3+0],RP0
.org 0x1EC5
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:496      LDXI16 RP0,[RP3+0]
.org 0x1EC8
    PUSH16 RP0 ; ahn8_ctype.c:497      PUSH16 RP0
.org 0x1ECA
    CALL 0x1C2A ; ahn8_ctype.c:498      CALL c_69736469676974
.org 0x1ECD
    ADJSP +2 ; ahn8_ctype.c:499      ADJSP +2
.org 0x1ECF
    OR R0,R1 ; ahn8_ctype.c:500      OR R0,R1
.org 0x1ED1
    BEQ +3 ; ahn8_ctype.c:501      BEQ +3
.org 0x1ED3
    JMP 0x1F15 ; ahn8_ctype.c:502      JMP L_65
.org 0x1ED6
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:503      LDXI16 RP0,[RP3+0]
.org 0x1ED9
    LDI16 RP1,0x0061 ; ahn8_ctype.c:504      LDI16 RP1,0x0061
.org 0x1EDD
    CMP16 RP0,RP1 ; ahn8_ctype.c:505      CMP16 RP0,RP1
.org 0x1EDF
    BGE +3 ; ahn8_ctype.c:506      BGE +3
.org 0x1EE1
    JMP 0x1F04 ; ahn8_ctype.c:507      JMP L_67
.org 0x1EE4
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:508      LDXI16 RP0,[RP3+0]
.org 0x1EE7
    LDI16 RP1,0x0066 ; ahn8_ctype.c:509      LDI16 RP1,0x0066
.org 0x1EEB
    CMP16 RP0,RP1 ; ahn8_ctype.c:510      CMP16 RP0,RP1
.org 0x1EED
    LDI16 RP0,0x0001 ; ahn8_ctype.c:511      LDI16 RP0,1
.org 0x1EF1
    BLE +4 ; ahn8_ctype.c:512      BLE +4
.org 0x1EF3
    LDI16 RP0,0x0000 ; ahn8_ctype.c:513      LDI16 RP0,0
.org 0x1EF7
    OR R0,R1 ; ahn8_ctype.c:514      OR R0,R1
.org 0x1EF9
    LDI16 RP0,0x0000 ; ahn8_ctype.c:515      LDI16 RP0,0
.org 0x1EFD
    BEQ +2 ; ahn8_ctype.c:516      BEQ +2
.org 0x1EFF
    INC16 RP0 ; ahn8_ctype.c:517      INC16 RP0
.org 0x1F01
    JMP 0x1F08 ; ahn8_ctype.c:518      JMP L_68
.org 0x1F04
    LDI16 RP0,0x0000 ; ahn8_ctype.c:520      LDI16 RP0,0
.org 0x1F08
    OR R0,R1 ; ahn8_ctype.c:522      OR R0,R1
.org 0x1F0A
    LDI16 RP0,0x0000 ; ahn8_ctype.c:523      LDI16 RP0,0
.org 0x1F0E
    BEQ +2 ; ahn8_ctype.c:524      BEQ +2
.org 0x1F10
    INC16 RP0 ; ahn8_ctype.c:525      INC16 RP0
.org 0x1F12
    JMP 0x1F19 ; ahn8_ctype.c:526      JMP L_66
.org 0x1F15
    LDI16 RP0,0x0001 ; ahn8_ctype.c:528      LDI16 RP0,1
.org 0x1F19
    OR R0,R1 ; ahn8_ctype.c:530      OR R0,R1
.org 0x1F1B
    BEQ +3 ; ahn8_ctype.c:531      BEQ +3
.org 0x1F1D
    JMP 0x1F5F ; ahn8_ctype.c:532      JMP L_63
.org 0x1F20
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:533      LDXI16 RP0,[RP3+0]
.org 0x1F23
    LDI16 RP1,0x0041 ; ahn8_ctype.c:534      LDI16 RP1,0x0041
.org 0x1F27
    CMP16 RP0,RP1 ; ahn8_ctype.c:535      CMP16 RP0,RP1
.org 0x1F29
    BGE +3 ; ahn8_ctype.c:536      BGE +3
.org 0x1F2B
    JMP 0x1F4E ; ahn8_ctype.c:537      JMP L_69
.org 0x1F2E
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:538      LDXI16 RP0,[RP3+0]
.org 0x1F31
    LDI16 RP1,0x0046 ; ahn8_ctype.c:539      LDI16 RP1,0x0046
.org 0x1F35
    CMP16 RP0,RP1 ; ahn8_ctype.c:540      CMP16 RP0,RP1
.org 0x1F37
    LDI16 RP0,0x0001 ; ahn8_ctype.c:541      LDI16 RP0,1
.org 0x1F3B
    BLE +4 ; ahn8_ctype.c:542      BLE +4
.org 0x1F3D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:543      LDI16 RP0,0
.org 0x1F41
    OR R0,R1 ; ahn8_ctype.c:544      OR R0,R1
.org 0x1F43
    LDI16 RP0,0x0000 ; ahn8_ctype.c:545      LDI16 RP0,0
.org 0x1F47
    BEQ +2 ; ahn8_ctype.c:546      BEQ +2
.org 0x1F49
    INC16 RP0 ; ahn8_ctype.c:547      INC16 RP0
.org 0x1F4B
    JMP 0x1F52 ; ahn8_ctype.c:548      JMP L_70
.org 0x1F4E
    LDI16 RP0,0x0000 ; ahn8_ctype.c:550      LDI16 RP0,0
.org 0x1F52
    OR R0,R1 ; ahn8_ctype.c:552      OR R0,R1
.org 0x1F54
    LDI16 RP0,0x0000 ; ahn8_ctype.c:553      LDI16 RP0,0
.org 0x1F58
    BEQ +2 ; ahn8_ctype.c:554      BEQ +2
.org 0x1F5A
    INC16 RP0 ; ahn8_ctype.c:555      INC16 RP0
.org 0x1F5C
    JMP 0x1F63 ; ahn8_ctype.c:556      JMP L_64
.org 0x1F5F
    LDI16 RP0,0x0001 ; ahn8_ctype.c:558      LDI16 RP0,1
.org 0x1F63
    JMP 0x1F6A ; ahn8_ctype.c:560      JMP L_60
.org 0x1F66
    LDI16 RP0,0x0000 ; ahn8_ctype.c:562      LDI16 RP0,0
.org 0x1F6A
    LDI16 RP1,0x0008 ; ahn8_ctype.c:564      LDI16 RP1,8
.org 0x1F6E
    ADD16 RP3,RP1 ; ahn8_ctype.c:565      ADD16 RP3,RP1
.org 0x1F70
    RET ; ahn8_ctype.c:566      RET
.org 0x1F71
    LDI16 RP1,0x0008 ; ahn8_ctype.c:570      LDI16 RP1,8
.org 0x1F75
    SUB16 RP3,RP1 ; ahn8_ctype.c:571      SUB16 RP3,RP1
.org 0x1F77
    LDI16 RP1,0xA000 ; ahn8_ctype.c:572      LDI16 RP1,0xA000
.org 0x1F7B
    CMP16 RP3,RP1 ; ahn8_ctype.c:573      CMP16 RP3,RP1
.org 0x1F7D
    BHS +3 ; ahn8_ctype.c:574      BHS +3
.org 0x1F7F
    JMP 0x1FFB ; ahn8_ctype.c:575      JMP __frame_fault
.org 0x1F82
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:576      LDS16 RP0,[SP+2]
.org 0x1F85
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:577      STXI16 [RP3+0],RP0
.org 0x1F88
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:580      LDXI16 RP0,[RP3+0]
.org 0x1F8B
    PUSH16 RP0 ; ahn8_ctype.c:581      PUSH16 RP0
.org 0x1F8D
    CALL 0x1E57 ; ahn8_ctype.c:582      CALL c_69737570706572
.org 0x1F90
    ADJSP +2 ; ahn8_ctype.c:583      ADJSP +2
.org 0x1F92
    OR R0,R1 ; ahn8_ctype.c:584      OR R0,R1
.org 0x1F94
    BNE +3 ; ahn8_ctype.c:585      BNE +3
.org 0x1F96
    JMP 0x1FA5 ; ahn8_ctype.c:586      JMP L_74
.org 0x1F99
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:587      LDXI16 RP0,[RP3+0]
.org 0x1F9C
    LDI16 RP1,0x0020 ; ahn8_ctype.c:588      LDI16 RP1,0x0020
.org 0x1FA0
    ADD16 RP0,RP1 ; ahn8_ctype.c:589      ADD16 RP0,RP1
.org 0x1FA2
    JMP 0x1FA8 ; ahn8_ctype.c:590      JMP L_75
.org 0x1FA5
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:592      LDXI16 RP0,[RP3+0]
.org 0x1FA8
    JMP 0x1FAF ; ahn8_ctype.c:594      JMP L_71
.org 0x1FAB
    LDI16 RP0,0x0000 ; ahn8_ctype.c:596      LDI16 RP0,0
.org 0x1FAF
    LDI16 RP1,0x0008 ; ahn8_ctype.c:598      LDI16 RP1,8
.org 0x1FB3
    ADD16 RP3,RP1 ; ahn8_ctype.c:599      ADD16 RP3,RP1
.org 0x1FB5
    RET ; ahn8_ctype.c:600      RET
.org 0x1FB6
    LDI16 RP1,0x0008 ; ahn8_ctype.c:604      LDI16 RP1,8
.org 0x1FBA
    SUB16 RP3,RP1 ; ahn8_ctype.c:605      SUB16 RP3,RP1
.org 0x1FBC
    LDI16 RP1,0xA000 ; ahn8_ctype.c:606      LDI16 RP1,0xA000
.org 0x1FC0
    CMP16 RP3,RP1 ; ahn8_ctype.c:607      CMP16 RP3,RP1
.org 0x1FC2
    BHS +3 ; ahn8_ctype.c:608      BHS +3
.org 0x1FC4
    JMP 0x1FFB ; ahn8_ctype.c:609      JMP __frame_fault
.org 0x1FC7
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:610      LDS16 RP0,[SP+2]
.org 0x1FCA
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:611      STXI16 [RP3+0],RP0
.org 0x1FCD
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:614      LDXI16 RP0,[RP3+0]
.org 0x1FD0
    PUSH16 RP0 ; ahn8_ctype.c:615      PUSH16 RP0
.org 0x1FD2
    CALL 0x1CD8 ; ahn8_ctype.c:616      CALL c_69736C6F776572
.org 0x1FD5
    ADJSP +2 ; ahn8_ctype.c:617      ADJSP +2
.org 0x1FD7
    OR R0,R1 ; ahn8_ctype.c:618      OR R0,R1
.org 0x1FD9
    BNE +3 ; ahn8_ctype.c:619      BNE +3
.org 0x1FDB
    JMP 0x1FEA ; ahn8_ctype.c:620      JMP L_79
.org 0x1FDE
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:621      LDXI16 RP0,[RP3+0]
.org 0x1FE1
    LDI16 RP1,0x0020 ; ahn8_ctype.c:622      LDI16 RP1,0x0020
.org 0x1FE5
    SUB16 RP0,RP1 ; ahn8_ctype.c:623      SUB16 RP0,RP1
.org 0x1FE7
    JMP 0x1FED ; ahn8_ctype.c:624      JMP L_80
.org 0x1FEA
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:626      LDXI16 RP0,[RP3+0]
.org 0x1FED
    JMP 0x1FF4 ; ahn8_ctype.c:628      JMP L_76
.org 0x1FF0
    LDI16 RP0,0x0000 ; ahn8_ctype.c:630      LDI16 RP0,0
.org 0x1FF4
    LDI16 RP1,0x0008 ; ahn8_ctype.c:632      LDI16 RP1,8
.org 0x1FF8
    ADD16 RP3,RP1 ; ahn8_ctype.c:633      ADD16 RP3,RP1
.org 0x1FFA
    RET ; ahn8_ctype.c:634      RET
.org 0x1FFB
    HALT ; ahn8_ctype.c:636      HALT
.org 0x1FFC
    JR -3 ; ahn8_ctype.c:637      JR __frame_fault
.org 0x1FFE
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:12      LDI16 RP0,0x0001
.org 0x2002
    ST16 [0x8014],RP0 ; ahn8_stdlib.c:13      ST16 [g_random_state_0+0],RP0
.org 0x2006
    RET ; ahn8_stdlib.c:14      RET
.org 0x2007
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:18      LDI16 RP1,8
.org 0x200B
    SUB16 RP3,RP1 ; ahn8_stdlib.c:19      SUB16 RP3,RP1
.org 0x200D
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:20      LDI16 RP1,0xA000
.org 0x2011
    CMP16 RP3,RP1 ; ahn8_stdlib.c:21      CMP16 RP3,RP1
.org 0x2013
    BHS +3 ; ahn8_stdlib.c:22      BHS +3
.org 0x2015
    JMP 0x220E ; ahn8_stdlib.c:23      JMP __frame_fault
.org 0x2018
    LDS16 RP0,[SP+2] ; ahn8_stdlib.c:24      LDS16 RP0,[SP+2]
.org 0x201B
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:25      STXI16 [RP3+0],RP0
.org 0x201E
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:28      LDXI16 RP0,[RP3+0]
.org 0x2021
    LDI16 RP1,0x0000 ; ahn8_stdlib.c:29      LDI16 RP1,0x0000
.org 0x2025
    CMP16 RP0,RP1 ; ahn8_stdlib.c:30      CMP16 RP0,RP1
.org 0x2027
    BLT +3 ; ahn8_stdlib.c:31      BLT +3
.org 0x2029
    JMP 0x2038 ; ahn8_stdlib.c:32      JMP L_4
.org 0x202C
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:33      LDXI16 RP0,[RP3+0]
.org 0x202F
    NOT R0 ; ahn8_stdlib.c:34      NOT R0
.org 0x2031
    NOT R1 ; ahn8_stdlib.c:35      NOT R1
.org 0x2033
    INC16 RP0 ; ahn8_stdlib.c:36      INC16 RP0
.org 0x2035
    JMP 0x203B ; ahn8_stdlib.c:37      JMP L_5
.org 0x2038
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:39      LDXI16 RP0,[RP3+0]
.org 0x203B
    JMP 0x2042 ; ahn8_stdlib.c:41      JMP L_1
.org 0x203E
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:43      LDI16 RP0,0
.org 0x2042
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:45      LDI16 RP1,8
.org 0x2046
    ADD16 RP3,RP1 ; ahn8_stdlib.c:46      ADD16 RP3,RP1
.org 0x2048
    RET ; ahn8_stdlib.c:47      RET
.org 0x2049
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:51      LDI16 RP1,8
.org 0x204D
    SUB16 RP3,RP1 ; ahn8_stdlib.c:52      SUB16 RP3,RP1
.org 0x204F
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:53      LDI16 RP1,0xA000
.org 0x2053
    CMP16 RP3,RP1 ; ahn8_stdlib.c:54      CMP16 RP3,RP1
.org 0x2055
    BHS +3 ; ahn8_stdlib.c:55      BHS +3
.org 0x2057
    JMP 0x220E ; ahn8_stdlib.c:56      JMP __frame_fault
.org 0x205A
    LDS16 RP0,[SP+2] ; ahn8_stdlib.c:57      LDS16 RP0,[SP+2]
.org 0x205D
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:58      STXI16 [RP3+0],RP0
.org 0x2060
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:62      LDXI16 RP0,[RP3+0]
.org 0x2063
    LDX R0,[RP0] ; ahn8_stdlib.c:63      LDX R0,[RP0]
.org 0x2065
    LDI R1,0x00 ; ahn8_stdlib.c:64      LDI R1,0
.org 0x2068
    LDI16 RP1,0x0020 ; ahn8_stdlib.c:65      LDI16 RP1,0x0020
.org 0x206C
    CMP16 RP0,RP1 ; ahn8_stdlib.c:66      CMP16 RP0,RP1
.org 0x206E
    BNE +3 ; ahn8_stdlib.c:67      BNE +3
.org 0x2070
    JMP 0x20BC ; ahn8_stdlib.c:68      JMP L_13
.org 0x2073
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:69      LDXI16 RP0,[RP3+0]
.org 0x2076
    LDX R0,[RP0] ; ahn8_stdlib.c:70      LDX R0,[RP0]
.org 0x2078
    LDI R1,0x00 ; ahn8_stdlib.c:71      LDI R1,0
.org 0x207B
    LDI16 RP1,0x0009 ; ahn8_stdlib.c:72      LDI16 RP1,0x0009
.org 0x207F
    CMP16 RP0,RP1 ; ahn8_stdlib.c:73      CMP16 RP0,RP1
.org 0x2081
    BGE +3 ; ahn8_stdlib.c:74      BGE +3
.org 0x2083
    JMP 0x20AB ; ahn8_stdlib.c:75      JMP L_15
.org 0x2086
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:76      LDXI16 RP0,[RP3+0]
.org 0x2089
    LDX R0,[RP0] ; ahn8_stdlib.c:77      LDX R0,[RP0]
.org 0x208B
    LDI R1,0x00 ; ahn8_stdlib.c:78      LDI R1,0
.org 0x208E
    LDI16 RP1,0x000D ; ahn8_stdlib.c:79      LDI16 RP1,0x000D
.org 0x2092
    CMP16 RP0,RP1 ; ahn8_stdlib.c:80      CMP16 RP0,RP1
.org 0x2094
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:81      LDI16 RP0,1
.org 0x2098
    BLE +4 ; ahn8_stdlib.c:82      BLE +4
.org 0x209A
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:83      LDI16 RP0,0
.org 0x209E
    OR R0,R1 ; ahn8_stdlib.c:84      OR R0,R1
.org 0x20A0
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:85      LDI16 RP0,0
.org 0x20A4
    BEQ +2 ; ahn8_stdlib.c:86      BEQ +2
.org 0x20A6
    INC16 RP0 ; ahn8_stdlib.c:87      INC16 RP0
.org 0x20A8
    JMP 0x20AF ; ahn8_stdlib.c:88      JMP L_16
.org 0x20AB
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:90      LDI16 RP0,0
.org 0x20AF
    OR R0,R1 ; ahn8_stdlib.c:92      OR R0,R1
.org 0x20B1
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:93      LDI16 RP0,0
.org 0x20B5
    BEQ +2 ; ahn8_stdlib.c:94      BEQ +2
.org 0x20B7
    INC16 RP0 ; ahn8_stdlib.c:95      INC16 RP0
.org 0x20B9
    JMP 0x20C0 ; ahn8_stdlib.c:96      JMP L_14
.org 0x20BC
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:98      LDI16 RP0,1
.org 0x20C0
    OR R0,R1 ; ahn8_stdlib.c:100      OR R0,R1
.org 0x20C2
    BNE +3 ; ahn8_stdlib.c:101      BNE +3
.org 0x20C4
    JMP 0x20D2 ; ahn8_stdlib.c:102      JMP L_12
.org 0x20C7
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:103      LDXI16 RP0,[RP3+0]
.org 0x20CA
    INC16 RP0 ; ahn8_stdlib.c:104      INC16 RP0
.org 0x20CC
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:105      STXI16 [RP3+0],RP0
.org 0x20CF
    JMP 0x2060 ; ahn8_stdlib.c:107      JMP L_10
.org 0x20D2
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:111      LDI16 RP0,0x0001
.org 0x20D6
    STXI16 [RP3+2],RP0 ; ahn8_stdlib.c:112      STXI16 [RP3+2],RP0
.org 0x20D9
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:115      LDXI16 RP0,[RP3+0]
.org 0x20DC
    LDX R0,[RP0] ; ahn8_stdlib.c:116      LDX R0,[RP0]
.org 0x20DE
    LDI R1,0x00 ; ahn8_stdlib.c:117      LDI R1,0
.org 0x20E1
    LDI16 RP1,0x002D ; ahn8_stdlib.c:118      LDI16 RP1,0x002D
.org 0x20E5
    CMP16 RP0,RP1 ; ahn8_stdlib.c:119      CMP16 RP0,RP1
.org 0x20E7
    BEQ +3 ; ahn8_stdlib.c:120      BEQ +3
.org 0x20E9
    JMP 0x20FE ; ahn8_stdlib.c:121      JMP L_18
.org 0x20EC
    LDI16 RP0,0xFFFF ; ahn8_stdlib.c:122      LDI16 RP0,0xFFFF
.org 0x20F0
    STXI16 [RP3+2],RP0 ; ahn8_stdlib.c:123      STXI16 [RP3+2],RP0
.org 0x20F3
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:124      LDXI16 RP0,[RP3+0]
.org 0x20F6
    INC16 RP0 ; ahn8_stdlib.c:125      INC16 RP0
.org 0x20F8
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:126      STXI16 [RP3+0],RP0
.org 0x20FB
    JMP 0x2119 ; ahn8_stdlib.c:128      JMP L_19
.org 0x20FE
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:131      LDXI16 RP0,[RP3+0]
.org 0x2101
    LDX R0,[RP0] ; ahn8_stdlib.c:132      LDX R0,[RP0]
.org 0x2103
    LDI R1,0x00 ; ahn8_stdlib.c:133      LDI R1,0
.org 0x2106
    LDI16 RP1,0x002B ; ahn8_stdlib.c:134      LDI16 RP1,0x002B
.org 0x210A
    CMP16 RP0,RP1 ; ahn8_stdlib.c:135      CMP16 RP0,RP1
.org 0x210C
    BEQ +3 ; ahn8_stdlib.c:136      BEQ +3
.org 0x210E
    JMP 0x2119 ; ahn8_stdlib.c:137      JMP L_21
.org 0x2111
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:138      LDXI16 RP0,[RP3+0]
.org 0x2114
    INC16 RP0 ; ahn8_stdlib.c:139      INC16 RP0
.org 0x2116
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:140      STXI16 [RP3+0],RP0
.org 0x2119
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:144      LDI16 RP0,0x0000
.org 0x211D
    STXI16 [RP3+4],RP0 ; ahn8_stdlib.c:145      STXI16 [RP3+4],RP0
.org 0x2120
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:149      LDXI16 RP0,[RP3+0]
.org 0x2123
    LDX R0,[RP0] ; ahn8_stdlib.c:150      LDX R0,[RP0]
.org 0x2125
    LDI R1,0x00 ; ahn8_stdlib.c:151      LDI R1,0
.org 0x2128
    LDI16 RP1,0x0030 ; ahn8_stdlib.c:152      LDI16 RP1,0x0030
.org 0x212C
    CMP16 RP0,RP1 ; ahn8_stdlib.c:153      CMP16 RP0,RP1
.org 0x212E
    BGE +3 ; ahn8_stdlib.c:154      BGE +3
.org 0x2130
    JMP 0x2158 ; ahn8_stdlib.c:155      JMP L_28
.org 0x2133
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:156      LDXI16 RP0,[RP3+0]
.org 0x2136
    LDX R0,[RP0] ; ahn8_stdlib.c:157      LDX R0,[RP0]
.org 0x2138
    LDI R1,0x00 ; ahn8_stdlib.c:158      LDI R1,0
.org 0x213B
    LDI16 RP1,0x0039 ; ahn8_stdlib.c:159      LDI16 RP1,0x0039
.org 0x213F
    CMP16 RP0,RP1 ; ahn8_stdlib.c:160      CMP16 RP0,RP1
.org 0x2141
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:161      LDI16 RP0,1
.org 0x2145
    BLE +4 ; ahn8_stdlib.c:162      BLE +4
.org 0x2147
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:163      LDI16 RP0,0
.org 0x214B
    OR R0,R1 ; ahn8_stdlib.c:164      OR R0,R1
.org 0x214D
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:165      LDI16 RP0,0
.org 0x2151
    BEQ +2 ; ahn8_stdlib.c:166      BEQ +2
.org 0x2153
    INC16 RP0 ; ahn8_stdlib.c:167      INC16 RP0
.org 0x2155
    JMP 0x215C ; ahn8_stdlib.c:168      JMP L_29
.org 0x2158
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:170      LDI16 RP0,0
.org 0x215C
    OR R0,R1 ; ahn8_stdlib.c:172      OR R0,R1
.org 0x215E
    BNE +3 ; ahn8_stdlib.c:173      BNE +3
.org 0x2160
    JMP 0x2192 ; ahn8_stdlib.c:174      JMP L_27
.org 0x2163
    LDXI16 RP0,[RP3+4] ; ahn8_stdlib.c:175      LDXI16 RP0,[RP3+4]
.org 0x2166
    LDI16 RP1,0x000A ; ahn8_stdlib.c:176      LDI16 RP1,0x000A
.org 0x216A
    CALL 0x2211 ; ahn8_stdlib.c:177      CALL __mul
.org 0x216D
    PUSH16 RP0 ; ahn8_stdlib.c:178      PUSH16 RP0
.org 0x216F
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:179      LDXI16 RP0,[RP3+0]
.org 0x2172
    MOV16 RP2,RP0 ; ahn8_stdlib.c:180      MOV16 RP2,RP0
.org 0x2174
    INC16 RP0 ; ahn8_stdlib.c:181      INC16 RP0
.org 0x2176
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:182      STXI16 [RP3+0],RP0
.org 0x2179
    MOV16 RP0,RP2 ; ahn8_stdlib.c:183      MOV16 RP0,RP2
.org 0x217B
    LDX R0,[RP0] ; ahn8_stdlib.c:184      LDX R0,[RP0]
.org 0x217D
    LDI R1,0x00 ; ahn8_stdlib.c:185      LDI R1,0
.org 0x2180
    LDI16 RP1,0x0030 ; ahn8_stdlib.c:186      LDI16 RP1,0x0030
.org 0x2184
    SUB16 RP0,RP1 ; ahn8_stdlib.c:187      SUB16 RP0,RP1
.org 0x2186
    MOV16 RP1,RP0 ; ahn8_stdlib.c:188      MOV16 RP1,RP0
.org 0x2188
    POP16 RP0 ; ahn8_stdlib.c:189      POP16 RP0
.org 0x218A
    ADD16 RP0,RP1 ; ahn8_stdlib.c:190      ADD16 RP0,RP1
.org 0x218C
    STXI16 [RP3+4],RP0 ; ahn8_stdlib.c:191      STXI16 [RP3+4],RP0
.org 0x218F
    JMP 0x2120 ; ahn8_stdlib.c:193      JMP L_25
.org 0x2192
    LDXI16 RP0,[RP3+2] ; ahn8_stdlib.c:197      LDXI16 RP0,[RP3+2]
.org 0x2195
    LDXI16 RP1,[RP3+4] ; ahn8_stdlib.c:198      LDXI16 RP1,[RP3+4]
.org 0x2198
    CALL 0x2211 ; ahn8_stdlib.c:199      CALL __mul
.org 0x219B
    JMP 0x21A2 ; ahn8_stdlib.c:200      JMP L_6
.org 0x219E
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:202      LDI16 RP0,0
.org 0x21A2
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:204      LDI16 RP1,8
.org 0x21A6
    ADD16 RP3,RP1 ; ahn8_stdlib.c:205      ADD16 RP3,RP1
.org 0x21A8
    RET ; ahn8_stdlib.c:206      RET
.org 0x21A9
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:210      LDI16 RP1,8
.org 0x21AD
    SUB16 RP3,RP1 ; ahn8_stdlib.c:211      SUB16 RP3,RP1
.org 0x21AF
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:212      LDI16 RP1,0xA000
.org 0x21B3
    CMP16 RP3,RP1 ; ahn8_stdlib.c:213      CMP16 RP3,RP1
.org 0x21B5
    BHS +3 ; ahn8_stdlib.c:214      BHS +3
.org 0x21B7
    JMP 0x220E ; ahn8_stdlib.c:215      JMP __frame_fault
.org 0x21BA
    LD16 RP0,[0x8014] ; ahn8_stdlib.c:218      LD16 RP0,[g_random_state_0]
.org 0x21BE
    LDI16 RP1,0x6255 ; ahn8_stdlib.c:219      LDI16 RP1,0x6255
.org 0x21C2
    CALL 0x2211 ; ahn8_stdlib.c:220      CALL __mul
.org 0x21C5
    LDI16 RP1,0x3619 ; ahn8_stdlib.c:221      LDI16 RP1,0x3619
.org 0x21C9
    ADD16 RP0,RP1 ; ahn8_stdlib.c:222      ADD16 RP0,RP1
.org 0x21CB
    ST16 [0x8014],RP0 ; ahn8_stdlib.c:223      ST16 [g_random_state_0+0],RP0
.org 0x21CF
    LD16 RP0,[0x8014] ; ahn8_stdlib.c:224      LD16 RP0,[g_random_state_0]
.org 0x21D3
    SHR R1 ; ahn8_stdlib.c:225      SHR R1
.org 0x21D5
    RCR R0 ; ahn8_stdlib.c:226      RCR R0
.org 0x21D7
    JMP 0x21DE ; ahn8_stdlib.c:227      JMP L_30
.org 0x21DA
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:229      LDI16 RP0,0
.org 0x21DE
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:231      LDI16 RP1,8
.org 0x21E2
    ADD16 RP3,RP1 ; ahn8_stdlib.c:232      ADD16 RP3,RP1
.org 0x21E4
    RET ; ahn8_stdlib.c:233      RET
.org 0x21E5
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:237      LDI16 RP1,8
.org 0x21E9
    SUB16 RP3,RP1 ; ahn8_stdlib.c:238      SUB16 RP3,RP1
.org 0x21EB
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:239      LDI16 RP1,0xA000
.org 0x21EF
    CMP16 RP3,RP1 ; ahn8_stdlib.c:240      CMP16 RP3,RP1
.org 0x21F1
    BHS +3 ; ahn8_stdlib.c:241      BHS +3
.org 0x21F3
    JMP 0x220E ; ahn8_stdlib.c:242      JMP __frame_fault
.org 0x21F6
    LDS16 RP0,[SP+2] ; ahn8_stdlib.c:243      LDS16 RP0,[SP+2]
.org 0x21F9
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:244      STXI16 [RP3+0],RP0
.org 0x21FC
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:247      LDXI16 RP0,[RP3+0]
.org 0x21FF
    ST16 [0x8014],RP0 ; ahn8_stdlib.c:248      ST16 [g_random_state_0+0],RP0
.org 0x2203
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:250      LDI16 RP0,0
.org 0x2207
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:252      LDI16 RP1,8
.org 0x220B
    ADD16 RP3,RP1 ; ahn8_stdlib.c:253      ADD16 RP3,RP1
.org 0x220D
    RET ; ahn8_stdlib.c:254      RET
.org 0x220E
    HALT ; ahn8_stdlib.c:256      HALT
.org 0x220F
    JR -3 ; ahn8_stdlib.c:257      JR __frame_fault
.org 0x2211
    LDI16 RP2,0x0000 ; ahn8_stdlib.c:260      LDI16 RP2,0
.org 0x2215
    SHR R3 ; ahn8_stdlib.c:262      SHR R3
.org 0x2217
    RCR R2 ; ahn8_stdlib.c:263      RCR R2
.org 0x2219
    BCC +2 ; ahn8_stdlib.c:264      BCC __mul_next
.org 0x221B
    ADD16 RP2,RP0 ; ahn8_stdlib.c:265      ADD16 RP2,RP0
.org 0x221D
    ADD16 RP0,RP0 ; ahn8_stdlib.c:267      ADD16 RP0,RP0
.org 0x221F
    TEST R3,R3 ; ahn8_stdlib.c:268      TEST R3,R3
.org 0x2221
    BNE -14 ; ahn8_stdlib.c:269      BNE __mul_loop
.org 0x2223
    TEST R2,R2 ; ahn8_stdlib.c:270      TEST R2,R2
.org 0x2225
    BNE -18 ; ahn8_stdlib.c:271      BNE __mul_loop
.org 0x2227
    MOV16 RP0,RP2 ; ahn8_stdlib.c:272      MOV16 RP0,RP2
.org 0x2229
    RET ; ahn8_stdlib.c:273      RET
.org 0x222A
    RET ; ahn8_heap.c:15      RET
.org 0x222B
    LDI16 RP1,0x0008 ; ahn8_heap.c:19      LDI16 RP1,8
.org 0x222F
    SUB16 RP3,RP1 ; ahn8_heap.c:20      SUB16 RP3,RP1
.org 0x2231
    LDI16 RP1,0xA000 ; ahn8_heap.c:21      LDI16 RP1,0xA000
.org 0x2235
    CMP16 RP3,RP1 ; ahn8_heap.c:22      CMP16 RP3,RP1
.org 0x2237
    BHS +3 ; ahn8_heap.c:23      BHS +3
.org 0x2239
    JMP 0x2885 ; ahn8_heap.c:24      JMP __frame_fault
.org 0x223C
    LDS16 RP0,[SP+2] ; ahn8_heap.c:25      LDS16 RP0,[SP+2]
.org 0x223F
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:26      STXI16 [RP3+0],RP0
.org 0x2242
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:29      LDXI16 RP0,[RP3+0]
.org 0x2245
    OR R0,R1 ; ahn8_heap.c:30      OR R0,R1
.org 0x2247
    LDI16 RP0,0x0000 ; ahn8_heap.c:31      LDI16 RP0,0
.org 0x224B
    BNE +2 ; ahn8_heap.c:32      BNE +2
.org 0x224D
    INC16 RP0 ; ahn8_heap.c:33      INC16 RP0
.org 0x224F
    OR R0,R1 ; ahn8_heap.c:34      OR R0,R1
.org 0x2251
    BEQ +3 ; ahn8_heap.c:35      BEQ +3
.org 0x2253
    JMP 0x2276 ; ahn8_heap.c:36      JMP L_6
.org 0x2256
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:37      LDXI16 RP0,[RP3+0]
.org 0x2259
    LDI16 RP1,0x07FC ; ahn8_heap.c:38      LDI16 RP1,0x07FC
.org 0x225D
    CMP16 RP0,RP1 ; ahn8_heap.c:39      CMP16 RP0,RP1
.org 0x225F
    LDI16 RP0,0x0001 ; ahn8_heap.c:40      LDI16 RP0,1
.org 0x2263
    BHI +4 ; ahn8_heap.c:41      BHI +4
.org 0x2265
    LDI16 RP0,0x0000 ; ahn8_heap.c:42      LDI16 RP0,0
.org 0x2269
    OR R0,R1 ; ahn8_heap.c:43      OR R0,R1
.org 0x226B
    LDI16 RP0,0x0000 ; ahn8_heap.c:44      LDI16 RP0,0
.org 0x226F
    BEQ +2 ; ahn8_heap.c:45      BEQ +2
.org 0x2271
    INC16 RP0 ; ahn8_heap.c:46      INC16 RP0
.org 0x2273
    JMP 0x227A ; ahn8_heap.c:47      JMP L_7
.org 0x2276
    LDI16 RP0,0x0001 ; ahn8_heap.c:49      LDI16 RP0,1
.org 0x227A
    OR R0,R1 ; ahn8_heap.c:51      OR R0,R1
.org 0x227C
    BNE +3 ; ahn8_heap.c:52      BNE +3
.org 0x227E
    JMP 0x2288 ; ahn8_heap.c:53      JMP L_4
.org 0x2281
    LDI16 RP0,0x0000 ; ahn8_heap.c:54      LDI16 RP0,0x0000
.org 0x2285
    JMP 0x2394 ; ahn8_heap.c:55      JMP L_1
.org 0x2288
    CALL 0x2786 ; ahn8_heap.c:58      CALL fn_init_26
.org 0x228B
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:60      LDXI16 RP0,[RP3+0]
.org 0x228E
    INC16 RP0 ; ahn8_heap.c:61      INC16 RP0
.org 0x2290
    LDI16 RP1,0xFFFE ; ahn8_heap.c:62      LDI16 RP1,0xFFFE
.org 0x2294
    AND R0,R2 ; ahn8_heap.c:63      AND R0,R2
.org 0x2296
    AND R1,R3 ; ahn8_heap.c:64      AND R1,R3
.org 0x2298
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:65      STXI16 [RP3+0],RP0
.org 0x229B
    CALL 0x2700 ; ahn8_heap.c:67      CALL fn_base_23
.org 0x229E
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:68      STXI16 [RP3+2],RP0
.org 0x22A1
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:72      LDXI16 RP0,[RP3+2]
.org 0x22A4
    PUSH16 RP0 ; ahn8_heap.c:73      PUSH16 RP0
.org 0x22A6
    CALL 0x2723 ; ahn8_heap.c:74      CALL fn_end_24
.org 0x22A9
    MOV16 RP1,RP0 ; ahn8_heap.c:75      MOV16 RP1,RP0
.org 0x22AB
    POP16 RP0 ; ahn8_heap.c:76      POP16 RP0
.org 0x22AD
    CMP16 RP0,RP1 ; ahn8_heap.c:77      CMP16 RP0,RP1
.org 0x22AF
    BLO +3 ; ahn8_heap.c:78      BLO +3
.org 0x22B1
    JMP 0x2389 ; ahn8_heap.c:79      JMP L_12
.org 0x22B4
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:81      LDXI16 RP0,[RP3+2]
.org 0x22B7
    LDI16 RP1,0x0002 ; ahn8_heap.c:82      LDI16 RP1,2
.org 0x22BB
    ADD16 RP0,RP1 ; ahn8_heap.c:83      ADD16 RP0,RP1
.org 0x22BD
    LDX16 RP0,[RP0] ; ahn8_heap.c:84      LDX16 RP0,[RP0]
.org 0x22BF
    OR R0,R1 ; ahn8_heap.c:85      OR R0,R1
.org 0x22C1
    LDI16 RP0,0x0000 ; ahn8_heap.c:86      LDI16 RP0,0
.org 0x22C5
    BNE +2 ; ahn8_heap.c:87      BNE +2
.org 0x22C7
    INC16 RP0 ; ahn8_heap.c:88      INC16 RP0
.org 0x22C9
    OR R0,R1 ; ahn8_heap.c:89      OR R0,R1
.org 0x22CB
    BNE +3 ; ahn8_heap.c:90      BNE +3
.org 0x22CD
    JMP 0x22F1 ; ahn8_heap.c:91      JMP L_16
.org 0x22D0
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:92      LDXI16 RP0,[RP3+2]
.org 0x22D3
    LDX16 RP0,[RP0] ; ahn8_heap.c:93      LDX16 RP0,[RP0]
.org 0x22D5
    LDXI16 RP1,[RP3+0] ; ahn8_heap.c:94      LDXI16 RP1,[RP3+0]
.org 0x22D8
    CMP16 RP0,RP1 ; ahn8_heap.c:95      CMP16 RP0,RP1
.org 0x22DA
    LDI16 RP0,0x0001 ; ahn8_heap.c:96      LDI16 RP0,1
.org 0x22DE
    BHS +4 ; ahn8_heap.c:97      BHS +4
.org 0x22E0
    LDI16 RP0,0x0000 ; ahn8_heap.c:98      LDI16 RP0,0
.org 0x22E4
    OR R0,R1 ; ahn8_heap.c:99      OR R0,R1
.org 0x22E6
    LDI16 RP0,0x0000 ; ahn8_heap.c:100      LDI16 RP0,0
.org 0x22EA
    BEQ +2 ; ahn8_heap.c:101      BEQ +2
.org 0x22EC
    INC16 RP0 ; ahn8_heap.c:102      INC16 RP0
.org 0x22EE
    JMP 0x22F5 ; ahn8_heap.c:103      JMP L_17
.org 0x22F1
    LDI16 RP0,0x0000 ; ahn8_heap.c:105      LDI16 RP0,0
.org 0x22F5
    OR R0,R1 ; ahn8_heap.c:107      OR R0,R1
.org 0x22F7
    BNE +3 ; ahn8_heap.c:108      BNE +3
.org 0x22F9
    JMP 0x2379 ; ahn8_heap.c:109      JMP L_14
.org 0x22FC
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:111      LDXI16 RP0,[RP3+2]
.org 0x22FF
    LDX16 RP0,[RP0] ; ahn8_heap.c:112      LDX16 RP0,[RP0]
.org 0x2301
    LDXI16 RP1,[RP3+0] ; ahn8_heap.c:113      LDXI16 RP1,[RP3+0]
.org 0x2304
    SUB16 RP0,RP1 ; ahn8_heap.c:114      SUB16 RP0,RP1
.org 0x2306
    LDI16 RP1,0x0006 ; ahn8_heap.c:115      LDI16 RP1,0x0006
.org 0x230A
    CMP16 RP0,RP1 ; ahn8_heap.c:116      CMP16 RP0,RP1
.org 0x230C
    BHS +3 ; ahn8_heap.c:117      BHS +3
.org 0x230E
    JMP 0x235A ; ahn8_heap.c:118      JMP L_19
.org 0x2311
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:120      LDXI16 RP0,[RP3+2]
.org 0x2314
    LDI16 RP1,0x0004 ; ahn8_heap.c:121      LDI16 RP1,0x0004
.org 0x2318
    ADD16 RP0,RP1 ; ahn8_heap.c:122      ADD16 RP0,RP1
.org 0x231A
    LDXI16 RP1,[RP3+0] ; ahn8_heap.c:123      LDXI16 RP1,[RP3+0]
.org 0x231D
    ADD16 RP0,RP1 ; ahn8_heap.c:124      ADD16 RP0,RP1
.org 0x231F
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:125      STXI16 [RP3+4],RP0
.org 0x2322
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:128      LDXI16 RP0,[RP3+4]
.org 0x2325
    PUSH16 RP0 ; ahn8_heap.c:129      PUSH16 RP0
.org 0x2327
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:130      LDXI16 RP0,[RP3+2]
.org 0x232A
    LDX16 RP0,[RP0] ; ahn8_heap.c:131      LDX16 RP0,[RP0]
.org 0x232C
    LDXI16 RP1,[RP3+0] ; ahn8_heap.c:132      LDXI16 RP1,[RP3+0]
.org 0x232F
    SUB16 RP0,RP1 ; ahn8_heap.c:133      SUB16 RP0,RP1
.org 0x2331
    LDI16 RP1,0x0004 ; ahn8_heap.c:134      LDI16 RP1,0x0004
.org 0x2335
    SUB16 RP0,RP1 ; ahn8_heap.c:135      SUB16 RP0,RP1
.org 0x2337
    POP16 RP1 ; ahn8_heap.c:136      POP16 RP1
.org 0x2339
    STX16 [RP1],RP0 ; ahn8_heap.c:137      STX16 [RP1],RP0
.org 0x233B
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:138      LDXI16 RP0,[RP3+4]
.org 0x233E
    LDI16 RP1,0x0002 ; ahn8_heap.c:139      LDI16 RP1,2
.org 0x2342
    ADD16 RP0,RP1 ; ahn8_heap.c:140      ADD16 RP0,RP1
.org 0x2344
    PUSH16 RP0 ; ahn8_heap.c:141      PUSH16 RP0
.org 0x2346
    LDI16 RP0,0x0000 ; ahn8_heap.c:142      LDI16 RP0,0x0000
.org 0x234A
    POP16 RP1 ; ahn8_heap.c:143      POP16 RP1
.org 0x234C
    STX16 [RP1],RP0 ; ahn8_heap.c:144      STX16 [RP1],RP0
.org 0x234E
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:146      LDXI16 RP0,[RP3+2]
.org 0x2351
    PUSH16 RP0 ; ahn8_heap.c:147      PUSH16 RP0
.org 0x2353
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:148      LDXI16 RP0,[RP3+0]
.org 0x2356
    POP16 RP1 ; ahn8_heap.c:149      POP16 RP1
.org 0x2358
    STX16 [RP1],RP0 ; ahn8_heap.c:150      STX16 [RP1],RP0
.org 0x235A
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:154      LDXI16 RP0,[RP3+2]
.org 0x235D
    LDI16 RP1,0x0002 ; ahn8_heap.c:155      LDI16 RP1,2
.org 0x2361
    ADD16 RP0,RP1 ; ahn8_heap.c:156      ADD16 RP0,RP1
.org 0x2363
    PUSH16 RP0 ; ahn8_heap.c:157      PUSH16 RP0
.org 0x2365
    LDI16 RP0,0x0001 ; ahn8_heap.c:158      LDI16 RP0,0x0001
.org 0x2369
    POP16 RP1 ; ahn8_heap.c:159      POP16 RP1
.org 0x236B
    STX16 [RP1],RP0 ; ahn8_heap.c:160      STX16 [RP1],RP0
.org 0x236D
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:162      LDXI16 RP0,[RP3+2]
.org 0x2370
    LDI16 RP1,0x0004 ; ahn8_heap.c:163      LDI16 RP1,0x0004
.org 0x2374
    ADD16 RP0,RP1 ; ahn8_heap.c:164      ADD16 RP0,RP1
.org 0x2376
    JMP 0x2394 ; ahn8_heap.c:165      JMP L_1
.org 0x2379
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:169      LDXI16 RP0,[RP3+2]
.org 0x237C
    PUSH16 RP0 ; ahn8_heap.c:170      PUSH16 RP0
.org 0x237E
    CALL 0x274B ; ahn8_heap.c:171      CALL fn_next_25
.org 0x2381
    ADJSP +2 ; ahn8_heap.c:172      ADJSP +2
.org 0x2383
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:173      STXI16 [RP3+2],RP0
.org 0x2386
    JMP 0x22A1 ; ahn8_heap.c:177      JMP L_10
.org 0x2389
    LDI16 RP0,0x0000 ; ahn8_heap.c:181      LDI16 RP0,0x0000
.org 0x238D
    JMP 0x2394 ; ahn8_heap.c:182      JMP L_1
.org 0x2390
    LDI16 RP0,0x0000 ; ahn8_heap.c:184      LDI16 RP0,0
.org 0x2394
    LDI16 RP1,0x0008 ; ahn8_heap.c:186      LDI16 RP1,8
.org 0x2398
    ADD16 RP3,RP1 ; ahn8_heap.c:187      ADD16 RP3,RP1
.org 0x239A
    RET ; ahn8_heap.c:188      RET
.org 0x239B
    LDI16 RP1,0x000C ; ahn8_heap.c:192      LDI16 RP1,12
.org 0x239F
    SUB16 RP3,RP1 ; ahn8_heap.c:193      SUB16 RP3,RP1
.org 0x23A1
    LDI16 RP1,0xA000 ; ahn8_heap.c:194      LDI16 RP1,0xA000
.org 0x23A5
    CMP16 RP3,RP1 ; ahn8_heap.c:195      CMP16 RP3,RP1
.org 0x23A7
    BHS +3 ; ahn8_heap.c:196      BHS +3
.org 0x23A9
    JMP 0x2885 ; ahn8_heap.c:197      JMP __frame_fault
.org 0x23AC
    LDS16 RP0,[SP+4] ; ahn8_heap.c:198      LDS16 RP0,[SP+4]
.org 0x23AF
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:199      STXI16 [RP3+0],RP0
.org 0x23B2
    LDS16 RP0,[SP+2] ; ahn8_heap.c:200      LDS16 RP0,[SP+2]
.org 0x23B5
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:201      STXI16 [RP3+2],RP0
.org 0x23B8
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:204      LDXI16 RP0,[RP3+0]
.org 0x23BB
    OR R0,R1 ; ahn8_heap.c:205      OR R0,R1
.org 0x23BD
    LDI16 RP0,0x0000 ; ahn8_heap.c:206      LDI16 RP0,0
.org 0x23C1
    BNE +2 ; ahn8_heap.c:207      BNE +2
.org 0x23C3
    INC16 RP0 ; ahn8_heap.c:208      INC16 RP0
.org 0x23C5
    OR R0,R1 ; ahn8_heap.c:209      OR R0,R1
.org 0x23C7
    BEQ +3 ; ahn8_heap.c:210      BEQ +3
.org 0x23C9
    JMP 0x23E6 ; ahn8_heap.c:211      JMP L_30
.org 0x23CC
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:212      LDXI16 RP0,[RP3+2]
.org 0x23CF
    OR R0,R1 ; ahn8_heap.c:213      OR R0,R1
.org 0x23D1
    LDI16 RP0,0x0000 ; ahn8_heap.c:214      LDI16 RP0,0
.org 0x23D5
    BNE +2 ; ahn8_heap.c:215      BNE +2
.org 0x23D7
    INC16 RP0 ; ahn8_heap.c:216      INC16 RP0
.org 0x23D9
    OR R0,R1 ; ahn8_heap.c:217      OR R0,R1
.org 0x23DB
    LDI16 RP0,0x0000 ; ahn8_heap.c:218      LDI16 RP0,0
.org 0x23DF
    BEQ +2 ; ahn8_heap.c:219      BEQ +2
.org 0x23E1
    INC16 RP0 ; ahn8_heap.c:220      INC16 RP0
.org 0x23E3
    JMP 0x23EA ; ahn8_heap.c:221      JMP L_31
.org 0x23E6
    LDI16 RP0,0x0001 ; ahn8_heap.c:223      LDI16 RP0,1
.org 0x23EA
    OR R0,R1 ; ahn8_heap.c:225      OR R0,R1
.org 0x23EC
    BEQ +3 ; ahn8_heap.c:226      BEQ +3
.org 0x23EE
    JMP 0x241D ; ahn8_heap.c:227      JMP L_28
.org 0x23F1
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:228      LDXI16 RP0,[RP3+2]
.org 0x23F4
    PUSH16 RP0 ; ahn8_heap.c:229      PUSH16 RP0
.org 0x23F6
    LDI16 RP0,0x07FC ; ahn8_heap.c:230      LDI16 RP0,0x07FC
.org 0x23FA
    LDXI16 RP1,[RP3+0] ; ahn8_heap.c:231      LDXI16 RP1,[RP3+0]
.org 0x23FD
    CALL 0x28C2 ; ahn8_heap.c:232      CALL __udiv
.org 0x2400
    MOV16 RP1,RP0 ; ahn8_heap.c:233      MOV16 RP1,RP0
.org 0x2402
    POP16 RP0 ; ahn8_heap.c:234      POP16 RP0
.org 0x2404
    CMP16 RP0,RP1 ; ahn8_heap.c:235      CMP16 RP0,RP1
.org 0x2406
    LDI16 RP0,0x0001 ; ahn8_heap.c:236      LDI16 RP0,1
.org 0x240A
    BHI +4 ; ahn8_heap.c:237      BHI +4
.org 0x240C
    LDI16 RP0,0x0000 ; ahn8_heap.c:238      LDI16 RP0,0
.org 0x2410
    OR R0,R1 ; ahn8_heap.c:239      OR R0,R1
.org 0x2412
    LDI16 RP0,0x0000 ; ahn8_heap.c:240      LDI16 RP0,0
.org 0x2416
    BEQ +2 ; ahn8_heap.c:241      BEQ +2
.org 0x2418
    INC16 RP0 ; ahn8_heap.c:242      INC16 RP0
.org 0x241A
    JMP 0x2421 ; ahn8_heap.c:243      JMP L_29
.org 0x241D
    LDI16 RP0,0x0001 ; ahn8_heap.c:245      LDI16 RP0,1
.org 0x2421
    OR R0,R1 ; ahn8_heap.c:247      OR R0,R1
.org 0x2423
    BNE +3 ; ahn8_heap.c:248      BNE +3
.org 0x2425
    JMP 0x242F ; ahn8_heap.c:249      JMP L_26
.org 0x2428
    LDI16 RP0,0x0000 ; ahn8_heap.c:250      LDI16 RP0,0x0000
.org 0x242C
    JMP 0x2471 ; ahn8_heap.c:251      JMP L_23
.org 0x242F
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:254      LDXI16 RP0,[RP3+0]
.org 0x2432
    LDXI16 RP1,[RP3+2] ; ahn8_heap.c:255      LDXI16 RP1,[RP3+2]
.org 0x2435
    CALL 0x2888 ; ahn8_heap.c:256      CALL __mul
.org 0x2438
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:257      STXI16 [RP3+4],RP0
.org 0x243B
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:260      LDXI16 RP0,[RP3+4]
.org 0x243E
    PUSH16 RP0 ; ahn8_heap.c:261      PUSH16 RP0
.org 0x2440
    CALL 0x222B ; ahn8_heap.c:262      CALL c_6D616C6C6F63
.org 0x2443
    ADJSP +2 ; ahn8_heap.c:263      ADJSP +2
.org 0x2445
    STXI16 [RP3+6],RP0 ; ahn8_heap.c:264      STXI16 [RP3+6],RP0
.org 0x2448
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:267      LDXI16 RP0,[RP3+6]
.org 0x244B
    OR R0,R1 ; ahn8_heap.c:268      OR R0,R1
.org 0x244D
    BNE +3 ; ahn8_heap.c:269      BNE +3
.org 0x244F
    JMP 0x2467 ; ahn8_heap.c:270      JMP L_34
.org 0x2452
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:271      LDXI16 RP0,[RP3+6]
.org 0x2455
    PUSH16 RP0 ; ahn8_heap.c:272      PUSH16 RP0
.org 0x2457
    LDI16 RP0,0x0000 ; ahn8_heap.c:273      LDI16 RP0,0x0000
.org 0x245B
    PUSH16 RP0 ; ahn8_heap.c:274      PUSH16 RP0
.org 0x245D
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:275      LDXI16 RP0,[RP3+4]
.org 0x2460
    PUSH16 RP0 ; ahn8_heap.c:276      PUSH16 RP0
.org 0x2462
    CALL 0x139C ; ahn8_heap.c:277      CALL c_6D656D736574
.org 0x2465
    ADJSP +6 ; ahn8_heap.c:278      ADJSP +6
.org 0x2467
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:281      LDXI16 RP0,[RP3+6]
.org 0x246A
    JMP 0x2471 ; ahn8_heap.c:282      JMP L_23
.org 0x246D
    LDI16 RP0,0x0000 ; ahn8_heap.c:284      LDI16 RP0,0
.org 0x2471
    LDI16 RP1,0x000C ; ahn8_heap.c:286      LDI16 RP1,12
.org 0x2475
    ADD16 RP3,RP1 ; ahn8_heap.c:287      ADD16 RP3,RP1
.org 0x2477
    RET ; ahn8_heap.c:288      RET
.org 0x2478
    LDI16 RP1,0x000C ; ahn8_heap.c:292      LDI16 RP1,12
.org 0x247C
    SUB16 RP3,RP1 ; ahn8_heap.c:293      SUB16 RP3,RP1
.org 0x247E
    LDI16 RP1,0xA000 ; ahn8_heap.c:294      LDI16 RP1,0xA000
.org 0x2482
    CMP16 RP3,RP1 ; ahn8_heap.c:295      CMP16 RP3,RP1
.org 0x2484
    BHS +3 ; ahn8_heap.c:296      BHS +3
.org 0x2486
    JMP 0x2885 ; ahn8_heap.c:297      JMP __frame_fault
.org 0x2489
    LDS16 RP0,[SP+4] ; ahn8_heap.c:298      LDS16 RP0,[SP+4]
.org 0x248C
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:299      STXI16 [RP3+0],RP0
.org 0x248F
    LDS16 RP0,[SP+2] ; ahn8_heap.c:300      LDS16 RP0,[SP+2]
.org 0x2492
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:301      STXI16 [RP3+2],RP0
.org 0x2495
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:304      LDXI16 RP0,[RP3+0]
.org 0x2498
    OR R0,R1 ; ahn8_heap.c:305      OR R0,R1
.org 0x249A
    LDI16 RP0,0x0000 ; ahn8_heap.c:306      LDI16 RP0,0
.org 0x249E
    BNE +2 ; ahn8_heap.c:307      BNE +2
.org 0x24A0
    INC16 RP0 ; ahn8_heap.c:308      INC16 RP0
.org 0x24A2
    OR R0,R1 ; ahn8_heap.c:309      OR R0,R1
.org 0x24A4
    BNE +3 ; ahn8_heap.c:310      BNE +3
.org 0x24A6
    JMP 0x24B6 ; ahn8_heap.c:311      JMP L_39
.org 0x24A9
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:312      LDXI16 RP0,[RP3+2]
.org 0x24AC
    PUSH16 RP0 ; ahn8_heap.c:313      PUSH16 RP0
.org 0x24AE
    CALL 0x222B ; ahn8_heap.c:314      CALL c_6D616C6C6F63
.org 0x24B1
    ADJSP +2 ; ahn8_heap.c:315      ADJSP +2
.org 0x24B3
    JMP 0x2589 ; ahn8_heap.c:316      JMP L_36
.org 0x24B6
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:319      LDXI16 RP0,[RP3+2]
.org 0x24B9
    OR R0,R1 ; ahn8_heap.c:320      OR R0,R1
.org 0x24BB
    LDI16 RP0,0x0000 ; ahn8_heap.c:321      LDI16 RP0,0
.org 0x24BF
    BNE +2 ; ahn8_heap.c:322      BNE +2
.org 0x24C1
    INC16 RP0 ; ahn8_heap.c:323      INC16 RP0
.org 0x24C3
    OR R0,R1 ; ahn8_heap.c:324      OR R0,R1
.org 0x24C5
    BNE +3 ; ahn8_heap.c:325      BNE +3
.org 0x24C7
    JMP 0x24DB ; ahn8_heap.c:326      JMP L_41
.org 0x24CA
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:327      LDXI16 RP0,[RP3+0]
.org 0x24CD
    PUSH16 RP0 ; ahn8_heap.c:328      PUSH16 RP0
.org 0x24CF
    CALL 0x2590 ; ahn8_heap.c:329      CALL c_66726565
.org 0x24D2
    ADJSP +2 ; ahn8_heap.c:330      ADJSP +2
.org 0x24D4
    LDI16 RP0,0x0000 ; ahn8_heap.c:331      LDI16 RP0,0x0000
.org 0x24D8
    JMP 0x2589 ; ahn8_heap.c:332      JMP L_36
.org 0x24DB
    LD R0,[0x8816] ; ahn8_heap.c:336      LD R0,[g_ready_2048]
.org 0x24DF
    LDI R1,0x00 ; ahn8_heap.c:337      LDI R1,0
.org 0x24E2
    OR R0,R1 ; ahn8_heap.c:338      OR R0,R1
.org 0x24E4
    LDI16 RP0,0x0000 ; ahn8_heap.c:339      LDI16 RP0,0
.org 0x24E8
    BNE +2 ; ahn8_heap.c:340      BNE +2
.org 0x24EA
    INC16 RP0 ; ahn8_heap.c:341      INC16 RP0
.org 0x24EC
    OR R0,R1 ; ahn8_heap.c:342      OR R0,R1
.org 0x24EE
    BNE +3 ; ahn8_heap.c:343      BNE +3
.org 0x24F0
    JMP 0x24FA ; ahn8_heap.c:344      JMP L_44
.org 0x24F3
    LDI16 RP0,0x0000 ; ahn8_heap.c:345      LDI16 RP0,0x0000
.org 0x24F7
    JMP 0x2589 ; ahn8_heap.c:346      JMP L_36
.org 0x24FA
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:349      LDXI16 RP0,[RP3+0]
.org 0x24FD
    PUSH16 RP0 ; ahn8_heap.c:350      PUSH16 RP0
.org 0x24FF
    CALL 0x27EB ; ahn8_heap.c:351      CALL fn_find_27
.org 0x2502
    ADJSP +2 ; ahn8_heap.c:352      ADJSP +2
.org 0x2504
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:353      STXI16 [RP3+4],RP0
.org 0x2507
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:356      LDXI16 RP0,[RP3+4]
.org 0x250A
    OR R0,R1 ; ahn8_heap.c:357      OR R0,R1
.org 0x250C
    LDI16 RP0,0x0000 ; ahn8_heap.c:358      LDI16 RP0,0
.org 0x2510
    BNE +2 ; ahn8_heap.c:359      BNE +2
.org 0x2512
    INC16 RP0 ; ahn8_heap.c:360      INC16 RP0
.org 0x2514
    OR R0,R1 ; ahn8_heap.c:361      OR R0,R1
.org 0x2516
    BNE +3 ; ahn8_heap.c:362      BNE +3
.org 0x2518
    JMP 0x2522 ; ahn8_heap.c:363      JMP L_47
.org 0x251B
    LDI16 RP0,0x0000 ; ahn8_heap.c:364      LDI16 RP0,0x0000
.org 0x251F
    JMP 0x2589 ; ahn8_heap.c:365      JMP L_36
.org 0x2522
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:368      LDXI16 RP0,[RP3+4]
.org 0x2525
    LDX16 RP0,[RP0] ; ahn8_heap.c:369      LDX16 RP0,[RP0]
.org 0x2527
    LDXI16 RP1,[RP3+2] ; ahn8_heap.c:370      LDXI16 RP1,[RP3+2]
.org 0x252A
    CMP16 RP0,RP1 ; ahn8_heap.c:371      CMP16 RP0,RP1
.org 0x252C
    BHS +3 ; ahn8_heap.c:372      BHS +3
.org 0x252E
    JMP 0x2537 ; ahn8_heap.c:373      JMP L_49
.org 0x2531
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:374      LDXI16 RP0,[RP3+0]
.org 0x2534
    JMP 0x2589 ; ahn8_heap.c:375      JMP L_36
.org 0x2537
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:378      LDXI16 RP0,[RP3+2]
.org 0x253A
    PUSH16 RP0 ; ahn8_heap.c:379      PUSH16 RP0
.org 0x253C
    CALL 0x222B ; ahn8_heap.c:380      CALL c_6D616C6C6F63
.org 0x253F
    ADJSP +2 ; ahn8_heap.c:381      ADJSP +2
.org 0x2541
    STXI16 [RP3+6],RP0 ; ahn8_heap.c:382      STXI16 [RP3+6],RP0
.org 0x2544
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:385      LDXI16 RP0,[RP3+6]
.org 0x2547
    OR R0,R1 ; ahn8_heap.c:386      OR R0,R1
.org 0x2549
    LDI16 RP0,0x0000 ; ahn8_heap.c:387      LDI16 RP0,0
.org 0x254D
    BNE +2 ; ahn8_heap.c:388      BNE +2
.org 0x254F
    INC16 RP0 ; ahn8_heap.c:389      INC16 RP0
.org 0x2551
    OR R0,R1 ; ahn8_heap.c:390      OR R0,R1
.org 0x2553
    BNE +3 ; ahn8_heap.c:391      BNE +3
.org 0x2555
    JMP 0x255F ; ahn8_heap.c:392      JMP L_52
.org 0x2558
    LDI16 RP0,0x0000 ; ahn8_heap.c:393      LDI16 RP0,0x0000
.org 0x255C
    JMP 0x2589 ; ahn8_heap.c:394      JMP L_36
.org 0x255F
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:397      LDXI16 RP0,[RP3+6]
.org 0x2562
    PUSH16 RP0 ; ahn8_heap.c:398      PUSH16 RP0
.org 0x2564
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:399      LDXI16 RP0,[RP3+0]
.org 0x2567
    PUSH16 RP0 ; ahn8_heap.c:400      PUSH16 RP0
.org 0x2569
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:401      LDXI16 RP0,[RP3+4]
.org 0x256C
    LDX16 RP0,[RP0] ; ahn8_heap.c:402      LDX16 RP0,[RP0]
.org 0x256E
    PUSH16 RP0 ; ahn8_heap.c:403      PUSH16 RP0
.org 0x2570
    CALL 0x1244 ; ahn8_heap.c:404      CALL c_6D656D637079
.org 0x2573
    ADJSP +6 ; ahn8_heap.c:405      ADJSP +6
.org 0x2575
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:407      LDXI16 RP0,[RP3+0]
.org 0x2578
    PUSH16 RP0 ; ahn8_heap.c:408      PUSH16 RP0
.org 0x257A
    CALL 0x2590 ; ahn8_heap.c:409      CALL c_66726565
.org 0x257D
    ADJSP +2 ; ahn8_heap.c:410      ADJSP +2
.org 0x257F
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:412      LDXI16 RP0,[RP3+6]
.org 0x2582
    JMP 0x2589 ; ahn8_heap.c:413      JMP L_36
.org 0x2585
    LDI16 RP0,0x0000 ; ahn8_heap.c:415      LDI16 RP0,0
.org 0x2589
    LDI16 RP1,0x000C ; ahn8_heap.c:417      LDI16 RP1,12
.org 0x258D
    ADD16 RP3,RP1 ; ahn8_heap.c:418      ADD16 RP3,RP1
.org 0x258F
    RET ; ahn8_heap.c:419      RET
.org 0x2590
    LDI16 RP1,0x000C ; ahn8_heap.c:423      LDI16 RP1,12
.org 0x2594
    SUB16 RP3,RP1 ; ahn8_heap.c:424      SUB16 RP3,RP1
.org 0x2596
    LDI16 RP1,0xA000 ; ahn8_heap.c:425      LDI16 RP1,0xA000
.org 0x259A
    CMP16 RP3,RP1 ; ahn8_heap.c:426      CMP16 RP3,RP1
.org 0x259C
    BHS +3 ; ahn8_heap.c:427      BHS +3
.org 0x259E
    JMP 0x2885 ; ahn8_heap.c:428      JMP __frame_fault
.org 0x25A1
    LDS16 RP0,[SP+2] ; ahn8_heap.c:429      LDS16 RP0,[SP+2]
.org 0x25A4
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:430      STXI16 [RP3+0],RP0
.org 0x25A7
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:433      LDXI16 RP0,[RP3+0]
.org 0x25AA
    OR R0,R1 ; ahn8_heap.c:434      OR R0,R1
.org 0x25AC
    LDI16 RP0,0x0000 ; ahn8_heap.c:435      LDI16 RP0,0
.org 0x25B0
    BNE +2 ; ahn8_heap.c:436      BNE +2
.org 0x25B2
    INC16 RP0 ; ahn8_heap.c:437      INC16 RP0
.org 0x25B4
    OR R0,R1 ; ahn8_heap.c:438      OR R0,R1
.org 0x25B6
    BEQ +3 ; ahn8_heap.c:439      BEQ +3
.org 0x25B8
    JMP 0x25D9 ; ahn8_heap.c:440      JMP L_59
.org 0x25BB
    LD R0,[0x8816] ; ahn8_heap.c:441      LD R0,[g_ready_2048]
.org 0x25BF
    LDI R1,0x00 ; ahn8_heap.c:442      LDI R1,0
.org 0x25C2
    OR R0,R1 ; ahn8_heap.c:443      OR R0,R1
.org 0x25C4
    LDI16 RP0,0x0000 ; ahn8_heap.c:444      LDI16 RP0,0
.org 0x25C8
    BNE +2 ; ahn8_heap.c:445      BNE +2
.org 0x25CA
    INC16 RP0 ; ahn8_heap.c:446      INC16 RP0
.org 0x25CC
    OR R0,R1 ; ahn8_heap.c:447      OR R0,R1
.org 0x25CE
    LDI16 RP0,0x0000 ; ahn8_heap.c:448      LDI16 RP0,0
.org 0x25D2
    BEQ +2 ; ahn8_heap.c:449      BEQ +2
.org 0x25D4
    INC16 RP0 ; ahn8_heap.c:450      INC16 RP0
.org 0x25D6
    JMP 0x25DD ; ahn8_heap.c:451      JMP L_60
.org 0x25D9
    LDI16 RP0,0x0001 ; ahn8_heap.c:453      LDI16 RP0,1
.org 0x25DD
    OR R0,R1 ; ahn8_heap.c:455      OR R0,R1
.org 0x25DF
    BNE +3 ; ahn8_heap.c:456      BNE +3
.org 0x25E1
    JMP 0x25EB ; ahn8_heap.c:457      JMP L_57
.org 0x25E4
    LDI16 RP0,0x0000 ; ahn8_heap.c:458      LDI16 RP0,0
.org 0x25E8
    JMP 0x26F9 ; ahn8_heap.c:459      JMP L_54
.org 0x25EB
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:462      LDXI16 RP0,[RP3+0]
.org 0x25EE
    PUSH16 RP0 ; ahn8_heap.c:463      PUSH16 RP0
.org 0x25F0
    CALL 0x27EB ; ahn8_heap.c:464      CALL fn_find_27
.org 0x25F3
    ADJSP +2 ; ahn8_heap.c:465      ADJSP +2
.org 0x25F5
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:466      STXI16 [RP3+2],RP0
.org 0x25F8
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:469      LDXI16 RP0,[RP3+2]
.org 0x25FB
    OR R0,R1 ; ahn8_heap.c:470      OR R0,R1
.org 0x25FD
    LDI16 RP0,0x0000 ; ahn8_heap.c:471      LDI16 RP0,0
.org 0x2601
    BNE +2 ; ahn8_heap.c:472      BNE +2
.org 0x2603
    INC16 RP0 ; ahn8_heap.c:473      INC16 RP0
.org 0x2605
    OR R0,R1 ; ahn8_heap.c:474      OR R0,R1
.org 0x2607
    BNE +3 ; ahn8_heap.c:475      BNE +3
.org 0x2609
    JMP 0x2613 ; ahn8_heap.c:476      JMP L_62
.org 0x260C
    LDI16 RP0,0x0000 ; ahn8_heap.c:477      LDI16 RP0,0
.org 0x2610
    JMP 0x26F9 ; ahn8_heap.c:478      JMP L_54
.org 0x2613
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:481      LDXI16 RP0,[RP3+2]
.org 0x2616
    LDI16 RP1,0x0002 ; ahn8_heap.c:482      LDI16 RP1,2
.org 0x261A
    ADD16 RP0,RP1 ; ahn8_heap.c:483      ADD16 RP0,RP1
.org 0x261C
    PUSH16 RP0 ; ahn8_heap.c:484      PUSH16 RP0
.org 0x261E
    LDI16 RP0,0x0000 ; ahn8_heap.c:485      LDI16 RP0,0x0000
.org 0x2622
    POP16 RP1 ; ahn8_heap.c:486      POP16 RP1
.org 0x2624
    STX16 [RP1],RP0 ; ahn8_heap.c:487      STX16 [RP1],RP0
.org 0x2626
    CALL 0x2700 ; ahn8_heap.c:489      CALL fn_base_23
.org 0x2629
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:490      STXI16 [RP3+2],RP0
.org 0x262C
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:493      LDXI16 RP0,[RP3+2]
.org 0x262F
    PUSH16 RP0 ; ahn8_heap.c:494      PUSH16 RP0
.org 0x2631
    CALL 0x2723 ; ahn8_heap.c:495      CALL fn_end_24
.org 0x2634
    MOV16 RP1,RP0 ; ahn8_heap.c:496      MOV16 RP1,RP0
.org 0x2636
    POP16 RP0 ; ahn8_heap.c:497      POP16 RP0
.org 0x2638
    CMP16 RP0,RP1 ; ahn8_heap.c:498      CMP16 RP0,RP1
.org 0x263A
    BLO +3 ; ahn8_heap.c:499      BLO +3
.org 0x263C
    JMP 0x26F5 ; ahn8_heap.c:500      JMP L_67
.org 0x263F
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:502      LDXI16 RP0,[RP3+2]
.org 0x2642
    PUSH16 RP0 ; ahn8_heap.c:503      PUSH16 RP0
.org 0x2644
    CALL 0x274B ; ahn8_heap.c:504      CALL fn_next_25
.org 0x2647
    ADJSP +2 ; ahn8_heap.c:505      ADJSP +2
.org 0x2649
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:506      STXI16 [RP3+4],RP0
.org 0x264C
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:509      LDXI16 RP0,[RP3+2]
.org 0x264F
    LDI16 RP1,0x0002 ; ahn8_heap.c:510      LDI16 RP1,2
.org 0x2653
    ADD16 RP0,RP1 ; ahn8_heap.c:511      ADD16 RP0,RP1
.org 0x2655
    LDX16 RP0,[RP0] ; ahn8_heap.c:512      LDX16 RP0,[RP0]
.org 0x2657
    OR R0,R1 ; ahn8_heap.c:513      OR R0,R1
.org 0x2659
    LDI16 RP0,0x0000 ; ahn8_heap.c:514      LDI16 RP0,0
.org 0x265D
    BNE +2 ; ahn8_heap.c:515      BNE +2
.org 0x265F
    INC16 RP0 ; ahn8_heap.c:516      INC16 RP0
.org 0x2661
    OR R0,R1 ; ahn8_heap.c:517      OR R0,R1
.org 0x2663
    BNE +3 ; ahn8_heap.c:518      BNE +3
.org 0x2665
    JMP 0x268D ; ahn8_heap.c:519      JMP L_74
.org 0x2668
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:520      LDXI16 RP0,[RP3+4]
.org 0x266B
    PUSH16 RP0 ; ahn8_heap.c:521      PUSH16 RP0
.org 0x266D
    CALL 0x2723 ; ahn8_heap.c:522      CALL fn_end_24
.org 0x2670
    MOV16 RP1,RP0 ; ahn8_heap.c:523      MOV16 RP1,RP0
.org 0x2672
    POP16 RP0 ; ahn8_heap.c:524      POP16 RP0
.org 0x2674
    CMP16 RP0,RP1 ; ahn8_heap.c:525      CMP16 RP0,RP1
.org 0x2676
    LDI16 RP0,0x0001 ; ahn8_heap.c:526      LDI16 RP0,1
.org 0x267A
    BLO +4 ; ahn8_heap.c:527      BLO +4
.org 0x267C
    LDI16 RP0,0x0000 ; ahn8_heap.c:528      LDI16 RP0,0
.org 0x2680
    OR R0,R1 ; ahn8_heap.c:529      OR R0,R1
.org 0x2682
    LDI16 RP0,0x0000 ; ahn8_heap.c:530      LDI16 RP0,0
.org 0x2686
    BEQ +2 ; ahn8_heap.c:531      BEQ +2
.org 0x2688
    INC16 RP0 ; ahn8_heap.c:532      INC16 RP0
.org 0x268A
    JMP 0x2691 ; ahn8_heap.c:533      JMP L_75
.org 0x268D
    LDI16 RP0,0x0000 ; ahn8_heap.c:535      LDI16 RP0,0
.org 0x2691
    OR R0,R1 ; ahn8_heap.c:537      OR R0,R1
.org 0x2693
    BNE +3 ; ahn8_heap.c:538      BNE +3
.org 0x2695
    JMP 0x26BA ; ahn8_heap.c:539      JMP L_72
.org 0x2698
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:540      LDXI16 RP0,[RP3+4]
.org 0x269B
    LDI16 RP1,0x0002 ; ahn8_heap.c:541      LDI16 RP1,2
.org 0x269F
    ADD16 RP0,RP1 ; ahn8_heap.c:542      ADD16 RP0,RP1
.org 0x26A1
    LDX16 RP0,[RP0] ; ahn8_heap.c:543      LDX16 RP0,[RP0]
.org 0x26A3
    OR R0,R1 ; ahn8_heap.c:544      OR R0,R1
.org 0x26A5
    LDI16 RP0,0x0000 ; ahn8_heap.c:545      LDI16 RP0,0
.org 0x26A9
    BNE +2 ; ahn8_heap.c:546      BNE +2
.org 0x26AB
    INC16 RP0 ; ahn8_heap.c:547      INC16 RP0
.org 0x26AD
    OR R0,R1 ; ahn8_heap.c:548      OR R0,R1
.org 0x26AF
    LDI16 RP0,0x0000 ; ahn8_heap.c:549      LDI16 RP0,0
.org 0x26B3
    BEQ +2 ; ahn8_heap.c:550      BEQ +2
.org 0x26B5
    INC16 RP0 ; ahn8_heap.c:551      INC16 RP0
.org 0x26B7
    JMP 0x26BE ; ahn8_heap.c:552      JMP L_73
.org 0x26BA
    LDI16 RP0,0x0000 ; ahn8_heap.c:554      LDI16 RP0,0
.org 0x26BE
    OR R0,R1 ; ahn8_heap.c:556      OR R0,R1
.org 0x26C0
    BNE +3 ; ahn8_heap.c:557      BNE +3
.org 0x26C2
    JMP 0x26EC ; ahn8_heap.c:558      JMP L_70
.org 0x26C5
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:560      LDXI16 RP0,[RP3+2]
.org 0x26C8
    PUSH16 RP0 ; ahn8_heap.c:561      PUSH16 RP0
.org 0x26CA
    LDX16 RP0,[RP0] ; ahn8_heap.c:562      LDX16 RP0,[RP0]
.org 0x26CC
    PUSH16 RP0 ; ahn8_heap.c:563      PUSH16 RP0
.org 0x26CE
    LDI16 RP0,0x0004 ; ahn8_heap.c:564      LDI16 RP0,0x0004
.org 0x26D2
    PUSH16 RP0 ; ahn8_heap.c:565      PUSH16 RP0
.org 0x26D4
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:566      LDXI16 RP0,[RP3+4]
.org 0x26D7
    LDX16 RP0,[RP0] ; ahn8_heap.c:567      LDX16 RP0,[RP0]
.org 0x26D9
    MOV16 RP1,RP0 ; ahn8_heap.c:568      MOV16 RP1,RP0
.org 0x26DB
    POP16 RP0 ; ahn8_heap.c:569      POP16 RP0
.org 0x26DD
    ADD16 RP0,RP1 ; ahn8_heap.c:570      ADD16 RP0,RP1
.org 0x26DF
    MOV16 RP1,RP0 ; ahn8_heap.c:571      MOV16 RP1,RP0
.org 0x26E1
    POP16 RP0 ; ahn8_heap.c:572      POP16 RP0
.org 0x26E3
    ADD16 RP0,RP1 ; ahn8_heap.c:573      ADD16 RP0,RP1
.org 0x26E5
    POP16 RP1 ; ahn8_heap.c:574      POP16 RP1
.org 0x26E7
    STX16 [RP1],RP0 ; ahn8_heap.c:575      STX16 [RP1],RP0
.org 0x26E9
    JMP 0x26F2 ; ahn8_heap.c:576      JMP L_71
.org 0x26EC
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:579      LDXI16 RP0,[RP3+4]
.org 0x26EF
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:580      STXI16 [RP3+2],RP0
.org 0x26F2
    JMP 0x262C ; ahn8_heap.c:585      JMP L_65
.org 0x26F5
    LDI16 RP0,0x0000 ; ahn8_heap.c:589      LDI16 RP0,0
.org 0x26F9
    LDI16 RP1,0x000C ; ahn8_heap.c:591      LDI16 RP1,12
.org 0x26FD
    ADD16 RP3,RP1 ; ahn8_heap.c:592      ADD16 RP3,RP1
.org 0x26FF
    RET ; ahn8_heap.c:593      RET
.org 0x2700
    LDI16 RP1,0x0008 ; ahn8_heap.c:597      LDI16 RP1,8
.org 0x2704
    SUB16 RP3,RP1 ; ahn8_heap.c:598      SUB16 RP3,RP1
.org 0x2706
    LDI16 RP1,0xA000 ; ahn8_heap.c:599      LDI16 RP1,0xA000
.org 0x270A
    CMP16 RP3,RP1 ; ahn8_heap.c:600      CMP16 RP3,RP1
.org 0x270C
    BHS +3 ; ahn8_heap.c:601      BHS +3
.org 0x270E
    JMP 0x2885 ; ahn8_heap.c:602      JMP __frame_fault
.org 0x2711
    LDI16 RP0,0x8016 ; ahn8_heap.c:604      LDI16 RP0,g_arena_0
.org 0x2715
    JMP 0x271C ; ahn8_heap.c:605      JMP L_76
.org 0x2718
    LDI16 RP0,0x0000 ; ahn8_heap.c:607      LDI16 RP0,0
.org 0x271C
    LDI16 RP1,0x0008 ; ahn8_heap.c:609      LDI16 RP1,8
.org 0x2720
    ADD16 RP3,RP1 ; ahn8_heap.c:610      ADD16 RP3,RP1
.org 0x2722
    RET ; ahn8_heap.c:611      RET
.org 0x2723
    LDI16 RP1,0x0008 ; ahn8_heap.c:615      LDI16 RP1,8
.org 0x2727
    SUB16 RP3,RP1 ; ahn8_heap.c:616      SUB16 RP3,RP1
.org 0x2729
    LDI16 RP1,0xA000 ; ahn8_heap.c:617      LDI16 RP1,0xA000
.org 0x272D
    CMP16 RP3,RP1 ; ahn8_heap.c:618      CMP16 RP3,RP1
.org 0x272F
    BHS +3 ; ahn8_heap.c:619      BHS +3
.org 0x2731
    JMP 0x2885 ; ahn8_heap.c:620      JMP __frame_fault
.org 0x2734
    CALL 0x2700 ; ahn8_heap.c:622      CALL fn_base_23
.org 0x2737
    LDI16 RP1,0x0800 ; ahn8_heap.c:623      LDI16 RP1,0x0800
.org 0x273B
    ADD16 RP0,RP1 ; ahn8_heap.c:624      ADD16 RP0,RP1
.org 0x273D
    JMP 0x2744 ; ahn8_heap.c:625      JMP L_79
.org 0x2740
    LDI16 RP0,0x0000 ; ahn8_heap.c:627      LDI16 RP0,0
.org 0x2744
    LDI16 RP1,0x0008 ; ahn8_heap.c:629      LDI16 RP1,8
.org 0x2748
    ADD16 RP3,RP1 ; ahn8_heap.c:630      ADD16 RP3,RP1
.org 0x274A
    RET ; ahn8_heap.c:631      RET
.org 0x274B
    LDI16 RP1,0x0008 ; ahn8_heap.c:635      LDI16 RP1,8
.org 0x274F
    SUB16 RP3,RP1 ; ahn8_heap.c:636      SUB16 RP3,RP1
.org 0x2751
    LDI16 RP1,0xA000 ; ahn8_heap.c:637      LDI16 RP1,0xA000
.org 0x2755
    CMP16 RP3,RP1 ; ahn8_heap.c:638      CMP16 RP3,RP1
.org 0x2757
    BHS +3 ; ahn8_heap.c:639      BHS +3
.org 0x2759
    JMP 0x2885 ; ahn8_heap.c:640      JMP __frame_fault
.org 0x275C
    LDS16 RP0,[SP+2] ; ahn8_heap.c:641      LDS16 RP0,[SP+2]
.org 0x275F
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:642      STXI16 [RP3+0],RP0
.org 0x2762
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:644      LDXI16 RP0,[RP3+0]
.org 0x2765
    LDI16 RP1,0x0004 ; ahn8_heap.c:645      LDI16 RP1,0x0004
.org 0x2769
    ADD16 RP0,RP1 ; ahn8_heap.c:646      ADD16 RP0,RP1
.org 0x276B
    PUSH16 RP0 ; ahn8_heap.c:647      PUSH16 RP0
.org 0x276D
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:648      LDXI16 RP0,[RP3+0]
.org 0x2770
    LDX16 RP0,[RP0] ; ahn8_heap.c:649      LDX16 RP0,[RP0]
.org 0x2772
    MOV16 RP1,RP0 ; ahn8_heap.c:650      MOV16 RP1,RP0
.org 0x2774
    POP16 RP0 ; ahn8_heap.c:651      POP16 RP0
.org 0x2776
    ADD16 RP0,RP1 ; ahn8_heap.c:652      ADD16 RP0,RP1
.org 0x2778
    JMP 0x277F ; ahn8_heap.c:653      JMP L_82
.org 0x277B
    LDI16 RP0,0x0000 ; ahn8_heap.c:655      LDI16 RP0,0
.org 0x277F
    LDI16 RP1,0x0008 ; ahn8_heap.c:657      LDI16 RP1,8
.org 0x2783
    ADD16 RP3,RP1 ; ahn8_heap.c:658      ADD16 RP3,RP1
.org 0x2785
    RET ; ahn8_heap.c:659      RET
.org 0x2786
    LDI16 RP1,0x0008 ; ahn8_heap.c:663      LDI16 RP1,8
.org 0x278A
    SUB16 RP3,RP1 ; ahn8_heap.c:664      SUB16 RP3,RP1
.org 0x278C
    LDI16 RP1,0xA000 ; ahn8_heap.c:665      LDI16 RP1,0xA000
.org 0x2790
    CMP16 RP3,RP1 ; ahn8_heap.c:666      CMP16 RP3,RP1
.org 0x2792
    BHS +3 ; ahn8_heap.c:667      BHS +3
.org 0x2794
    JMP 0x2885 ; ahn8_heap.c:668      JMP __frame_fault
.org 0x2797
    LD R0,[0x8816] ; ahn8_heap.c:671      LD R0,[g_ready_2048]
.org 0x279B
    LDI R1,0x00 ; ahn8_heap.c:672      LDI R1,0
.org 0x279E
    OR R0,R1 ; ahn8_heap.c:673      OR R0,R1
.org 0x27A0
    LDI16 RP0,0x0000 ; ahn8_heap.c:674      LDI16 RP0,0
.org 0x27A4
    BNE +2 ; ahn8_heap.c:675      BNE +2
.org 0x27A6
    INC16 RP0 ; ahn8_heap.c:676      INC16 RP0
.org 0x27A8
    OR R0,R1 ; ahn8_heap.c:677      OR R0,R1
.org 0x27AA
    BNE +3 ; ahn8_heap.c:678      BNE +3
.org 0x27AC
    JMP 0x27E0 ; ahn8_heap.c:679      JMP L_88
.org 0x27AF
    CALL 0x2700 ; ahn8_heap.c:681      CALL fn_base_23
.org 0x27B2
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:682      STXI16 [RP3+0],RP0
.org 0x27B5
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:685      LDXI16 RP0,[RP3+0]
.org 0x27B8
    PUSH16 RP0 ; ahn8_heap.c:686      PUSH16 RP0
.org 0x27BA
    LDI16 RP0,0x07FC ; ahn8_heap.c:687      LDI16 RP0,0x07FC
.org 0x27BE
    POP16 RP1 ; ahn8_heap.c:688      POP16 RP1
.org 0x27C0
    STX16 [RP1],RP0 ; ahn8_heap.c:689      STX16 [RP1],RP0
.org 0x27C2
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:690      LDXI16 RP0,[RP3+0]
.org 0x27C5
    LDI16 RP1,0x0002 ; ahn8_heap.c:691      LDI16 RP1,2
.org 0x27C9
    ADD16 RP0,RP1 ; ahn8_heap.c:692      ADD16 RP0,RP1
.org 0x27CB
    PUSH16 RP0 ; ahn8_heap.c:693      PUSH16 RP0
.org 0x27CD
    LDI16 RP0,0x0000 ; ahn8_heap.c:694      LDI16 RP0,0x0000
.org 0x27D1
    POP16 RP1 ; ahn8_heap.c:695      POP16 RP1
.org 0x27D3
    STX16 [RP1],RP0 ; ahn8_heap.c:696      STX16 [RP1],RP0
.org 0x27D5
    LDI16 RP0,0x0001 ; ahn8_heap.c:697      LDI16 RP0,0x0001
.org 0x27D9
    LDI R1,0x00 ; ahn8_heap.c:698      LDI R1,0
.org 0x27DC
    ST [0x8816],R0 ; ahn8_heap.c:699      ST [g_ready_2048+0],R0
.org 0x27E0
    LDI16 RP0,0x0000 ; ahn8_heap.c:703      LDI16 RP0,0
.org 0x27E4
    LDI16 RP1,0x0008 ; ahn8_heap.c:705      LDI16 RP1,8
.org 0x27E8
    ADD16 RP3,RP1 ; ahn8_heap.c:706      ADD16 RP3,RP1
.org 0x27EA
    RET ; ahn8_heap.c:707      RET
.org 0x27EB
    LDI16 RP1,0x0008 ; ahn8_heap.c:711      LDI16 RP1,8
.org 0x27EF
    SUB16 RP3,RP1 ; ahn8_heap.c:712      SUB16 RP3,RP1
.org 0x27F1
    LDI16 RP1,0xA000 ; ahn8_heap.c:713      LDI16 RP1,0xA000
.org 0x27F5
    CMP16 RP3,RP1 ; ahn8_heap.c:714      CMP16 RP3,RP1
.org 0x27F7
    BHS +3 ; ahn8_heap.c:715      BHS +3
.org 0x27F9
    JMP 0x2885 ; ahn8_heap.c:716      JMP __frame_fault
.org 0x27FC
    LDS16 RP0,[SP+2] ; ahn8_heap.c:717      LDS16 RP0,[SP+2]
.org 0x27FF
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:718      STXI16 [RP3+0],RP0
.org 0x2802
    CALL 0x2700 ; ahn8_heap.c:721      CALL fn_base_23
.org 0x2805
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:722      STXI16 [RP3+2],RP0
.org 0x2808
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:726      LDXI16 RP0,[RP3+2]
.org 0x280B
    PUSH16 RP0 ; ahn8_heap.c:727      PUSH16 RP0
.org 0x280D
    CALL 0x2723 ; ahn8_heap.c:728      CALL fn_end_24
.org 0x2810
    MOV16 RP1,RP0 ; ahn8_heap.c:729      MOV16 RP1,RP0
.org 0x2812
    POP16 RP0 ; ahn8_heap.c:730      POP16 RP0
.org 0x2814
    CMP16 RP0,RP1 ; ahn8_heap.c:731      CMP16 RP0,RP1
.org 0x2816
    BLO +3 ; ahn8_heap.c:732      BLO +3
.org 0x2818
    JMP 0x2873 ; ahn8_heap.c:733      JMP L_99
.org 0x281B
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:735      LDXI16 RP0,[RP3+2]
.org 0x281E
    LDI16 RP1,0x0002 ; ahn8_heap.c:736      LDI16 RP1,2
.org 0x2822
    ADD16 RP0,RP1 ; ahn8_heap.c:737      ADD16 RP0,RP1
.org 0x2824
    LDX16 RP0,[RP0] ; ahn8_heap.c:738      LDX16 RP0,[RP0]
.org 0x2826
    OR R0,R1 ; ahn8_heap.c:739      OR R0,R1
.org 0x2828
    BNE +3 ; ahn8_heap.c:740      BNE +3
.org 0x282A
    JMP 0x2852 ; ahn8_heap.c:741      JMP L_103
.org 0x282D
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:742      LDXI16 RP0,[RP3+2]
.org 0x2830
    LDI16 RP1,0x0004 ; ahn8_heap.c:743      LDI16 RP1,0x0004
.org 0x2834
    ADD16 RP0,RP1 ; ahn8_heap.c:744      ADD16 RP0,RP1
.org 0x2836
    LDXI16 RP1,[RP3+0] ; ahn8_heap.c:745      LDXI16 RP1,[RP3+0]
.org 0x2839
    CMP16 RP0,RP1 ; ahn8_heap.c:746      CMP16 RP0,RP1
.org 0x283B
    LDI16 RP0,0x0001 ; ahn8_heap.c:747      LDI16 RP0,1
.org 0x283F
    BEQ +4 ; ahn8_heap.c:748      BEQ +4
.org 0x2841
    LDI16 RP0,0x0000 ; ahn8_heap.c:749      LDI16 RP0,0
.org 0x2845
    OR R0,R1 ; ahn8_heap.c:750      OR R0,R1
.org 0x2847
    LDI16 RP0,0x0000 ; ahn8_heap.c:751      LDI16 RP0,0
.org 0x284B
    BEQ +2 ; ahn8_heap.c:752      BEQ +2
.org 0x284D
    INC16 RP0 ; ahn8_heap.c:753      INC16 RP0
.org 0x284F
    JMP 0x2856 ; ahn8_heap.c:754      JMP L_104
.org 0x2852
    LDI16 RP0,0x0000 ; ahn8_heap.c:756      LDI16 RP0,0
.org 0x2856
    OR R0,R1 ; ahn8_heap.c:758      OR R0,R1
.org 0x2858
    BNE +3 ; ahn8_heap.c:759      BNE +3
.org 0x285A
    JMP 0x2863 ; ahn8_heap.c:760      JMP L_101
.org 0x285D
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:761      LDXI16 RP0,[RP3+2]
.org 0x2860
    JMP 0x287E ; ahn8_heap.c:762      JMP L_92
.org 0x2863
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:765      LDXI16 RP0,[RP3+2]
.org 0x2866
    PUSH16 RP0 ; ahn8_heap.c:766      PUSH16 RP0
.org 0x2868
    CALL 0x274B ; ahn8_heap.c:767      CALL fn_next_25
.org 0x286B
    ADJSP +2 ; ahn8_heap.c:768      ADJSP +2
.org 0x286D
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:769      STXI16 [RP3+2],RP0
.org 0x2870
    JMP 0x2808 ; ahn8_heap.c:773      JMP L_97
.org 0x2873
    LDI16 RP0,0x0000 ; ahn8_heap.c:777      LDI16 RP0,0x0000
.org 0x2877
    JMP 0x287E ; ahn8_heap.c:778      JMP L_92
.org 0x287A
    LDI16 RP0,0x0000 ; ahn8_heap.c:780      LDI16 RP0,0
.org 0x287E
    LDI16 RP1,0x0008 ; ahn8_heap.c:782      LDI16 RP1,8
.org 0x2882
    ADD16 RP3,RP1 ; ahn8_heap.c:783      ADD16 RP3,RP1
.org 0x2884
    RET ; ahn8_heap.c:784      RET
.org 0x2885
    HALT ; ahn8_heap.c:786      HALT
.org 0x2886
    JR -3 ; ahn8_heap.c:787      JR __frame_fault
.org 0x2888
    LDI16 RP2,0x0000 ; ahn8_heap.c:790      LDI16 RP2,0
.org 0x288C
    SHR R3 ; ahn8_heap.c:792      SHR R3
.org 0x288E
    RCR R2 ; ahn8_heap.c:793      RCR R2
.org 0x2890
    BCC +2 ; ahn8_heap.c:794      BCC __mul_next
.org 0x2892
    ADD16 RP2,RP0 ; ahn8_heap.c:795      ADD16 RP2,RP0
.org 0x2894
    ADD16 RP0,RP0 ; ahn8_heap.c:797      ADD16 RP0,RP0
.org 0x2896
    TEST R3,R3 ; ahn8_heap.c:798      TEST R3,R3
.org 0x2898
    BNE -14 ; ahn8_heap.c:799      BNE __mul_loop
.org 0x289A
    TEST R2,R2 ; ahn8_heap.c:800      TEST R2,R2
.org 0x289C
    BNE -18 ; ahn8_heap.c:801      BNE __mul_loop
.org 0x289E
    MOV16 RP0,RP2 ; ahn8_heap.c:802      MOV16 RP0,RP2
.org 0x28A0
    RET ; ahn8_heap.c:803      RET
.org 0x28A1
    PUSH16 RP3 ; ahn8_heap.c:808      PUSH16 RP3
.org 0x28A3
    LDI R7,0x00 ; ahn8_heap.c:809      LDI R7,0
.org 0x28A6
    TEST R1,R1 ; ahn8_heap.c:810      TEST R1,R1
.org 0x28A8
    BPL +9 ; ahn8_heap.c:811      BPL __div_rhs
.org 0x28AA
    NOT R0 ; ahn8_heap.c:812      NOT R0
.org 0x28AC
    NOT R1 ; ahn8_heap.c:813      NOT R1
.org 0x28AE
    INC16 RP0 ; ahn8_heap.c:814      INC16 RP0
.org 0x28B0
    LDI R7,0x03 ; ahn8_heap.c:815      LDI R7,3
.org 0x28B3
    TEST R3,R3 ; ahn8_heap.c:817      TEST R3,R3
.org 0x28B5
    BPL +16 ; ahn8_heap.c:818      BPL __div_run
.org 0x28B7
    NOT R2 ; ahn8_heap.c:819      NOT R2
.org 0x28B9
    NOT R3 ; ahn8_heap.c:820      NOT R3
.org 0x28BB
    INC16 RP1 ; ahn8_heap.c:821      INC16 RP1
.org 0x28BD
    XORI R7,0x01 ; ahn8_heap.c:822      XORI R7,1
.org 0x28C0
    JR +5 ; ahn8_heap.c:823      JR __div_run
.org 0x28C2
    PUSH16 RP3 ; ahn8_heap.c:825      PUSH16 RP3
.org 0x28C4
    LDI R7,0x00 ; ahn8_heap.c:826      LDI R7,0
.org 0x28C7
    MOV R6,R2 ; ahn8_heap.c:828      MOV R6,R2
.org 0x28C9
    OR R6,R3 ; ahn8_heap.c:829      OR R6,R3
.org 0x28CB
    BEQ +46 ; ahn8_heap.c:830      BEQ __div_zero
.org 0x28CD
    LDI R6,0x10 ; ahn8_heap.c:831      LDI R6,16
.org 0x28D0
    LDI16 RP2,0x0000 ; ahn8_heap.c:832      LDI16 RP2,0
.org 0x28D4
    ADD16 RP0,RP0 ; ahn8_heap.c:834      ADD16 RP0,RP0
.org 0x28D6
    ADC16 RP2,RP2 ; ahn8_heap.c:835      ADC16 RP2,RP2
.org 0x28D8
    CMP16 RP2,RP1 ; ahn8_heap.c:836      CMP16 RP2,RP1
.org 0x28DA
    BLO +4 ; ahn8_heap.c:837      BLO __div_next
.org 0x28DC
    SUB16 RP2,RP1 ; ahn8_heap.c:838      SUB16 RP2,RP1
.org 0x28DE
    INC16 RP0 ; ahn8_heap.c:839      INC16 RP0
.org 0x28E0
    DEC R6 ; ahn8_heap.c:841      DEC R6
.org 0x28E2
    BNE -16 ; ahn8_heap.c:842      BNE __div_loop
.org 0x28E4
    SHR R7 ; ahn8_heap.c:843      SHR R7
.org 0x28E6
    BCC +6 ; ahn8_heap.c:844      BCC __div_sign_r
.org 0x28E8
    NOT R0 ; ahn8_heap.c:845      NOT R0
.org 0x28EA
    NOT R1 ; ahn8_heap.c:846      NOT R1
.org 0x28EC
    INC16 RP0 ; ahn8_heap.c:847      INC16 RP0
.org 0x28EE
    SHR R7 ; ahn8_heap.c:849      SHR R7
.org 0x28F0
    BCC +6 ; ahn8_heap.c:850      BCC __div_done
.org 0x28F2
    NOT R4 ; ahn8_heap.c:851      NOT R4
.org 0x28F4
    NOT R5 ; ahn8_heap.c:852      NOT R5
.org 0x28F6
    INC16 RP2 ; ahn8_heap.c:853      INC16 RP2
.org 0x28F8
    POP16 RP3 ; ahn8_heap.c:855      POP16 RP3
.org 0x28FA
    RET ; ahn8_heap.c:856      RET
.org 0x28FB
    HALT ; ahn8_heap.c:858      HALT
.org 0x28FC
    JR -3 ; ahn8_heap.c:859      JR __div_zero
