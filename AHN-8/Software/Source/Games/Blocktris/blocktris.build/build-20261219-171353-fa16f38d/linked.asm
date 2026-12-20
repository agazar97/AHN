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
    LDI16 RP2,0x051C ; LDI16 RP2,1308
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1066 ; CALL 4198
.org 0x1060
    CALL 0x2EE6 ; CALL 12006
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; blocktris.c:133      LDI16 RP0,c_736861706573
.org 0x106A
    LDI16 RP1,0x3689 ; blocktris.c:134      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0038 ; blocktris.c:135      LDI16 RP2,56
.org 0x1072
    PUSH16 RP3 ; blocktris.c:136      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; blocktris.c:138      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; blocktris.c:139      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; blocktris.c:140      INC16 RP0
.org 0x107A
    INC16 RP1 ; blocktris.c:141      INC16 RP1
.org 0x107C
    DEC16 RP2 ; blocktris.c:142      DEC16 RP2
.org 0x107E
    BNE -12 ; blocktris.c:143      BNE L_1
.org 0x1080
    POP16 RP3 ; blocktris.c:144      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8048 ; blocktris.c:146      LDI16 RP0,c_666F6E745F726F7773
.org 0x1086
    LDI16 RP1,0x36C1 ; blocktris.c:147      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x00FC ; blocktris.c:148      LDI16 RP2,252
.org 0x108E
    PUSH16 RP3 ; blocktris.c:149      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; blocktris.c:151      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; blocktris.c:152      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; blocktris.c:153      INC16 RP0
.org 0x1096
    INC16 RP1 ; blocktris.c:154      INC16 RP1
.org 0x1098
    DEC16 RP2 ; blocktris.c:155      DEC16 RP2
.org 0x109A
    BNE -12 ; blocktris.c:156      BNE L_2
.org 0x109C
    POP16 RP3 ; blocktris.c:157      POP16 RP3
.org 0x109E
    LDI16 RP0,0x8144 ; blocktris.c:159      LDI16 RP0,c_7468656D655F7069746368
.org 0x10A2
    LDI16 RP1,0x37BD ; blocktris.c:160      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x0096 ; blocktris.c:161      LDI16 RP2,150
.org 0x10AA
    PUSH16 RP3 ; blocktris.c:162      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; blocktris.c:164      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; blocktris.c:165      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; blocktris.c:166      INC16 RP0
.org 0x10B2
    INC16 RP1 ; blocktris.c:167      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; blocktris.c:168      DEC16 RP2
.org 0x10B6
    BNE -12 ; blocktris.c:169      BNE L_3
.org 0x10B8
    POP16 RP3 ; blocktris.c:170      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x81DA ; blocktris.c:172      LDI16 RP0,c_6C656164
.org 0x10BE
    LDI16 RP1,0x3853 ; blocktris.c:173      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0080 ; blocktris.c:174      LDI16 RP2,128
.org 0x10C6
    PUSH16 RP3 ; blocktris.c:175      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; blocktris.c:177      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; blocktris.c:178      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; blocktris.c:179      INC16 RP0
.org 0x10CE
    INC16 RP1 ; blocktris.c:180      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; blocktris.c:181      DEC16 RP2
.org 0x10D2
    BNE -12 ; blocktris.c:182      BNE L_4
.org 0x10D4
    POP16 RP3 ; blocktris.c:183      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x825A ; blocktris.c:185      LDI16 RP0,c_62617373
.org 0x10DA
    LDI16 RP1,0x38D3 ; blocktris.c:186      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0080 ; blocktris.c:187      LDI16 RP2,128
.org 0x10E2
    PUSH16 RP3 ; blocktris.c:188      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; blocktris.c:190      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; blocktris.c:191      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; blocktris.c:192      INC16 RP0
.org 0x10EA
    INC16 RP1 ; blocktris.c:193      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; blocktris.c:194      DEC16 RP2
.org 0x10EE
    BNE -12 ; blocktris.c:195      BNE L_5
.org 0x10F0
    POP16 RP3 ; blocktris.c:196      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x82DA ; blocktris.c:198      LDI16 RP0,c_617270
.org 0x10F6
    LDI16 RP1,0x3953 ; blocktris.c:199      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0080 ; blocktris.c:200      LDI16 RP2,128
.org 0x10FE
    PUSH16 RP3 ; blocktris.c:201      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; blocktris.c:203      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; blocktris.c:204      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; blocktris.c:205      INC16 RP0
.org 0x1106
    INC16 RP1 ; blocktris.c:206      INC16 RP1
.org 0x1108
    DEC16 RP2 ; blocktris.c:207      DEC16 RP2
.org 0x110A
    BNE -12 ; blocktris.c:208      BNE L_6
.org 0x110C
    POP16 RP3 ; blocktris.c:209      POP16 RP3
.org 0x110E
    LDI16 RP0,0x005B ; blocktris.c:211      LDI16 RP0,0x005B
.org 0x1112
    LDI R1,0x00 ; blocktris.c:212      LDI R1,0
.org 0x1115
    ST [0x84FE],R0 ; blocktris.c:213      ST [c_73656564+0],R0
.org 0x1119
    LDI16 RP0,0x8509 ; blocktris.c:215      LDI16 RP0,c_636F6C6F7273
.org 0x111D
    LDI16 RP1,0x39D3 ; blocktris.c:216      LDI16 RP1,init_6
.org 0x1121
    LDI16 RP2,0x0020 ; blocktris.c:217      LDI16 RP2,32
.org 0x1125
    PUSH16 RP3 ; blocktris.c:218      PUSH16 RP3
.org 0x1127
    LDX R6,[RP1] ; blocktris.c:220      LDX R6,[RP1]
.org 0x1129
    STX [RP0],R6 ; blocktris.c:221      STX [RP0],R6
.org 0x112B
    INC16 RP0 ; blocktris.c:222      INC16 RP0
.org 0x112D
    INC16 RP1 ; blocktris.c:223      INC16 RP1
.org 0x112F
    DEC16 RP2 ; blocktris.c:224      DEC16 RP2
.org 0x1131
    BNE -12 ; blocktris.c:225      BNE L_7
.org 0x1133
    POP16 RP3 ; blocktris.c:226      POP16 RP3
.org 0x1135
    RET ; blocktris.c:227      RET
.org 0x1136
    LDI16 RP1,0x0008 ; blocktris.c:231      LDI16 RP1,8
.org 0x113A
    SUB16 RP3,RP1 ; blocktris.c:232      SUB16 RP3,RP1
.org 0x113C
    LDI16 RP1,0xA000 ; blocktris.c:233      LDI16 RP1,0xA000
.org 0x1140
    CMP16 RP3,RP1 ; blocktris.c:234      CMP16 RP3,RP1
.org 0x1142
    BHS +3 ; blocktris.c:235      BHS +3
.org 0x1144
    JMP 0x3546 ; blocktris.c:236      JMP __frame_fault
.org 0x1147
    LDS16 RP0,[SP+2] ; blocktris.c:237      LDS16 RP0,[SP+2]
.org 0x114A
    STXI16 [RP3+0],RP0 ; blocktris.c:238      STXI16 [RP3+0],RP0
.org 0x114D
    LDI16 RP0,0xF104 ; blocktris.c:240      LDI16 RP0,0xF104
.org 0x1151
    PUSH16 RP0 ; blocktris.c:241      PUSH16 RP0
.org 0x1153
    LDXI16 RP0,[RP3+0] ; blocktris.c:242      LDXI16 RP0,[RP3+0]
.org 0x1156
    LDI R1,0x00 ; blocktris.c:243      LDI R1,0
.org 0x1159
    LDI R1,0x00 ; blocktris.c:244      LDI R1,0
.org 0x115C
    POP16 RP1 ; blocktris.c:245      POP16 RP1
.org 0x115E
    STX [RP1],R0 ; blocktris.c:246      STX [RP1],R0
.org 0x1160
    LDI16 RP0,0xF105 ; blocktris.c:247      LDI16 RP0,0xF105
.org 0x1164
    PUSH16 RP0 ; blocktris.c:248      PUSH16 RP0
.org 0x1166
    LDXI16 RP0,[RP3+0] ; blocktris.c:249      LDXI16 RP0,[RP3+0]
.org 0x1169
    MOV R0,R1 ; blocktris.c:250      MOV R0,R1
.org 0x116B
    LDI R1,0x00 ; blocktris.c:251      LDI R1,0
.org 0x116E
    LDI R1,0x00 ; blocktris.c:252      LDI R1,0
.org 0x1171
    LDI R1,0x00 ; blocktris.c:253      LDI R1,0
.org 0x1174
    POP16 RP1 ; blocktris.c:254      POP16 RP1
.org 0x1176
    STX [RP1],R0 ; blocktris.c:255      STX [RP1],R0
.org 0x1178
    LDI16 RP0,0x0000 ; blocktris.c:257      LDI16 RP0,0
.org 0x117C
    LDI16 RP1,0x0008 ; blocktris.c:259      LDI16 RP1,8
.org 0x1180
    ADD16 RP3,RP1 ; blocktris.c:260      ADD16 RP3,RP1
.org 0x1182
    RET ; blocktris.c:261      RET
.org 0x1183
    LDI16 RP1,0x0008 ; blocktris.c:265      LDI16 RP1,8
.org 0x1187
    SUB16 RP3,RP1 ; blocktris.c:266      SUB16 RP3,RP1
.org 0x1189
    LDI16 RP1,0xA000 ; blocktris.c:267      LDI16 RP1,0xA000
.org 0x118D
    CMP16 RP3,RP1 ; blocktris.c:268      CMP16 RP3,RP1
.org 0x118F
    BHS +3 ; blocktris.c:269      BHS +3
.org 0x1191
    JMP 0x3546 ; blocktris.c:270      JMP __frame_fault
.org 0x1194
    LDS16 RP0,[SP+2] ; blocktris.c:271      LDS16 RP0,[SP+2]
.org 0x1197
    STXI [RP3+0],R0 ; blocktris.c:272      STXI [RP3+0],R0
.org 0x119A
    LDI16 RP0,0xF106 ; blocktris.c:274      LDI16 RP0,0xF106
.org 0x119E
    PUSH16 RP0 ; blocktris.c:275      PUSH16 RP0
.org 0x11A0
    LDXI R0,[RP3+0] ; blocktris.c:276      LDXI R0,[RP3+0]
.org 0x11A3
    LDI R1,0x00 ; blocktris.c:277      LDI R1,0
.org 0x11A6
    LDI R1,0x00 ; blocktris.c:278      LDI R1,0
.org 0x11A9
    POP16 RP1 ; blocktris.c:279      POP16 RP1
.org 0x11AB
    STX [RP1],R0 ; blocktris.c:280      STX [RP1],R0
.org 0x11AD
    LDI16 RP0,0xF106 ; blocktris.c:281      LDI16 RP0,0xF106
.org 0x11B1
    PUSH16 RP0 ; blocktris.c:282      PUSH16 RP0
.org 0x11B3
    LDI16 RP0,0x0000 ; blocktris.c:283      LDI16 RP0,0x0000
.org 0x11B7
    LDI R1,0x00 ; blocktris.c:284      LDI R1,0
.org 0x11BA
    POP16 RP1 ; blocktris.c:285      POP16 RP1
.org 0x11BC
    STX [RP1],R0 ; blocktris.c:286      STX [RP1],R0
.org 0x11BE
    LDI16 RP0,0x0000 ; blocktris.c:288      LDI16 RP0,0
.org 0x11C2
    LDI16 RP1,0x0008 ; blocktris.c:290      LDI16 RP1,8
.org 0x11C6
    ADD16 RP3,RP1 ; blocktris.c:291      ADD16 RP3,RP1
.org 0x11C8
    RET ; blocktris.c:292      RET
.org 0x11C9
    LDI16 RP1,0x0008 ; blocktris.c:296      LDI16 RP1,8
.org 0x11CD
    SUB16 RP3,RP1 ; blocktris.c:297      SUB16 RP3,RP1
.org 0x11CF
    LDI16 RP1,0xA000 ; blocktris.c:298      LDI16 RP1,0xA000
.org 0x11D3
    CMP16 RP3,RP1 ; blocktris.c:299      CMP16 RP3,RP1
.org 0x11D5
    BHS +3 ; blocktris.c:300      BHS +3
.org 0x11D7
    JMP 0x3546 ; blocktris.c:301      JMP __frame_fault
.org 0x11DA
    LDS16 RP0,[SP+2] ; blocktris.c:302      LDS16 RP0,[SP+2]
.org 0x11DD
    STXI [RP3+0],R0 ; blocktris.c:303      STXI [RP3+0],R0
.org 0x11E0
    LDXI R0,[RP3+0] ; blocktris.c:305      LDXI R0,[RP3+0]
.org 0x11E3
    LDI R1,0x00 ; blocktris.c:306      LDI R1,0
.org 0x11E6
    LDI16 RP1,0x0041 ; blocktris.c:307      LDI16 RP1,0x0041
.org 0x11EA
    CMP16 RP0,RP1 ; blocktris.c:308      CMP16 RP0,RP1
.org 0x11EC
    BLT +34 ; blocktris.c:309      BLT L_19
.org 0x11EE
    LDXI R0,[RP3+0] ; blocktris.c:311      LDXI R0,[RP3+0]
.org 0x11F1
    LDI R1,0x00 ; blocktris.c:312      LDI R1,0
.org 0x11F4
    LDI16 RP1,0x005A ; blocktris.c:313      LDI16 RP1,0x005A
.org 0x11F8
    CMP16 RP0,RP1 ; blocktris.c:314      CMP16 RP0,RP1
.org 0x11FA
    LDI16 RP0,0x0001 ; blocktris.c:315      LDI16 RP0,1
.org 0x11FE
    BLE +4 ; blocktris.c:316      BLE +4
.org 0x1200
    LDI16 RP0,0x0000 ; blocktris.c:317      LDI16 RP0,0
.org 0x1204
    OR R0,R1 ; blocktris.c:318      OR R0,R1
.org 0x1206
    LDI16 RP0,0x0000 ; blocktris.c:319      LDI16 RP0,0
.org 0x120A
    BEQ +2 ; blocktris.c:320      BEQ +2
.org 0x120C
    INC16 RP0 ; blocktris.c:321      INC16 RP0
.org 0x120E
    JR +4 ; blocktris.c:322      JR L_20
.org 0x1210
    LDI16 RP0,0x0000 ; blocktris.c:324      LDI16 RP0,0
.org 0x1214
    OR R0,R1 ; blocktris.c:326      OR R0,R1
.org 0x1216
    BEQ +26 ; blocktris.c:327      BEQ L_17
.org 0x1218
    LDI16 RP0,0x0020 ; blocktris.c:329      LDI16 RP0,0x0020
.org 0x121C
    LDXI R2,[RP3+0] ; blocktris.c:330      LDXI R2,[RP3+0]
.org 0x121F
    LDI R3,0x00 ; blocktris.c:331      LDI R3,0
.org 0x1222
    ADD16 RP0,RP1 ; blocktris.c:332      ADD16 RP0,RP1
.org 0x1224
    LDI16 RP1,0x0041 ; blocktris.c:333      LDI16 RP1,0x0041
.org 0x1228
    SUB16 RP0,RP1 ; blocktris.c:334      SUB16 RP0,RP1
.org 0x122A
    LDI R1,0x00 ; blocktris.c:335      LDI R1,0
.org 0x122D
    LDI R1,0x00 ; blocktris.c:336      LDI R1,0
.org 0x1230
    JR +95 ; blocktris.c:337      JR L_14
.org 0x1232
    LDXI R0,[RP3+0] ; blocktris.c:339      LDXI R0,[RP3+0]
.org 0x1235
    LDI R1,0x00 ; blocktris.c:340      LDI R1,0
.org 0x1238
    LDI16 RP1,0x0030 ; blocktris.c:341      LDI16 RP1,0x0030
.org 0x123C
    CMP16 RP0,RP1 ; blocktris.c:342      CMP16 RP0,RP1
.org 0x123E
    BLT +34 ; blocktris.c:343      BLT L_23
.org 0x1240
    LDXI R0,[RP3+0] ; blocktris.c:345      LDXI R0,[RP3+0]
.org 0x1243
    LDI R1,0x00 ; blocktris.c:346      LDI R1,0
.org 0x1246
    LDI16 RP1,0x0039 ; blocktris.c:347      LDI16 RP1,0x0039
.org 0x124A
    CMP16 RP0,RP1 ; blocktris.c:348      CMP16 RP0,RP1
.org 0x124C
    LDI16 RP0,0x0001 ; blocktris.c:349      LDI16 RP0,1
.org 0x1250
    BLE +4 ; blocktris.c:350      BLE +4
.org 0x1252
    LDI16 RP0,0x0000 ; blocktris.c:351      LDI16 RP0,0
.org 0x1256
    OR R0,R1 ; blocktris.c:352      OR R0,R1
.org 0x1258
    LDI16 RP0,0x0000 ; blocktris.c:353      LDI16 RP0,0
.org 0x125C
    BEQ +2 ; blocktris.c:354      BEQ +2
.org 0x125E
    INC16 RP0 ; blocktris.c:355      INC16 RP0
.org 0x1260
    JR +4 ; blocktris.c:356      JR L_24
.org 0x1262
    LDI16 RP0,0x0000 ; blocktris.c:358      LDI16 RP0,0
.org 0x1266
    OR R0,R1 ; blocktris.c:360      OR R0,R1
.org 0x1268
    BEQ +26 ; blocktris.c:361      BEQ L_21
.org 0x126A
    LDI16 RP0,0x003A ; blocktris.c:363      LDI16 RP0,0x003A
.org 0x126E
    LDXI R2,[RP3+0] ; blocktris.c:364      LDXI R2,[RP3+0]
.org 0x1271
    LDI R3,0x00 ; blocktris.c:365      LDI R3,0
.org 0x1274
    ADD16 RP0,RP1 ; blocktris.c:366      ADD16 RP0,RP1
.org 0x1276
    LDI16 RP1,0x0030 ; blocktris.c:367      LDI16 RP1,0x0030
.org 0x127A
    SUB16 RP0,RP1 ; blocktris.c:368      SUB16 RP0,RP1
.org 0x127C
    LDI R1,0x00 ; blocktris.c:369      LDI R1,0
.org 0x127F
    LDI R1,0x00 ; blocktris.c:370      LDI R1,0
.org 0x1282
    JR +13 ; blocktris.c:371      JR L_14
.org 0x1284
    LDI16 RP0,0x0000 ; blocktris.c:373      LDI16 RP0,0x0000
.org 0x1288
    LDI R1,0x00 ; blocktris.c:374      LDI R1,0
.org 0x128B
    JR +4 ; blocktris.c:375      JR L_14
.org 0x128D
    LDI16 RP0,0x0000 ; blocktris.c:377      LDI16 RP0,0
.org 0x1291
    LDI16 RP1,0x0008 ; blocktris.c:379      LDI16 RP1,8
.org 0x1295
    ADD16 RP3,RP1 ; blocktris.c:380      ADD16 RP3,RP1
.org 0x1297
    RET ; blocktris.c:381      RET
.org 0x1298
    LDI16 RP1,0x0008 ; blocktris.c:385      LDI16 RP1,8
.org 0x129C
    SUB16 RP3,RP1 ; blocktris.c:386      SUB16 RP3,RP1
.org 0x129E
    LDI16 RP1,0xA000 ; blocktris.c:387      LDI16 RP1,0xA000
.org 0x12A2
    CMP16 RP3,RP1 ; blocktris.c:388      CMP16 RP3,RP1
.org 0x12A4
    BHS +3 ; blocktris.c:389      BHS +3
.org 0x12A6
    JMP 0x3546 ; blocktris.c:390      JMP __frame_fault
.org 0x12A9
    LDS16 RP0,[SP+6] ; blocktris.c:391      LDS16 RP0,[SP+6]
.org 0x12AC
    STXI [RP3+0],R0 ; blocktris.c:392      STXI [RP3+0],R0
.org 0x12AF
    LDS16 RP0,[SP+4] ; blocktris.c:393      LDS16 RP0,[SP+4]
.org 0x12B2
    STXI [RP3+1],R0 ; blocktris.c:394      STXI [RP3+1],R0
.org 0x12B5
    LDS16 RP0,[SP+2] ; blocktris.c:395      LDS16 RP0,[SP+2]
.org 0x12B8
    STXI16 [RP3+2],RP0 ; blocktris.c:396      STXI16 [RP3+2],RP0
.org 0x12BB
    LDI16 RP0,0xD600 ; blocktris.c:398      LDI16 RP0,0xD600
.org 0x12BF
    PUSH16 RP0 ; blocktris.c:399      PUSH16 RP0
.org 0x12C1
    LDXI R0,[RP3+1] ; blocktris.c:400      LDXI R0,[RP3+1]
.org 0x12C4
    LDI R1,0x00 ; blocktris.c:401      LDI R1,0
.org 0x12C7
    LDI R2,0x07 ; blocktris.c:402      LDI R2,7
.org 0x12CA
    SHL R0 ; blocktris.c:404      SHL R0
.org 0x12CC
    RCL R1 ; blocktris.c:405      RCL R1
.org 0x12CE
    DEC R2 ; blocktris.c:406      DEC R2
.org 0x12D0
    BNE -8 ; blocktris.c:407      BNE L_28
.org 0x12D2
    MOV16 RP1,RP0 ; blocktris.c:408      MOV16 RP1,RP0
.org 0x12D4
    POP16 RP0 ; blocktris.c:409      POP16 RP0
.org 0x12D6
    ADD16 RP0,RP1 ; blocktris.c:410      ADD16 RP0,RP1
.org 0x12D8
    PUSH16 RP0 ; blocktris.c:411      PUSH16 RP0
.org 0x12DA
    LDXI R0,[RP3+0] ; blocktris.c:412      LDXI R0,[RP3+0]
.org 0x12DD
    LDI R1,0x00 ; blocktris.c:413      LDI R1,0
.org 0x12E0
    SHL R0 ; blocktris.c:414      SHL R0
.org 0x12E2
    RCL R1 ; blocktris.c:415      RCL R1
.org 0x12E4
    MOV16 RP1,RP0 ; blocktris.c:416      MOV16 RP1,RP0
.org 0x12E6
    POP16 RP0 ; blocktris.c:417      POP16 RP0
.org 0x12E8
    ADD16 RP0,RP1 ; blocktris.c:418      ADD16 RP0,RP1
.org 0x12EA
    PUSH16 RP0 ; blocktris.c:419      PUSH16 RP0
.org 0x12EC
    CALL 0x1136 ; blocktris.c:420      CALL c_61646472657373
.org 0x12EF
    ADJSP +2 ; blocktris.c:421      ADJSP +2
.org 0x12F1
    LDXI16 RP0,[RP3+2] ; blocktris.c:423      LDXI16 RP0,[RP3+2]
.org 0x12F4
    LDX R0,[RP0] ; blocktris.c:424      LDX R0,[RP0]
.org 0x12F6
    LDI R1,0x00 ; blocktris.c:425      LDI R1,0
.org 0x12F9
    OR R0,R1 ; blocktris.c:426      OR R0,R1
.org 0x12FB
    BEQ +41 ; blocktris.c:427      BEQ L_32
.org 0x12FD
    LDXI16 RP0,[RP3+2] ; blocktris.c:429      LDXI16 RP0,[RP3+2]
.org 0x1300
    LDX R0,[RP0] ; blocktris.c:430      LDX R0,[RP0]
.org 0x1302
    LDI R1,0x00 ; blocktris.c:431      LDI R1,0
.org 0x1305
    LDI R1,0x00 ; blocktris.c:432      LDI R1,0
.org 0x1308
    LDI R1,0x00 ; blocktris.c:433      LDI R1,0
.org 0x130B
    PUSH16 RP0 ; blocktris.c:434      PUSH16 RP0
.org 0x130D
    CALL 0x11C9 ; blocktris.c:435      CALL c_676C797068
.org 0x1310
    ADJSP +2 ; blocktris.c:436      ADJSP +2
.org 0x1312
    LDI R1,0x00 ; blocktris.c:437      LDI R1,0
.org 0x1315
    PUSH16 RP0 ; blocktris.c:438      PUSH16 RP0
.org 0x1317
    CALL 0x1183 ; blocktris.c:439      CALL c_74696C65
.org 0x131A
    ADJSP +2 ; blocktris.c:440      ADJSP +2
.org 0x131C
    LDXI16 RP0,[RP3+2] ; blocktris.c:441      LDXI16 RP0,[RP3+2]
.org 0x131F
    INC16 RP0 ; blocktris.c:442      INC16 RP0
.org 0x1321
    STXI16 [RP3+2],RP0 ; blocktris.c:443      STXI16 [RP3+2],RP0
.org 0x1324
    JR -53 ; blocktris.c:446      JR L_30
.org 0x1326
    LDI16 RP0,0x0000 ; blocktris.c:450      LDI16 RP0,0
.org 0x132A
    LDI16 RP1,0x0008 ; blocktris.c:452      LDI16 RP1,8
.org 0x132E
    ADD16 RP3,RP1 ; blocktris.c:453      ADD16 RP3,RP1
.org 0x1330
    RET ; blocktris.c:454      RET
.org 0x1331
    LDI16 RP1,0x0008 ; blocktris.c:458      LDI16 RP1,8
.org 0x1335
    SUB16 RP3,RP1 ; blocktris.c:459      SUB16 RP3,RP1
.org 0x1337
    LDI16 RP1,0xA000 ; blocktris.c:460      LDI16 RP1,0xA000
.org 0x133B
    CMP16 RP3,RP1 ; blocktris.c:461      CMP16 RP3,RP1
.org 0x133D
    BHS +3 ; blocktris.c:462      BHS +3
.org 0x133F
    JMP 0x3546 ; blocktris.c:463      JMP __frame_fault
.org 0x1342
    LDS16 RP0,[SP+10] ; blocktris.c:464      LDS16 RP0,[SP+10]
.org 0x1345
    STXI [RP3+0],R0 ; blocktris.c:465      STXI [RP3+0],R0
.org 0x1348
    LDS16 RP0,[SP+8] ; blocktris.c:466      LDS16 RP0,[SP+8]
.org 0x134B
    STXI [RP3+1],R0 ; blocktris.c:467      STXI [RP3+1],R0
.org 0x134E
    LDS16 RP0,[SP+6] ; blocktris.c:468      LDS16 RP0,[SP+6]
.org 0x1351
    STXI [RP3+2],R0 ; blocktris.c:469      STXI [RP3+2],R0
.org 0x1354
    LDS16 RP0,[SP+4] ; blocktris.c:470      LDS16 RP0,[SP+4]
.org 0x1357
    STXI [RP3+3],R0 ; blocktris.c:471      STXI [RP3+3],R0
.org 0x135A
    LDS16 RP0,[SP+2] ; blocktris.c:472      LDS16 RP0,[SP+2]
.org 0x135D
    STXI [RP3+4],R0 ; blocktris.c:473      STXI [RP3+4],R0
.org 0x1360
    LDI16 RP0,0xF202 ; blocktris.c:476      LDI16 RP0,0xF202
.org 0x1364
    PUSH16 RP0 ; blocktris.c:477      PUSH16 RP0
.org 0x1366
    LDXI R0,[RP3+0] ; blocktris.c:478      LDXI R0,[RP3+0]
.org 0x1369
    LDI R1,0x00 ; blocktris.c:479      LDI R1,0
.org 0x136C
    LDI R1,0x00 ; blocktris.c:480      LDI R1,0
.org 0x136F
    POP16 RP1 ; blocktris.c:481      POP16 RP1
.org 0x1371
    STX [RP1],R0 ; blocktris.c:482      STX [RP1],R0
.org 0x1373
    LDI16 RP0,0xF214 ; blocktris.c:483      LDI16 RP0,0xF214
.org 0x1377
    PUSH16 RP0 ; blocktris.c:484      PUSH16 RP0
.org 0x1379
    LDI16 RP0,0x0000 ; blocktris.c:485      LDI16 RP0,0x0000
.org 0x137D
    LDI R1,0x00 ; blocktris.c:486      LDI R1,0
.org 0x1380
    POP16 RP1 ; blocktris.c:487      POP16 RP1
.org 0x1382
    STX [RP1],R0 ; blocktris.c:488      STX [RP1],R0
.org 0x1384
    LDI16 RP0,0xF215 ; blocktris.c:489      LDI16 RP0,0xF215
.org 0x1388
    PUSH16 RP0 ; blocktris.c:490      PUSH16 RP0
.org 0x138A
    LDXI R0,[RP3+1] ; blocktris.c:491      LDXI R0,[RP3+1]
.org 0x138D
    LDI R1,0x00 ; blocktris.c:492      LDI R1,0
.org 0x1390
    LDI R1,0x00 ; blocktris.c:493      LDI R1,0
.org 0x1393
    POP16 RP1 ; blocktris.c:494      POP16 RP1
.org 0x1395
    STX [RP1],R0 ; blocktris.c:495      STX [RP1],R0
.org 0x1397
    LDI16 RP0,0xF216 ; blocktris.c:496      LDI16 RP0,0xF216
.org 0x139B
    PUSH16 RP0 ; blocktris.c:497      PUSH16 RP0
.org 0x139D
    LDXI R0,[RP3+2] ; blocktris.c:498      LDXI R0,[RP3+2]
.org 0x13A0
    LDI R1,0x00 ; blocktris.c:499      LDI R1,0
.org 0x13A3
    LDI R1,0x00 ; blocktris.c:500      LDI R1,0
.org 0x13A6
    POP16 RP1 ; blocktris.c:501      POP16 RP1
.org 0x13A8
    STX [RP1],R0 ; blocktris.c:502      STX [RP1],R0
.org 0x13AA
    LDI16 RP0,0xF217 ; blocktris.c:504      LDI16 RP0,0xF217
.org 0x13AE
    PUSH16 RP0 ; blocktris.c:505      PUSH16 RP0
.org 0x13B0
    LDXI R0,[RP3+3] ; blocktris.c:506      LDXI R0,[RP3+3]
.org 0x13B3
    LDI R1,0x00 ; blocktris.c:507      LDI R1,0
.org 0x13B6
    LDI R1,0x00 ; blocktris.c:508      LDI R1,0
.org 0x13B9
    POP16 RP1 ; blocktris.c:509      POP16 RP1
.org 0x13BB
    STX [RP1],R0 ; blocktris.c:510      STX [RP1],R0
.org 0x13BD
    LDI16 RP0,0xF218 ; blocktris.c:511      LDI16 RP0,0xF218
.org 0x13C1
    PUSH16 RP0 ; blocktris.c:512      PUSH16 RP0
.org 0x13C3
    LDXI R0,[RP3+4] ; blocktris.c:513      LDXI R0,[RP3+4]
.org 0x13C6
    LDI R1,0x00 ; blocktris.c:514      LDI R1,0
.org 0x13C9
    LDI R1,0x00 ; blocktris.c:515      LDI R1,0
.org 0x13CC
    POP16 RP1 ; blocktris.c:516      POP16 RP1
.org 0x13CE
    STX [RP1],R0 ; blocktris.c:517      STX [RP1],R0
.org 0x13D0
    LDI16 RP0,0xF219 ; blocktris.c:518      LDI16 RP0,0xF219
.org 0x13D4
    PUSH16 RP0 ; blocktris.c:519      PUSH16 RP0
.org 0x13D6
    LDI16 RP0,0x00A0 ; blocktris.c:520      LDI16 RP0,0x00A0
.org 0x13DA
    LDI R1,0x00 ; blocktris.c:521      LDI R1,0
.org 0x13DD
    POP16 RP1 ; blocktris.c:522      POP16 RP1
.org 0x13DF
    STX [RP1],R0 ; blocktris.c:523      STX [RP1],R0
.org 0x13E1
    LDI16 RP0,0xF21A ; blocktris.c:525      LDI16 RP0,0xF21A
.org 0x13E5
    PUSH16 RP0 ; blocktris.c:526      PUSH16 RP0
.org 0x13E7
    LDI16 RP0,0x0000 ; blocktris.c:527      LDI16 RP0,0x0000
.org 0x13EB
    LDI R1,0x00 ; blocktris.c:528      LDI R1,0
.org 0x13EE
    POP16 RP1 ; blocktris.c:529      POP16 RP1
.org 0x13F0
    STX [RP1],R0 ; blocktris.c:530      STX [RP1],R0
.org 0x13F2
    LDI16 RP0,0xF21B ; blocktris.c:531      LDI16 RP0,0xF21B
.org 0x13F6
    PUSH16 RP0 ; blocktris.c:532      PUSH16 RP0
.org 0x13F8
    LDI16 RP0,0x000C ; blocktris.c:533      LDI16 RP0,0x000C
.org 0x13FC
    LDI R1,0x00 ; blocktris.c:534      LDI R1,0
.org 0x13FF
    POP16 RP1 ; blocktris.c:535      POP16 RP1
.org 0x1401
    STX [RP1],R0 ; blocktris.c:536      STX [RP1],R0
.org 0x1403
    LDI16 RP0,0xF21C ; blocktris.c:537      LDI16 RP0,0xF21C
.org 0x1407
    PUSH16 RP0 ; blocktris.c:538      PUSH16 RP0
.org 0x1409
    LDI16 RP0,0x001E ; blocktris.c:539      LDI16 RP0,0x001E
.org 0x140D
    LDI R1,0x00 ; blocktris.c:540      LDI R1,0
.org 0x1410
    POP16 RP1 ; blocktris.c:541      POP16 RP1
.org 0x1412
    STX [RP1],R0 ; blocktris.c:542      STX [RP1],R0
.org 0x1414
    LDI16 RP0,0xF21D ; blocktris.c:543      LDI16 RP0,0xF21D
.org 0x1418
    PUSH16 RP0 ; blocktris.c:544      PUSH16 RP0
.org 0x141A
    LDI16 RP0,0x0004 ; blocktris.c:545      LDI16 RP0,0x0004
.org 0x141E
    LDI R1,0x00 ; blocktris.c:546      LDI R1,0
.org 0x1421
    POP16 RP1 ; blocktris.c:547      POP16 RP1
.org 0x1423
    STX [RP1],R0 ; blocktris.c:548      STX [RP1],R0
.org 0x1425
    LDI16 RP0,0xF21E ; blocktris.c:550      LDI16 RP0,0xF21E
.org 0x1429
    PUSH16 RP0 ; blocktris.c:551      PUSH16 RP0
.org 0x142B
    LDI16 RP0,0x00FF ; blocktris.c:552      LDI16 RP0,0x00FF
.org 0x142F
    LDI R1,0x00 ; blocktris.c:553      LDI R1,0
.org 0x1432
    POP16 RP1 ; blocktris.c:554      POP16 RP1
.org 0x1434
    STX [RP1],R0 ; blocktris.c:555      STX [RP1],R0
.org 0x1436
    LDI16 RP0,0xF21F ; blocktris.c:556      LDI16 RP0,0xF21F
.org 0x143A
    PUSH16 RP0 ; blocktris.c:557      PUSH16 RP0
.org 0x143C
    LDI16 RP0,0x0001 ; blocktris.c:558      LDI16 RP0,0x0001
.org 0x1440
    LDI R1,0x00 ; blocktris.c:559      LDI R1,0
.org 0x1443
    POP16 RP1 ; blocktris.c:560      POP16 RP1
.org 0x1445
    STX [RP1],R0 ; blocktris.c:561      STX [RP1],R0
.org 0x1447
    LDI16 RP0,0xF220 ; blocktris.c:562      LDI16 RP0,0xF220
.org 0x144B
    PUSH16 RP0 ; blocktris.c:563      PUSH16 RP0
.org 0x144D
    LDI16 RP0,0x0012 ; blocktris.c:564      LDI16 RP0,0x0012
.org 0x1451
    LDI R1,0x00 ; blocktris.c:565      LDI R1,0
.org 0x1454
    POP16 RP1 ; blocktris.c:566      POP16 RP1
.org 0x1456
    STX [RP1],R0 ; blocktris.c:567      STX [RP1],R0
.org 0x1458
    LDI16 RP0,0xF221 ; blocktris.c:568      LDI16 RP0,0xF221
.org 0x145C
    PUSH16 RP0 ; blocktris.c:569      PUSH16 RP0
.org 0x145E
    LDI16 RP0,0x0078 ; blocktris.c:570      LDI16 RP0,0x0078
.org 0x1462
    LDI R1,0x00 ; blocktris.c:571      LDI R1,0
.org 0x1465
    POP16 RP1 ; blocktris.c:572      POP16 RP1
.org 0x1467
    STX [RP1],R0 ; blocktris.c:573      STX [RP1],R0
.org 0x1469
    LDI16 RP0,0xF222 ; blocktris.c:574      LDI16 RP0,0xF222
.org 0x146D
    PUSH16 RP0 ; blocktris.c:575      PUSH16 RP0
.org 0x146F
    LDI16 RP0,0x0005 ; blocktris.c:576      LDI16 RP0,0x0005
.org 0x1473
    LDI R1,0x00 ; blocktris.c:577      LDI R1,0
.org 0x1476
    POP16 RP1 ; blocktris.c:578      POP16 RP1
.org 0x1478
    STX [RP1],R0 ; blocktris.c:579      STX [RP1],R0
.org 0x147A
    LDI16 RP0,0x0000 ; blocktris.c:581      LDI16 RP0,0
.org 0x147E
    LDI16 RP1,0x0008 ; blocktris.c:583      LDI16 RP1,8
.org 0x1482
    ADD16 RP3,RP1 ; blocktris.c:584      ADD16 RP3,RP1
.org 0x1484
    RET ; blocktris.c:585      RET
.org 0x1485
    LDI16 RP1,0x0008 ; blocktris.c:589      LDI16 RP1,8
.org 0x1489
    SUB16 RP3,RP1 ; blocktris.c:590      SUB16 RP3,RP1
.org 0x148B
    LDI16 RP1,0xA000 ; blocktris.c:591      LDI16 RP1,0xA000
.org 0x148F
    CMP16 RP3,RP1 ; blocktris.c:592      CMP16 RP3,RP1
.org 0x1491
    BHS +3 ; blocktris.c:593      BHS +3
.org 0x1493
    JMP 0x3546 ; blocktris.c:594      JMP __frame_fault
.org 0x1496
    LDS16 RP0,[SP+2] ; blocktris.c:595      LDS16 RP0,[SP+2]
.org 0x1499
    STXI [RP3+0],R0 ; blocktris.c:596      STXI [RP3+0],R0
.org 0x149C
    LDI16 RP0,0xF202 ; blocktris.c:598      LDI16 RP0,0xF202
.org 0x14A0
    PUSH16 RP0 ; blocktris.c:599      PUSH16 RP0
.org 0x14A2
    LDXI R0,[RP3+0] ; blocktris.c:600      LDXI R0,[RP3+0]
.org 0x14A5
    LDI R1,0x00 ; blocktris.c:601      LDI R1,0
.org 0x14A8
    LDI R1,0x00 ; blocktris.c:602      LDI R1,0
.org 0x14AB
    POP16 RP1 ; blocktris.c:603      POP16 RP1
.org 0x14AD
    STX [RP1],R0 ; blocktris.c:604      STX [RP1],R0
.org 0x14AF
    LDI16 RP0,0xF213 ; blocktris.c:605      LDI16 RP0,0xF213
.org 0x14B3
    PUSH16 RP0 ; blocktris.c:606      PUSH16 RP0
.org 0x14B5
    LDI16 RP0,0x0008 ; blocktris.c:607      LDI16 RP0,0x0008
.org 0x14B9
    LDI R1,0x00 ; blocktris.c:608      LDI R1,0
.org 0x14BC
    POP16 RP1 ; blocktris.c:609      POP16 RP1
.org 0x14BE
    STX [RP1],R0 ; blocktris.c:610      STX [RP1],R0
.org 0x14C0
    LDI16 RP0,0x0000 ; blocktris.c:612      LDI16 RP0,0
.org 0x14C4
    LDI16 RP1,0x0008 ; blocktris.c:614      LDI16 RP1,8
.org 0x14C8
    ADD16 RP3,RP1 ; blocktris.c:615      ADD16 RP3,RP1
.org 0x14CA
    RET ; blocktris.c:616      RET
.org 0x14CB
    LDI16 RP1,0x000A ; blocktris.c:620      LDI16 RP1,10
.org 0x14CF
    SUB16 RP3,RP1 ; blocktris.c:621      SUB16 RP3,RP1
.org 0x14D1
    LDI16 RP1,0xA000 ; blocktris.c:622      LDI16 RP1,0xA000
.org 0x14D5
    CMP16 RP3,RP1 ; blocktris.c:623      CMP16 RP3,RP1
.org 0x14D7
    BHS +3 ; blocktris.c:624      BHS +3
.org 0x14D9
    JMP 0x3546 ; blocktris.c:625      JMP __frame_fault
.org 0x14DC
    LDS16 RP0,[SP+4] ; blocktris.c:626      LDS16 RP0,[SP+4]
.org 0x14DF
    STXI [RP3+0],R0 ; blocktris.c:627      STXI [RP3+0],R0
.org 0x14E2
    LDS16 RP0,[SP+2] ; blocktris.c:628      LDS16 RP0,[SP+2]
.org 0x14E5
    STXI [RP3+1],R0 ; blocktris.c:629      STXI [RP3+1],R0
.org 0x14E8
    LDXI R0,[RP3+1] ; blocktris.c:632      LDXI R0,[RP3+1]
.org 0x14EB
    LDI R1,0x00 ; blocktris.c:633      LDI R1,0
.org 0x14EE
    OR R0,R1 ; blocktris.c:634      OR R0,R1
.org 0x14F0
    LDI16 RP0,0x0000 ; blocktris.c:635      LDI16 RP0,0
.org 0x14F4
    BNE +2 ; blocktris.c:636      BNE +2
.org 0x14F6
    INC16 RP0 ; blocktris.c:637      INC16 RP0
.org 0x14F8
    OR R0,R1 ; blocktris.c:638      OR R0,R1
.org 0x14FA
    BEQ +23 ; blocktris.c:639      BEQ L_44
.org 0x14FC
    LDXI R0,[RP3+0] ; blocktris.c:641      LDXI R0,[RP3+0]
.org 0x14FF
    LDI R1,0x00 ; blocktris.c:642      LDI R1,0
.org 0x1502
    LDI R1,0x00 ; blocktris.c:643      LDI R1,0
.org 0x1505
    PUSH16 RP0 ; blocktris.c:644      PUSH16 RP0
.org 0x1507
    CALL 0x1485 ; blocktris.c:645      CALL c_6B696C6C5F766F696365
.org 0x150A
    ADJSP +2 ; blocktris.c:646      ADJSP +2
.org 0x150C
    LDI16 RP0,0x0000 ; blocktris.c:647      LDI16 RP0,0
.org 0x1510
    JMP 0x15AE ; blocktris.c:648      JMP L_40
.org 0x1513
    LDXI R0,[RP3+1] ; blocktris.c:651      LDXI R0,[RP3+1]
.org 0x1516
    LDI R1,0x00 ; blocktris.c:652      LDI R1,0
.org 0x1519
    LDI16 RP1,0x0003 ; blocktris.c:653      LDI16 RP1,0x0003
.org 0x151D
    CALL 0x3549 ; blocktris.c:654      CALL __mul
.org 0x1520
    STXI16 [RP3+2],RP0 ; blocktris.c:655      STXI16 [RP3+2],RP0
.org 0x1523
    LDI16 RP0,0xF202 ; blocktris.c:656      LDI16 RP0,0xF202
.org 0x1527
    PUSH16 RP0 ; blocktris.c:657      PUSH16 RP0
.org 0x1529
    LDXI R0,[RP3+0] ; blocktris.c:658      LDXI R0,[RP3+0]
.org 0x152C
    LDI R1,0x00 ; blocktris.c:659      LDI R1,0
.org 0x152F
    LDI R1,0x00 ; blocktris.c:660      LDI R1,0
.org 0x1532
    POP16 RP1 ; blocktris.c:661      POP16 RP1
.org 0x1534
    STX [RP1],R0 ; blocktris.c:662      STX [RP1],R0
.org 0x1536
    LDI16 RP0,0xF210 ; blocktris.c:663      LDI16 RP0,0xF210
.org 0x153A
    PUSH16 RP0 ; blocktris.c:664      PUSH16 RP0
.org 0x153C
    LDI16 RP0,0x8144 ; blocktris.c:665      LDI16 RP0,c_7468656D655F7069746368
.org 0x1540
    LDXI16 RP1,[RP3+2] ; blocktris.c:666      LDXI16 RP1,[RP3+2]
.org 0x1543
    ADD16 RP0,RP1 ; blocktris.c:667      ADD16 RP0,RP1
.org 0x1545
    LDX R0,[RP0] ; blocktris.c:668      LDX R0,[RP0]
.org 0x1547
    LDI R1,0x00 ; blocktris.c:669      LDI R1,0
.org 0x154A
    LDI R1,0x00 ; blocktris.c:670      LDI R1,0
.org 0x154D
    POP16 RP1 ; blocktris.c:671      POP16 RP1
.org 0x154F
    STX [RP1],R0 ; blocktris.c:672      STX [RP1],R0
.org 0x1551
    LDI16 RP0,0xF211 ; blocktris.c:673      LDI16 RP0,0xF211
.org 0x1555
    PUSH16 RP0 ; blocktris.c:674      PUSH16 RP0
.org 0x1557
    LDI16 RP0,0x8144 ; blocktris.c:675      LDI16 RP0,c_7468656D655F7069746368
.org 0x155B
    PUSH16 RP0 ; blocktris.c:676      PUSH16 RP0
.org 0x155D
    LDXI16 RP0,[RP3+2] ; blocktris.c:677      LDXI16 RP0,[RP3+2]
.org 0x1560
    INC16 RP0 ; blocktris.c:678      INC16 RP0
.org 0x1562
    MOV16 RP1,RP0 ; blocktris.c:679      MOV16 RP1,RP0
.org 0x1564
    POP16 RP0 ; blocktris.c:680      POP16 RP0
.org 0x1566
    ADD16 RP0,RP1 ; blocktris.c:681      ADD16 RP0,RP1
.org 0x1568
    LDX R0,[RP0] ; blocktris.c:682      LDX R0,[RP0]
.org 0x156A
    LDI R1,0x00 ; blocktris.c:683      LDI R1,0
.org 0x156D
    LDI R1,0x00 ; blocktris.c:684      LDI R1,0
.org 0x1570
    POP16 RP1 ; blocktris.c:685      POP16 RP1
.org 0x1572
    STX [RP1],R0 ; blocktris.c:686      STX [RP1],R0
.org 0x1574
    LDI16 RP0,0xF212 ; blocktris.c:687      LDI16 RP0,0xF212
.org 0x1578
    PUSH16 RP0 ; blocktris.c:688      PUSH16 RP0
.org 0x157A
    LDI16 RP0,0x8144 ; blocktris.c:689      LDI16 RP0,c_7468656D655F7069746368
.org 0x157E
    PUSH16 RP0 ; blocktris.c:690      PUSH16 RP0
.org 0x1580
    LDXI16 RP0,[RP3+2] ; blocktris.c:691      LDXI16 RP0,[RP3+2]
.org 0x1583
    INC16 RP0 ; blocktris.c:692      INC16 RP0
.org 0x1585
    INC16 RP0 ; blocktris.c:693      INC16 RP0
.org 0x1587
    MOV16 RP1,RP0 ; blocktris.c:694      MOV16 RP1,RP0
.org 0x1589
    POP16 RP0 ; blocktris.c:695      POP16 RP0
.org 0x158B
    ADD16 RP0,RP1 ; blocktris.c:696      ADD16 RP0,RP1
.org 0x158D
    LDX R0,[RP0] ; blocktris.c:697      LDX R0,[RP0]
.org 0x158F
    LDI R1,0x00 ; blocktris.c:698      LDI R1,0
.org 0x1592
    LDI R1,0x00 ; blocktris.c:699      LDI R1,0
.org 0x1595
    POP16 RP1 ; blocktris.c:700      POP16 RP1
.org 0x1597
    STX [RP1],R0 ; blocktris.c:701      STX [RP1],R0
.org 0x1599
    LDI16 RP0,0xF213 ; blocktris.c:702      LDI16 RP0,0xF213
.org 0x159D
    PUSH16 RP0 ; blocktris.c:703      PUSH16 RP0
.org 0x159F
    LDI16 RP0,0x0003 ; blocktris.c:704      LDI16 RP0,0x0003
.org 0x15A3
    LDI R1,0x00 ; blocktris.c:705      LDI R1,0
.org 0x15A6
    POP16 RP1 ; blocktris.c:706      POP16 RP1
.org 0x15A8
    STX [RP1],R0 ; blocktris.c:707      STX [RP1],R0
.org 0x15AA
    LDI16 RP0,0x0000 ; blocktris.c:709      LDI16 RP0,0
.org 0x15AE
    LDI16 RP1,0x000A ; blocktris.c:711      LDI16 RP1,10
.org 0x15B2
    ADD16 RP3,RP1 ; blocktris.c:712      ADD16 RP3,RP1
.org 0x15B4
    RET ; blocktris.c:713      RET
.org 0x15B5
    LDI16 RP1,0x0008 ; blocktris.c:717      LDI16 RP1,8
.org 0x15B9
    SUB16 RP3,RP1 ; blocktris.c:718      SUB16 RP3,RP1
.org 0x15BB
    LDI16 RP1,0xA000 ; blocktris.c:719      LDI16 RP1,0xA000
.org 0x15BF
    CMP16 RP3,RP1 ; blocktris.c:720      CMP16 RP3,RP1
.org 0x15C1
    BHS +3 ; blocktris.c:721      BHS +3
.org 0x15C3
    JMP 0x3546 ; blocktris.c:722      JMP __frame_fault
.org 0x15C6
    LDS16 RP0,[SP+6] ; blocktris.c:723      LDS16 RP0,[SP+6]
.org 0x15C9
    STXI [RP3+0],R0 ; blocktris.c:724      STXI [RP3+0],R0
.org 0x15CC
    LDS16 RP0,[SP+4] ; blocktris.c:725      LDS16 RP0,[SP+4]
.org 0x15CF
    STXI [RP3+1],R0 ; blocktris.c:726      STXI [RP3+1],R0
.org 0x15D2
    LDS16 RP0,[SP+2] ; blocktris.c:727      LDS16 RP0,[SP+2]
.org 0x15D5
    STXI [RP3+2],R0 ; blocktris.c:728      STXI [RP3+2],R0
.org 0x15D8
    LDI16 RP0,0xD600 ; blocktris.c:730      LDI16 RP0,0xD600
.org 0x15DC
    PUSH16 RP0 ; blocktris.c:731      PUSH16 RP0
.org 0x15DE
    LDXI R0,[RP3+1] ; blocktris.c:732      LDXI R0,[RP3+1]
.org 0x15E1
    LDI R1,0x00 ; blocktris.c:733      LDI R1,0
.org 0x15E4
    LDI R2,0x07 ; blocktris.c:734      LDI R2,7
.org 0x15E7
    SHL R0 ; blocktris.c:736      SHL R0
.org 0x15E9
    RCL R1 ; blocktris.c:737      RCL R1
.org 0x15EB
    DEC R2 ; blocktris.c:738      DEC R2
.org 0x15ED
    BNE -8 ; blocktris.c:739      BNE L_50
.org 0x15EF
    MOV16 RP1,RP0 ; blocktris.c:740      MOV16 RP1,RP0
.org 0x15F1
    POP16 RP0 ; blocktris.c:741      POP16 RP0
.org 0x15F3
    ADD16 RP0,RP1 ; blocktris.c:742      ADD16 RP0,RP1
.org 0x15F5
    PUSH16 RP0 ; blocktris.c:743      PUSH16 RP0
.org 0x15F7
    LDXI R0,[RP3+0] ; blocktris.c:744      LDXI R0,[RP3+0]
.org 0x15FA
    LDI R1,0x00 ; blocktris.c:745      LDI R1,0
.org 0x15FD
    SHL R0 ; blocktris.c:746      SHL R0
.org 0x15FF
    RCL R1 ; blocktris.c:747      RCL R1
.org 0x1601
    MOV16 RP1,RP0 ; blocktris.c:748      MOV16 RP1,RP0
.org 0x1603
    POP16 RP0 ; blocktris.c:749      POP16 RP0
.org 0x1605
    ADD16 RP0,RP1 ; blocktris.c:750      ADD16 RP0,RP1
.org 0x1607
    PUSH16 RP0 ; blocktris.c:751      PUSH16 RP0
.org 0x1609
    CALL 0x1136 ; blocktris.c:752      CALL c_61646472657373
.org 0x160C
    ADJSP +2 ; blocktris.c:753      ADJSP +2
.org 0x160E
    LDXI R0,[RP3+2] ; blocktris.c:754      LDXI R0,[RP3+2]
.org 0x1611
    LDI R1,0x00 ; blocktris.c:755      LDI R1,0
.org 0x1614
    LDI R1,0x00 ; blocktris.c:756      LDI R1,0
.org 0x1617
    PUSH16 RP0 ; blocktris.c:757      PUSH16 RP0
.org 0x1619
    CALL 0x1183 ; blocktris.c:758      CALL c_74696C65
.org 0x161C
    ADJSP +2 ; blocktris.c:759      ADJSP +2
.org 0x161E
    LDI16 RP0,0x0000 ; blocktris.c:761      LDI16 RP0,0
.org 0x1622
    LDI16 RP1,0x0008 ; blocktris.c:763      LDI16 RP1,8
.org 0x1626
    ADD16 RP3,RP1 ; blocktris.c:764      ADD16 RP3,RP1
.org 0x1628
    RET ; blocktris.c:765      RET
.org 0x1629
    LDI16 RP1,0x0008 ; blocktris.c:769      LDI16 RP1,8
.org 0x162D
    SUB16 RP3,RP1 ; blocktris.c:770      SUB16 RP3,RP1
.org 0x162F
    LDI16 RP1,0xA000 ; blocktris.c:771      LDI16 RP1,0xA000
.org 0x1633
    CMP16 RP3,RP1 ; blocktris.c:772      CMP16 RP3,RP1
.org 0x1635
    BHS +3 ; blocktris.c:773      BHS +3
.org 0x1637
    JMP 0x3546 ; blocktris.c:774      JMP __frame_fault
.org 0x163A
    LDI16 RP0,0xF100 ; blocktris.c:777      LDI16 RP0,0xF100
.org 0x163E
    PUSH16 RP0 ; blocktris.c:778      PUSH16 RP0
.org 0x1640
    LDI16 RP0,0x0000 ; blocktris.c:779      LDI16 RP0,0x0000
.org 0x1644
    LDI R1,0x00 ; blocktris.c:780      LDI R1,0
.org 0x1647
    POP16 RP1 ; blocktris.c:781      POP16 RP1
.org 0x1649
    STX [RP1],R0 ; blocktris.c:782      STX [RP1],R0
.org 0x164B
    LDI16 RP0,0xD600 ; blocktris.c:783      LDI16 RP0,0xD600
.org 0x164F
    PUSH16 RP0 ; blocktris.c:784      PUSH16 RP0
.org 0x1651
    CALL 0x1136 ; blocktris.c:785      CALL c_61646472657373
.org 0x1654
    ADJSP +2 ; blocktris.c:786      ADJSP +2
.org 0x1656
    LDI16 RP0,0x0000 ; blocktris.c:787      LDI16 RP0,0x0000
.org 0x165A
    STXI16 [RP3+0],RP0 ; blocktris.c:788      STXI16 [RP3+0],RP0
.org 0x165D
    LDXI16 RP0,[RP3+0] ; blocktris.c:790      LDXI16 RP0,[RP3+0]
.org 0x1660
    LDI16 RP1,0x0780 ; blocktris.c:791      LDI16 RP1,0x0780
.org 0x1664
    CMP16 RP0,RP1 ; blocktris.c:792      CMP16 RP0,RP1
.org 0x1666
    BHS +24 ; blocktris.c:793      BHS L_58
.org 0x1668
    LDI16 RP0,0x0000 ; blocktris.c:795      LDI16 RP0,0x0000
.org 0x166C
    LDI R1,0x00 ; blocktris.c:796      LDI R1,0
.org 0x166F
    PUSH16 RP0 ; blocktris.c:797      PUSH16 RP0
.org 0x1671
    CALL 0x1183 ; blocktris.c:798      CALL c_74696C65
.org 0x1674
    ADJSP +2 ; blocktris.c:799      ADJSP +2
.org 0x1676
    LDXI16 RP0,[RP3+0] ; blocktris.c:801      LDXI16 RP0,[RP3+0]
.org 0x1679
    INC16 RP0 ; blocktris.c:802      INC16 RP0
.org 0x167B
    STXI16 [RP3+0],RP0 ; blocktris.c:803      STXI16 [RP3+0],RP0
.org 0x167E
    JR -35 ; blocktris.c:804      JR L_56
.org 0x1680
    LDI16 RP0,0x0000 ; blocktris.c:808      LDI16 RP0,0
.org 0x1684
    LDI16 RP1,0x0008 ; blocktris.c:810      LDI16 RP1,8
.org 0x1688
    ADD16 RP3,RP1 ; blocktris.c:811      ADD16 RP3,RP1
.org 0x168A
    RET ; blocktris.c:812      RET
.org 0x168B
    LDI16 RP1,0x0009 ; blocktris.c:816      LDI16 RP1,9
.org 0x168F
    SUB16 RP3,RP1 ; blocktris.c:817      SUB16 RP3,RP1
.org 0x1691
    LDI16 RP1,0xA000 ; blocktris.c:818      LDI16 RP1,0xA000
.org 0x1695
    CMP16 RP3,RP1 ; blocktris.c:819      CMP16 RP3,RP1
.org 0x1697
    BHS +3 ; blocktris.c:820      BHS +3
.org 0x1699
    JMP 0x3546 ; blocktris.c:821      JMP __frame_fault
.org 0x169C
    LDI16 RP0,0x9600 ; blocktris.c:831      LDI16 RP0,0x9600
.org 0x16A0
    PUSH16 RP0 ; blocktris.c:832      PUSH16 RP0
.org 0x16A2
    CALL 0x1136 ; blocktris.c:833      CALL c_61646472657373
.org 0x16A5
    ADJSP +2 ; blocktris.c:834      ADJSP +2
.org 0x16A7
    LDI16 RP0,0x0000 ; blocktris.c:835      LDI16 RP0,0x0000
.org 0x16AB
    LDI R1,0x00 ; blocktris.c:836      LDI R1,0
.org 0x16AE
    STXI [RP3+0],R0 ; blocktris.c:837      STXI [RP3+0],R0
.org 0x16B1
    LDXI R0,[RP3+0] ; blocktris.c:839      LDXI R0,[RP3+0]
.org 0x16B4
    LDI R1,0x00 ; blocktris.c:840      LDI R1,0
.org 0x16B7
    LDI16 RP1,0x000A ; blocktris.c:841      LDI16 RP1,0x000A
.org 0x16BB
    CMP16 RP0,RP1 ; blocktris.c:842      CMP16 RP0,RP1
.org 0x16BD
    BLT +3 ; blocktris.c:843      BLT +3
.org 0x16BF
    JMP 0x17FF ; blocktris.c:844      JMP L_73
.org 0x16C2
    LDI16 RP0,0x0000 ; blocktris.c:845      LDI16 RP0,0x0000
.org 0x16C6
    LDI R1,0x00 ; blocktris.c:846      LDI R1,0
.org 0x16C9
    STXI [RP3+2],R0 ; blocktris.c:847      STXI [RP3+2],R0
.org 0x16CC
    LDXI R0,[RP3+2] ; blocktris.c:849      LDXI R0,[RP3+2]
.org 0x16CF
    LDI R1,0x00 ; blocktris.c:850      LDI R1,0
.org 0x16D2
    LDI16 RP1,0x0008 ; blocktris.c:851      LDI16 RP1,0x0008
.org 0x16D6
    CMP16 RP0,RP1 ; blocktris.c:852      CMP16 RP0,RP1
.org 0x16D8
    BLT +3 ; blocktris.c:853      BLT +3
.org 0x16DA
    JMP 0x17EE ; blocktris.c:854      JMP L_77
.org 0x16DD
    LDI16 RP0,0x0000 ; blocktris.c:855      LDI16 RP0,0x0000
.org 0x16E1
    LDI R1,0x00 ; blocktris.c:856      LDI R1,0
.org 0x16E4
    STXI [RP3+1],R0 ; blocktris.c:857      STXI [RP3+1],R0
.org 0x16E7
    LDXI R0,[RP3+1] ; blocktris.c:859      LDXI R0,[RP3+1]
.org 0x16EA
    LDI R1,0x00 ; blocktris.c:860      LDI R1,0
.org 0x16ED
    LDI16 RP1,0x0004 ; blocktris.c:861      LDI16 RP1,0x0004
.org 0x16F1
    CMP16 RP0,RP1 ; blocktris.c:862      CMP16 RP0,RP1
.org 0x16F3
    BLT +3 ; blocktris.c:863      BLT +3
.org 0x16F5
    JMP 0x17DD ; blocktris.c:864      JMP L_81
.org 0x16F8
    LDI16 RP0,0x0000 ; blocktris.c:865      LDI16 RP0,0x0000
.org 0x16FC
    LDI R1,0x00 ; blocktris.c:866      LDI R1,0
.org 0x16FF
    STXI [RP3+5],R0 ; blocktris.c:867      STXI [RP3+5],R0
.org 0x1702
    LDI16 RP0,0x0000 ; blocktris.c:868      LDI16 RP0,0x0000
.org 0x1706
    LDI R1,0x00 ; blocktris.c:869      LDI R1,0
.org 0x1709
    STXI [RP3+6],R0 ; blocktris.c:870      STXI [RP3+6],R0
.org 0x170C
    LDXI R0,[RP3+0] ; blocktris.c:871      LDXI R0,[RP3+0]
.org 0x170F
    LDI R1,0x00 ; blocktris.c:872      LDI R1,0
.org 0x1712
    OR R0,R1 ; blocktris.c:873      OR R0,R1
.org 0x1714
    BNE +3 ; blocktris.c:874      BNE +3
.org 0x1716
    JMP 0x17A1 ; blocktris.c:875      JMP L_83
.org 0x1719
    LDXI R0,[RP3+0] ; blocktris.c:876      LDXI R0,[RP3+0]
.org 0x171C
    LDI R1,0x00 ; blocktris.c:877      LDI R1,0
.org 0x171F
    LDI R1,0x00 ; blocktris.c:878      LDI R1,0
.org 0x1722
    STXI [RP3+5],R0 ; blocktris.c:879      STXI [RP3+5],R0
.org 0x1725
    LDXI R0,[RP3+0] ; blocktris.c:880      LDXI R0,[RP3+0]
.org 0x1728
    LDI R1,0x00 ; blocktris.c:881      LDI R1,0
.org 0x172B
    LDI R1,0x00 ; blocktris.c:882      LDI R1,0
.org 0x172E
    STXI [RP3+6],R0 ; blocktris.c:883      STXI [RP3+6],R0
.org 0x1731
    LDXI R0,[RP3+2] ; blocktris.c:884      LDXI R0,[RP3+2]
.org 0x1734
    LDI R1,0x00 ; blocktris.c:885      LDI R1,0
.org 0x1737
    OR R0,R1 ; blocktris.c:886      OR R0,R1
.org 0x1739
    BNE +22 ; blocktris.c:887      BNE L_86
.org 0x173B
    LDI16 RP0,0x000F ; blocktris.c:889      LDI16 RP0,0x000F
.org 0x173F
    LDI R1,0x00 ; blocktris.c:890      LDI R1,0
.org 0x1742
    STXI [RP3+5],R0 ; blocktris.c:891      STXI [RP3+5],R0
.org 0x1745
    LDI16 RP0,0x000F ; blocktris.c:892      LDI16 RP0,0x000F
.org 0x1749
    LDI R1,0x00 ; blocktris.c:893      LDI R1,0
.org 0x174C
    STXI [RP3+6],R0 ; blocktris.c:894      STXI [RP3+6],R0
.org 0x174F
    JR +80 ; blocktris.c:896      JR L_87
.org 0x1751
    LDXI R0,[RP3+2] ; blocktris.c:898      LDXI R0,[RP3+2]
.org 0x1754
    LDI R1,0x00 ; blocktris.c:899      LDI R1,0
.org 0x1757
    LDI16 RP1,0x0007 ; blocktris.c:900      LDI16 RP1,0x0007
.org 0x175B
    CMP16 RP0,RP1 ; blocktris.c:901      CMP16 RP0,RP1
.org 0x175D
    BNE +22 ; blocktris.c:902      BNE L_89
.org 0x175F
    LDI16 RP0,0x0001 ; blocktris.c:904      LDI16 RP0,0x0001
.org 0x1763
    LDI R1,0x00 ; blocktris.c:905      LDI R1,0
.org 0x1766
    STXI [RP3+5],R0 ; blocktris.c:906      STXI [RP3+5],R0
.org 0x1769
    LDI16 RP0,0x0001 ; blocktris.c:907      LDI16 RP0,0x0001
.org 0x176D
    LDI R1,0x00 ; blocktris.c:908      LDI R1,0
.org 0x1770
    STXI [RP3+6],R0 ; blocktris.c:909      STXI [RP3+6],R0
.org 0x1773
    JR +44 ; blocktris.c:911      JR L_90
.org 0x1775
    LDXI R0,[RP3+1] ; blocktris.c:913      LDXI R0,[RP3+1]
.org 0x1778
    LDI R1,0x00 ; blocktris.c:914      LDI R1,0
.org 0x177B
    OR R0,R1 ; blocktris.c:915      OR R0,R1
.org 0x177D
    BNE +10 ; blocktris.c:916      BNE L_93
.org 0x177F
    LDI16 RP0,0x000F ; blocktris.c:918      LDI16 RP0,0x000F
.org 0x1783
    LDI R1,0x00 ; blocktris.c:919      LDI R1,0
.org 0x1786
    STXI [RP3+5],R0 ; blocktris.c:920      STXI [RP3+5],R0
.org 0x1789
    LDXI R0,[RP3+1] ; blocktris.c:922      LDXI R0,[RP3+1]
.org 0x178C
    LDI R1,0x00 ; blocktris.c:923      LDI R1,0
.org 0x178F
    LDI16 RP1,0x0003 ; blocktris.c:924      LDI16 RP1,0x0003
.org 0x1793
    CMP16 RP0,RP1 ; blocktris.c:925      CMP16 RP0,RP1
.org 0x1795
    BNE +10 ; blocktris.c:926      BNE L_95
.org 0x1797
    LDI16 RP0,0x0001 ; blocktris.c:928      LDI16 RP0,0x0001
.org 0x179B
    LDI R1,0x00 ; blocktris.c:929      LDI R1,0
.org 0x179E
    STXI [RP3+6],R0 ; blocktris.c:930      STXI [RP3+6],R0
.org 0x17A1
    LDI16 RP0,0xF106 ; blocktris.c:937      LDI16 RP0,0xF106
.org 0x17A5
    PUSH16 RP0 ; blocktris.c:938      PUSH16 RP0
.org 0x17A7
    LDXI R0,[RP3+5] ; blocktris.c:939      LDXI R0,[RP3+5]
.org 0x17AA
    LDI R1,0x00 ; blocktris.c:940      LDI R1,0
.org 0x17AD
    LDI R2,0x04 ; blocktris.c:941      LDI R2,4
.org 0x17B0
    SHL R0 ; blocktris.c:943      SHL R0
.org 0x17B2
    RCL R1 ; blocktris.c:944      RCL R1
.org 0x17B4
    DEC R2 ; blocktris.c:945      DEC R2
.org 0x17B6
    BNE -8 ; blocktris.c:946      BNE L_97
.org 0x17B8
    LDXI R2,[RP3+6] ; blocktris.c:947      LDXI R2,[RP3+6]
.org 0x17BB
    LDI R3,0x00 ; blocktris.c:948      LDI R3,0
.org 0x17BE
    OR R0,R2 ; blocktris.c:949      OR R0,R2
.org 0x17C0
    OR R1,R3 ; blocktris.c:950      OR R1,R3
.org 0x17C2
    LDI R1,0x00 ; blocktris.c:951      LDI R1,0
.org 0x17C5
    LDI R1,0x00 ; blocktris.c:952      LDI R1,0
.org 0x17C8
    POP16 RP1 ; blocktris.c:953      POP16 RP1
.org 0x17CA
    STX [RP1],R0 ; blocktris.c:954      STX [RP1],R0
.org 0x17CC
    LDXI R0,[RP3+1] ; blocktris.c:957      LDXI R0,[RP3+1]
.org 0x17CF
    LDI R1,0x00 ; blocktris.c:958      LDI R1,0
.org 0x17D2
    INC16 RP0 ; blocktris.c:959      INC16 RP0
.org 0x17D4
    LDI R1,0x00 ; blocktris.c:960      LDI R1,0
.org 0x17D7
    STXI [RP3+1],R0 ; blocktris.c:961      STXI [RP3+1],R0
.org 0x17DA
    JMP 0x16E7 ; blocktris.c:962      JMP L_79
.org 0x17DD
    LDXI R0,[RP3+2] ; blocktris.c:966      LDXI R0,[RP3+2]
.org 0x17E0
    LDI R1,0x00 ; blocktris.c:967      LDI R1,0
.org 0x17E3
    INC16 RP0 ; blocktris.c:968      INC16 RP0
.org 0x17E5
    LDI R1,0x00 ; blocktris.c:969      LDI R1,0
.org 0x17E8
    STXI [RP3+2],R0 ; blocktris.c:970      STXI [RP3+2],R0
.org 0x17EB
    JMP 0x16CC ; blocktris.c:971      JMP L_75
.org 0x17EE
    LDXI R0,[RP3+0] ; blocktris.c:975      LDXI R0,[RP3+0]
.org 0x17F1
    LDI R1,0x00 ; blocktris.c:976      LDI R1,0
.org 0x17F4
    INC16 RP0 ; blocktris.c:977      INC16 RP0
.org 0x17F6
    LDI R1,0x00 ; blocktris.c:978      LDI R1,0
.org 0x17F9
    STXI [RP3+0],R0 ; blocktris.c:979      STXI [RP3+0],R0
.org 0x17FC
    JMP 0x16B1 ; blocktris.c:980      JMP L_71
.org 0x17FF
    LDI16 RP0,0x9A00 ; blocktris.c:983      LDI16 RP0,0x9A00
.org 0x1803
    PUSH16 RP0 ; blocktris.c:984      PUSH16 RP0
.org 0x1805
    CALL 0x1136 ; blocktris.c:985      CALL c_61646472657373
.org 0x1808
    ADJSP +2 ; blocktris.c:986      ADJSP +2
.org 0x180A
    LDI16 RP0,0x0000 ; blocktris.c:987      LDI16 RP0,0x0000
.org 0x180E
    STXI16 [RP3+7],RP0 ; blocktris.c:988      STXI16 [RP3+7],RP0
.org 0x1811
    LDI16 RP0,0x0000 ; blocktris.c:989      LDI16 RP0,0x0000
.org 0x1815
    LDI R1,0x00 ; blocktris.c:990      LDI R1,0
.org 0x1818
    STXI [RP3+0],R0 ; blocktris.c:991      STXI [RP3+0],R0
.org 0x181B
    LDXI R0,[RP3+0] ; blocktris.c:993      LDXI R0,[RP3+0]
.org 0x181E
    LDI R1,0x00 ; blocktris.c:994      LDI R1,0
.org 0x1821
    LDI16 RP1,0x0024 ; blocktris.c:995      LDI16 RP1,0x0024
.org 0x1825
    CMP16 RP0,RP1 ; blocktris.c:996      CMP16 RP0,RP1
.org 0x1827
    BLT +3 ; blocktris.c:997      BLT +3
.org 0x1829
    JMP 0x1954 ; blocktris.c:998      JMP L_101
.org 0x182C
    LDI16 RP0,0x0000 ; blocktris.c:999      LDI16 RP0,0x0000
.org 0x1830
    LDI R1,0x00 ; blocktris.c:1000      LDI R1,0
.org 0x1833
    STXI [RP3+2],R0 ; blocktris.c:1001      STXI [RP3+2],R0
.org 0x1836
    LDXI R0,[RP3+2] ; blocktris.c:1003      LDXI R0,[RP3+2]
.org 0x1839
    LDI R1,0x00 ; blocktris.c:1004      LDI R1,0
.org 0x183C
    LDI16 RP1,0x0008 ; blocktris.c:1005      LDI16 RP1,0x0008
.org 0x1840
    CMP16 RP0,RP1 ; blocktris.c:1006      CMP16 RP0,RP1
.org 0x1842
    BLT +3 ; blocktris.c:1007      BLT +3
.org 0x1844
    JMP 0x1943 ; blocktris.c:1008      JMP L_105
.org 0x1847
    LDI16 RP0,0x0000 ; blocktris.c:1009      LDI16 RP0,0x0000
.org 0x184B
    LDI R1,0x00 ; blocktris.c:1010      LDI R1,0
.org 0x184E
    STXI [RP3+4],R0 ; blocktris.c:1011      STXI [RP3+4],R0
.org 0x1851
    LDXI R0,[RP3+2] ; blocktris.c:1012      LDXI R0,[RP3+2]
.org 0x1854
    LDI R1,0x00 ; blocktris.c:1013      LDI R1,0
.org 0x1857
    LDI16 RP1,0x0007 ; blocktris.c:1014      LDI16 RP1,0x0007
.org 0x185B
    CMP16 RP0,RP1 ; blocktris.c:1015      CMP16 RP0,RP1
.org 0x185D
    BGE +35 ; blocktris.c:1016      BGE L_107
.org 0x185F
    LDI16 RP0,0x8048 ; blocktris.c:1018      LDI16 RP0,c_666F6E745F726F7773
.org 0x1863
    PUSH16 RP0 ; blocktris.c:1019      PUSH16 RP0
.org 0x1865
    LDXI16 RP0,[RP3+7] ; blocktris.c:1020      LDXI16 RP0,[RP3+7]
.org 0x1868
    MOV16 RP2,RP0 ; blocktris.c:1021      MOV16 RP2,RP0
.org 0x186A
    INC16 RP0 ; blocktris.c:1022      INC16 RP0
.org 0x186C
    STXI16 [RP3+7],RP0 ; blocktris.c:1023      STXI16 [RP3+7],RP0
.org 0x186F
    MOV16 RP0,RP2 ; blocktris.c:1024      MOV16 RP0,RP2
.org 0x1871
    MOV16 RP1,RP0 ; blocktris.c:1025      MOV16 RP1,RP0
.org 0x1873
    POP16 RP0 ; blocktris.c:1026      POP16 RP0
.org 0x1875
    ADD16 RP0,RP1 ; blocktris.c:1027      ADD16 RP0,RP1
.org 0x1877
    LDX R0,[RP0] ; blocktris.c:1028      LDX R0,[RP0]
.org 0x1879
    LDI R1,0x00 ; blocktris.c:1029      LDI R1,0
.org 0x187C
    LDI R1,0x00 ; blocktris.c:1030      LDI R1,0
.org 0x187F
    STXI [RP3+4],R0 ; blocktris.c:1031      STXI [RP3+4],R0
.org 0x1882
    LDXI R0,[RP3+4] ; blocktris.c:1033      LDXI R0,[RP3+4]
.org 0x1885
    LDI R1,0x00 ; blocktris.c:1034      LDI R1,0
.org 0x1888
    SHL R0 ; blocktris.c:1035      SHL R0
.org 0x188A
    RCL R1 ; blocktris.c:1036      RCL R1
.org 0x188C
    SHL R0 ; blocktris.c:1037      SHL R0
.org 0x188E
    RCL R1 ; blocktris.c:1038      RCL R1
.org 0x1890
    LDI R1,0x00 ; blocktris.c:1039      LDI R1,0
.org 0x1893
    LDI R1,0x00 ; blocktris.c:1040      LDI R1,0
.org 0x1896
    STXI [RP3+4],R0 ; blocktris.c:1041      STXI [RP3+4],R0
.org 0x1899
    LDI16 RP0,0x0000 ; blocktris.c:1042      LDI16 RP0,0x0000
.org 0x189D
    LDI R1,0x00 ; blocktris.c:1043      LDI R1,0
.org 0x18A0
    STXI [RP3+3],R0 ; blocktris.c:1044      STXI [RP3+3],R0
.org 0x18A3
    LDXI R0,[RP3+3] ; blocktris.c:1046      LDXI R0,[RP3+3]
.org 0x18A6
    LDI R1,0x00 ; blocktris.c:1047      LDI R1,0
.org 0x18A9
    LDI16 RP1,0x0004 ; blocktris.c:1048      LDI16 RP1,0x0004
.org 0x18AD
    CMP16 RP0,RP1 ; blocktris.c:1049      CMP16 RP0,RP1
.org 0x18AF
    BLT +3 ; blocktris.c:1050      BLT +3
.org 0x18B1
    JMP 0x1932 ; blocktris.c:1051      JMP L_112
.org 0x18B4
    LDI16 RP0,0x0000 ; blocktris.c:1052      LDI16 RP0,0x0000
.org 0x18B8
    LDI R1,0x00 ; blocktris.c:1053      LDI R1,0
.org 0x18BB
    STXI [RP3+5],R0 ; blocktris.c:1054      STXI [RP3+5],R0
.org 0x18BE
    LDXI R0,[RP3+4] ; blocktris.c:1055      LDXI R0,[RP3+4]
.org 0x18C1
    LDI R1,0x00 ; blocktris.c:1056      LDI R1,0
.org 0x18C4
    ANDI R0,0x80 ; blocktris.c:1057      ANDI R0,128
.org 0x18C7
    LDI R1,0x00 ; blocktris.c:1058      LDI R1,0
.org 0x18CA
    OR R0,R1 ; blocktris.c:1059      OR R0,R1
.org 0x18CC
    BEQ +10 ; blocktris.c:1060      BEQ L_114
.org 0x18CE
    LDI16 RP0,0x00F0 ; blocktris.c:1062      LDI16 RP0,0x00F0
.org 0x18D2
    LDI R1,0x00 ; blocktris.c:1063      LDI R1,0
.org 0x18D5
    STXI [RP3+5],R0 ; blocktris.c:1064      STXI [RP3+5],R0
.org 0x18D8
    LDXI R0,[RP3+4] ; blocktris.c:1066      LDXI R0,[RP3+4]
.org 0x18DB
    LDI R1,0x00 ; blocktris.c:1067      LDI R1,0
.org 0x18DE
    ANDI R0,0x40 ; blocktris.c:1068      ANDI R0,64
.org 0x18E1
    LDI R1,0x00 ; blocktris.c:1069      LDI R1,0
.org 0x18E4
    OR R0,R1 ; blocktris.c:1070      OR R0,R1
.org 0x18E6
    BEQ +15 ; blocktris.c:1071      BEQ L_116
.org 0x18E8
    LDXI R0,[RP3+5] ; blocktris.c:1073      LDXI R0,[RP3+5]
.org 0x18EB
    LDI R1,0x00 ; blocktris.c:1074      LDI R1,0
.org 0x18EE
    ORI R0,0x0F ; blocktris.c:1075      ORI R0,15
.org 0x18F1
    LDI R1,0x00 ; blocktris.c:1076      LDI R1,0
.org 0x18F4
    STXI [RP3+5],R0 ; blocktris.c:1077      STXI [RP3+5],R0
.org 0x18F7
    LDI16 RP0,0xF106 ; blocktris.c:1079      LDI16 RP0,0xF106
.org 0x18FB
    PUSH16 RP0 ; blocktris.c:1080      PUSH16 RP0
.org 0x18FD
    LDXI R0,[RP3+5] ; blocktris.c:1081      LDXI R0,[RP3+5]
.org 0x1900
    LDI R1,0x00 ; blocktris.c:1082      LDI R1,0
.org 0x1903
    LDI R1,0x00 ; blocktris.c:1083      LDI R1,0
.org 0x1906
    POP16 RP1 ; blocktris.c:1084      POP16 RP1
.org 0x1908
    STX [RP1],R0 ; blocktris.c:1085      STX [RP1],R0
.org 0x190A
    LDXI R0,[RP3+4] ; blocktris.c:1086      LDXI R0,[RP3+4]
.org 0x190D
    LDI R1,0x00 ; blocktris.c:1087      LDI R1,0
.org 0x1910
    SHL R0 ; blocktris.c:1088      SHL R0
.org 0x1912
    RCL R1 ; blocktris.c:1089      RCL R1
.org 0x1914
    SHL R0 ; blocktris.c:1090      SHL R0
.org 0x1916
    RCL R1 ; blocktris.c:1091      RCL R1
.org 0x1918
    LDI R1,0x00 ; blocktris.c:1092      LDI R1,0
.org 0x191B
    LDI R1,0x00 ; blocktris.c:1093      LDI R1,0
.org 0x191E
    STXI [RP3+4],R0 ; blocktris.c:1094      STXI [RP3+4],R0
.org 0x1921
    LDXI R0,[RP3+3] ; blocktris.c:1097      LDXI R0,[RP3+3]
.org 0x1924
    LDI R1,0x00 ; blocktris.c:1098      LDI R1,0
.org 0x1927
    INC16 RP0 ; blocktris.c:1099      INC16 RP0
.org 0x1929
    LDI R1,0x00 ; blocktris.c:1100      LDI R1,0
.org 0x192C
    STXI [RP3+3],R0 ; blocktris.c:1101      STXI [RP3+3],R0
.org 0x192F
    JMP 0x18A3 ; blocktris.c:1102      JMP L_110
.org 0x1932
    LDXI R0,[RP3+2] ; blocktris.c:1107      LDXI R0,[RP3+2]
.org 0x1935
    LDI R1,0x00 ; blocktris.c:1108      LDI R1,0
.org 0x1938
    INC16 RP0 ; blocktris.c:1109      INC16 RP0
.org 0x193A
    LDI R1,0x00 ; blocktris.c:1110      LDI R1,0
.org 0x193D
    STXI [RP3+2],R0 ; blocktris.c:1111      STXI [RP3+2],R0
.org 0x1940
    JMP 0x1836 ; blocktris.c:1112      JMP L_103
.org 0x1943
    LDXI R0,[RP3+0] ; blocktris.c:1116      LDXI R0,[RP3+0]
.org 0x1946
    LDI R1,0x00 ; blocktris.c:1117      LDI R1,0
.org 0x1949
    INC16 RP0 ; blocktris.c:1118      INC16 RP0
.org 0x194B
    LDI R1,0x00 ; blocktris.c:1119      LDI R1,0
.org 0x194E
    STXI [RP3+0],R0 ; blocktris.c:1120      STXI [RP3+0],R0
.org 0x1951
    JMP 0x181B ; blocktris.c:1121      JMP L_99
.org 0x1954
    LDI16 RP0,0x0000 ; blocktris.c:1125      LDI16 RP0,0
.org 0x1958
    LDI16 RP1,0x0009 ; blocktris.c:1127      LDI16 RP1,9
.org 0x195C
    ADD16 RP3,RP1 ; blocktris.c:1128      ADD16 RP3,RP1
.org 0x195E
    RET ; blocktris.c:1129      RET
.org 0x195F
    LDI16 RP1,0x000C ; blocktris.c:1133      LDI16 RP1,12
.org 0x1963
    SUB16 RP3,RP1 ; blocktris.c:1134      SUB16 RP3,RP1
.org 0x1965
    LDI16 RP1,0xA000 ; blocktris.c:1135      LDI16 RP1,0xA000
.org 0x1969
    CMP16 RP3,RP1 ; blocktris.c:1136      CMP16 RP3,RP1
.org 0x196B
    BHS +3 ; blocktris.c:1137      BHS +3
.org 0x196D
    JMP 0x3546 ; blocktris.c:1138      JMP __frame_fault
.org 0x1970
    LDS16 RP0,[SP+6] ; blocktris.c:1139      LDS16 RP0,[SP+6]
.org 0x1973
    STXI [RP3+0],R0 ; blocktris.c:1140      STXI [RP3+0],R0
.org 0x1976
    LDS16 RP0,[SP+4] ; blocktris.c:1141      LDS16 RP0,[SP+4]
.org 0x1979
    STXI [RP3+1],R0 ; blocktris.c:1142      STXI [RP3+1],R0
.org 0x197C
    LDS16 RP0,[SP+2] ; blocktris.c:1143      LDS16 RP0,[SP+2]
.org 0x197F
    STXI16 [RP3+2],RP0 ; blocktris.c:1144      STXI16 [RP3+2],RP0
.org 0x1982
    LDI16 RP0,0x0000 ; blocktris.c:1147      LDI16 RP0,0x0000
.org 0x1986
    LDI R1,0x00 ; blocktris.c:1148      LDI R1,0
.org 0x1989
    STXI [RP3+4],R0 ; blocktris.c:1149      STXI [RP3+4],R0
.org 0x198C
    LDXI R0,[RP3+4] ; blocktris.c:1151      LDXI R0,[RP3+4]
.org 0x198F
    LDI R1,0x00 ; blocktris.c:1152      LDI R1,0
.org 0x1992
    LDI16 RP1,0x0005 ; blocktris.c:1153      LDI16 RP1,0x0005
.org 0x1996
    CMP16 RP0,RP1 ; blocktris.c:1154      CMP16 RP0,RP1
.org 0x1998
    BGE +105 ; blocktris.c:1155      BGE L_125
.org 0x199A
    LDXI R0,[RP3+0] ; blocktris.c:1157      LDXI R0,[RP3+0]
.org 0x199D
    LDI R1,0x00 ; blocktris.c:1158      LDI R1,0
.org 0x19A0
    LDI16 RP1,0x0004 ; blocktris.c:1159      LDI16 RP1,0x0004
.org 0x19A4
    ADD16 RP0,RP1 ; blocktris.c:1160      ADD16 RP0,RP1
.org 0x19A6
    LDXI R2,[RP3+4] ; blocktris.c:1161      LDXI R2,[RP3+4]
.org 0x19A9
    LDI R3,0x00 ; blocktris.c:1162      LDI R3,0
.org 0x19AC
    SUB16 RP0,RP1 ; blocktris.c:1163      SUB16 RP0,RP1
.org 0x19AE
    LDI R1,0x00 ; blocktris.c:1164      LDI R1,0
.org 0x19B1
    LDI R1,0x00 ; blocktris.c:1165      LDI R1,0
.org 0x19B4
    PUSH16 RP0 ; blocktris.c:1166      PUSH16 RP0
.org 0x19B6
    LDXI R0,[RP3+1] ; blocktris.c:1167      LDXI R0,[RP3+1]
.org 0x19B9
    LDI R1,0x00 ; blocktris.c:1168      LDI R1,0
.org 0x19BC
    LDI R1,0x00 ; blocktris.c:1169      LDI R1,0
.org 0x19BF
    PUSH16 RP0 ; blocktris.c:1170      PUSH16 RP0
.org 0x19C1
    LDI16 RP0,0x003A ; blocktris.c:1171      LDI16 RP0,0x003A
.org 0x19C5
    PUSH16 RP0 ; blocktris.c:1172      PUSH16 RP0
.org 0x19C7
    LDXI16 RP0,[RP3+2] ; blocktris.c:1173      LDXI16 RP0,[RP3+2]
.org 0x19CA
    LDI16 RP1,0x000A ; blocktris.c:1174      LDI16 RP1,0x000A
.org 0x19CE
    CALL 0x3583 ; blocktris.c:1175      CALL __udiv
.org 0x19D1
    MOV16 RP0,RP2 ; blocktris.c:1176      MOV16 RP0,RP2
.org 0x19D3
    MOV16 RP1,RP0 ; blocktris.c:1177      MOV16 RP1,RP0
.org 0x19D5
    POP16 RP0 ; blocktris.c:1178      POP16 RP0
.org 0x19D7
    ADD16 RP0,RP1 ; blocktris.c:1179      ADD16 RP0,RP1
.org 0x19D9
    LDI R1,0x00 ; blocktris.c:1180      LDI R1,0
.org 0x19DC
    LDI R1,0x00 ; blocktris.c:1181      LDI R1,0
.org 0x19DF
    PUSH16 RP0 ; blocktris.c:1182      PUSH16 RP0
.org 0x19E1
    CALL 0x15B5 ; blocktris.c:1183      CALL c_707574
.org 0x19E4
    ADJSP +6 ; blocktris.c:1184      ADJSP +6
.org 0x19E6
    LDXI16 RP0,[RP3+2] ; blocktris.c:1185      LDXI16 RP0,[RP3+2]
.org 0x19E9
    LDI16 RP1,0x000A ; blocktris.c:1186      LDI16 RP1,0x000A
.org 0x19ED
    CALL 0x3583 ; blocktris.c:1187      CALL __udiv
.org 0x19F0
    STXI16 [RP3+2],RP0 ; blocktris.c:1188      STXI16 [RP3+2],RP0
.org 0x19F3
    LDXI R0,[RP3+4] ; blocktris.c:1191      LDXI R0,[RP3+4]
.org 0x19F6
    LDI R1,0x00 ; blocktris.c:1192      LDI R1,0
.org 0x19F9
    INC16 RP0 ; blocktris.c:1193      INC16 RP0
.org 0x19FB
    LDI R1,0x00 ; blocktris.c:1194      LDI R1,0
.org 0x19FE
    STXI [RP3+4],R0 ; blocktris.c:1195      STXI [RP3+4],R0
.org 0x1A01
    JR -119 ; blocktris.c:1196      JR L_123
.org 0x1A03
    LDI16 RP0,0x0000 ; blocktris.c:1200      LDI16 RP0,0
.org 0x1A07
    LDI16 RP1,0x000C ; blocktris.c:1202      LDI16 RP1,12
.org 0x1A0B
    ADD16 RP3,RP1 ; blocktris.c:1203      ADD16 RP3,RP1
.org 0x1A0D
    RET ; blocktris.c:1204      RET
.org 0x1A0E
    LDI16 RP1,0x0008 ; blocktris.c:1208      LDI16 RP1,8
.org 0x1A12
    SUB16 RP3,RP1 ; blocktris.c:1209      SUB16 RP3,RP1
.org 0x1A14
    LDI16 RP1,0xA000 ; blocktris.c:1210      LDI16 RP1,0xA000
.org 0x1A18
    CMP16 RP3,RP1 ; blocktris.c:1211      CMP16 RP3,RP1
.org 0x1A1A
    BHS +3 ; blocktris.c:1212      BHS +3
.org 0x1A1C
    JMP 0x3546 ; blocktris.c:1213      JMP __frame_fault
.org 0x1A1F
    LDI16 RP0,0x0000 ; blocktris.c:1216      LDI16 RP0,0x0000
.org 0x1A23
    LDI R1,0x00 ; blocktris.c:1217      LDI R1,0
.org 0x1A26
    STXI [RP3+0],R0 ; blocktris.c:1218      STXI [RP3+0],R0
.org 0x1A29
    LDXI R0,[RP3+0] ; blocktris.c:1220      LDXI R0,[RP3+0]
.org 0x1A2C
    LDI R1,0x00 ; blocktris.c:1221      LDI R1,0
.org 0x1A2F
    LDI16 RP1,0x0008 ; blocktris.c:1222      LDI16 RP1,0x0008
.org 0x1A33
    CMP16 RP0,RP1 ; blocktris.c:1223      CMP16 RP0,RP1
.org 0x1A35
    BGE +32 ; blocktris.c:1224      BGE L_134
.org 0x1A37
    LDXI R0,[RP3+0] ; blocktris.c:1226      LDXI R0,[RP3+0]
.org 0x1A3A
    LDI R1,0x00 ; blocktris.c:1227      LDI R1,0
.org 0x1A3D
    LDI R1,0x00 ; blocktris.c:1228      LDI R1,0
.org 0x1A40
    PUSH16 RP0 ; blocktris.c:1229      PUSH16 RP0
.org 0x1A42
    CALL 0x1485 ; blocktris.c:1230      CALL c_6B696C6C5F766F696365
.org 0x1A45
    ADJSP +2 ; blocktris.c:1231      ADJSP +2
.org 0x1A47
    LDXI R0,[RP3+0] ; blocktris.c:1233      LDXI R0,[RP3+0]
.org 0x1A4A
    LDI R1,0x00 ; blocktris.c:1234      LDI R1,0
.org 0x1A4D
    INC16 RP0 ; blocktris.c:1235      INC16 RP0
.org 0x1A4F
    LDI R1,0x00 ; blocktris.c:1236      LDI R1,0
.org 0x1A52
    STXI [RP3+0],R0 ; blocktris.c:1237      STXI [RP3+0],R0
.org 0x1A55
    JR -46 ; blocktris.c:1238      JR L_132
.org 0x1A57
    LDI16 RP0,0x0000 ; blocktris.c:1241      LDI16 RP0,0x0000
.org 0x1A5B
    LDI R1,0x00 ; blocktris.c:1242      LDI R1,0
.org 0x1A5E
    ST [0x84FA],R0 ; blocktris.c:1243      ST [c_6678+0],R0
.org 0x1A62
    LDI16 RP0,0x0000 ; blocktris.c:1245      LDI16 RP0,0
.org 0x1A66
    LDI16 RP1,0x0008 ; blocktris.c:1247      LDI16 RP1,8
.org 0x1A6A
    ADD16 RP3,RP1 ; blocktris.c:1248      ADD16 RP3,RP1
.org 0x1A6C
    RET ; blocktris.c:1249      RET
.org 0x1A6D
    LDI16 RP1,0x000A ; blocktris.c:1253      LDI16 RP1,10
.org 0x1A71
    SUB16 RP3,RP1 ; blocktris.c:1254      SUB16 RP3,RP1
.org 0x1A73
    LDI16 RP1,0xA000 ; blocktris.c:1255      LDI16 RP1,0xA000
.org 0x1A77
    CMP16 RP3,RP1 ; blocktris.c:1256      CMP16 RP3,RP1
.org 0x1A79
    BHS +3 ; blocktris.c:1257      BHS +3
.org 0x1A7B
    JMP 0x3546 ; blocktris.c:1258      JMP __frame_fault
.org 0x1A7E
    LDS16 RP0,[SP+2] ; blocktris.c:1259      LDS16 RP0,[SP+2]
.org 0x1A81
    STXI [RP3+0],R0 ; blocktris.c:1260      STXI [RP3+0],R0
.org 0x1A84
    LDXI R0,[RP3+0] ; blocktris.c:1262      LDXI R0,[RP3+0]
.org 0x1A87
    LDI R1,0x00 ; blocktris.c:1263      LDI R1,0
.org 0x1A8A
    LDI R1,0x00 ; blocktris.c:1264      LDI R1,0
.org 0x1A8D
    ST [0x84FB],R0 ; blocktris.c:1265      ST [c_66785F6B696E64+0],R0
.org 0x1A91
    LDI16 RP0,0x0005 ; blocktris.c:1266      LDI16 RP0,0x0005
.org 0x1A95
    LDI R1,0x00 ; blocktris.c:1267      LDI R1,0
.org 0x1A98
    ST [0x84FA],R0 ; blocktris.c:1268      ST [c_6678+0],R0
.org 0x1A9C
    LDI16 RP0,0x0003 ; blocktris.c:1269      LDI16 RP0,0x0003
.org 0x1AA0
    LDI R1,0x00 ; blocktris.c:1270      LDI R1,0
.org 0x1AA3
    PUSH16 RP0 ; blocktris.c:1271      PUSH16 RP0
.org 0x1AA5
    CALL 0x1485 ; blocktris.c:1272      CALL c_6B696C6C5F766F696365
.org 0x1AA8
    ADJSP +2 ; blocktris.c:1273      ADJSP +2
.org 0x1AAA
    LDI16 RP0,0x0003 ; blocktris.c:1274      LDI16 RP0,0x0003
.org 0x1AAE
    LDI R1,0x00 ; blocktris.c:1275      LDI R1,0
.org 0x1AB1
    PUSH16 RP0 ; blocktris.c:1276      PUSH16 RP0
.org 0x1AB3
    LDXI R0,[RP3+0] ; blocktris.c:1277      LDXI R0,[RP3+0]
.org 0x1AB6
    LDI R1,0x00 ; blocktris.c:1278      LDI R1,0
.org 0x1AB9
    LDI16 RP1,0x0003 ; blocktris.c:1279      LDI16 RP1,0x0003
.org 0x1ABD
    CMP16 RP0,RP1 ; blocktris.c:1280      CMP16 RP0,RP1
.org 0x1ABF
    BNE +6 ; blocktris.c:1281      BNE L_138
.org 0x1AC1
    LDI16 RP0,0x002B ; blocktris.c:1283      LDI16 RP0,0x002B
.org 0x1AC5
    JR +44 ; blocktris.c:1284      JR L_139
.org 0x1AC7
    LDXI R0,[RP3+0] ; blocktris.c:1286      LDXI R0,[RP3+0]
.org 0x1ACA
    LDI R1,0x00 ; blocktris.c:1287      LDI R1,0
.org 0x1ACD
    LDI16 RP1,0x0002 ; blocktris.c:1288      LDI16 RP1,0x0002
.org 0x1AD1
    CMP16 RP0,RP1 ; blocktris.c:1289      CMP16 RP0,RP1
.org 0x1AD3
    BNE +6 ; blocktris.c:1290      BNE L_140
.org 0x1AD5
    LDI16 RP0,0x0019 ; blocktris.c:1292      LDI16 RP0,0x0019
.org 0x1AD9
    JR +24 ; blocktris.c:1293      JR L_141
.org 0x1ADB
    LDXI R0,[RP3+0] ; blocktris.c:1295      LDXI R0,[RP3+0]
.org 0x1ADE
    LDI R1,0x00 ; blocktris.c:1296      LDI R1,0
.org 0x1AE1
    LDI16 RP1,0x0001 ; blocktris.c:1297      LDI16 RP1,0x0001
.org 0x1AE5
    CMP16 RP0,RP1 ; blocktris.c:1298      CMP16 RP0,RP1
.org 0x1AE7
    BNE +6 ; blocktris.c:1299      BNE L_142
.org 0x1AE9
    LDI16 RP0,0x0023 ; blocktris.c:1301      LDI16 RP0,0x0023
.org 0x1AED
    JR +4 ; blocktris.c:1302      JR L_143
.org 0x1AEF
    LDI16 RP0,0x0012 ; blocktris.c:1304      LDI16 RP0,0x0012
.org 0x1AF3
    LDI R1,0x00 ; blocktris.c:1308      LDI R1,0
.org 0x1AF6
    LDI R1,0x00 ; blocktris.c:1309      LDI R1,0
.org 0x1AF9
    PUSH16 RP0 ; blocktris.c:1310      PUSH16 RP0
.org 0x1AFB
    CALL 0x14CB ; blocktris.c:1311      CALL c_7468656D655F6E6F7465
.org 0x1AFE
    ADJSP +4 ; blocktris.c:1312      ADJSP +4
.org 0x1B00
    LDI16 RP0,0x0000 ; blocktris.c:1314      LDI16 RP0,0
.org 0x1B04
    LDI16 RP1,0x000A ; blocktris.c:1316      LDI16 RP1,10
.org 0x1B08
    ADD16 RP3,RP1 ; blocktris.c:1317      ADD16 RP3,RP1
.org 0x1B0A
    RET ; blocktris.c:1318      RET
.org 0x1B0B
    LDI16 RP1,0x000A ; blocktris.c:1322      LDI16 RP1,10
.org 0x1B0F
    SUB16 RP3,RP1 ; blocktris.c:1323      SUB16 RP3,RP1
.org 0x1B11
    LDI16 RP1,0xA000 ; blocktris.c:1324      LDI16 RP1,0xA000
.org 0x1B15
    CMP16 RP3,RP1 ; blocktris.c:1325      CMP16 RP3,RP1
.org 0x1B17
    BHS +3 ; blocktris.c:1326      BHS +3
.org 0x1B19
    JMP 0x3546 ; blocktris.c:1327      JMP __frame_fault
.org 0x1B1C
    LD R0,[0x84FA] ; blocktris.c:1329      LD R0,[c_6678]
.org 0x1B20
    LDI R1,0x00 ; blocktris.c:1330      LDI R1,0
.org 0x1B23
    OR R0,R1 ; blocktris.c:1331      OR R0,R1
.org 0x1B25
    BEQ +103 ; blocktris.c:1332      BEQ L_147
.org 0x1B27
    LD R0,[0x84FA] ; blocktris.c:1334      LD R0,[c_6678]
.org 0x1B2B
    LDI R1,0x00 ; blocktris.c:1335      LDI R1,0
.org 0x1B2E
    DEC16 RP0 ; blocktris.c:1336      DEC16 RP0
.org 0x1B30
    LDI R1,0x00 ; blocktris.c:1337      LDI R1,0
.org 0x1B33
    ST [0x84FA],R0 ; blocktris.c:1338      ST [c_6678+0],R0
.org 0x1B37
    LD R0,[0x84FA] ; blocktris.c:1339      LD R0,[c_6678]
.org 0x1B3B
    LDI R1,0x00 ; blocktris.c:1340      LDI R1,0
.org 0x1B3E
    OR R0,R1 ; blocktris.c:1341      OR R0,R1
.org 0x1B40
    LDI16 RP0,0x0000 ; blocktris.c:1342      LDI16 RP0,0
.org 0x1B44
    BNE +2 ; blocktris.c:1343      BNE +2
.org 0x1B46
    INC16 RP0 ; blocktris.c:1344      INC16 RP0
.org 0x1B48
    OR R0,R1 ; blocktris.c:1345      OR R0,R1
.org 0x1B4A
    BEQ +16 ; blocktris.c:1346      BEQ L_150
.org 0x1B4C
    LDI16 RP0,0x0003 ; blocktris.c:1348      LDI16 RP0,0x0003
.org 0x1B50
    LDI R1,0x00 ; blocktris.c:1349      LDI R1,0
.org 0x1B53
    PUSH16 RP0 ; blocktris.c:1350      PUSH16 RP0
.org 0x1B55
    CALL 0x1485 ; blocktris.c:1351      CALL c_6B696C6C5F766F696365
.org 0x1B58
    ADJSP +2 ; blocktris.c:1352      ADJSP +2
.org 0x1B5A
    JR +50 ; blocktris.c:1353      JR L_151
.org 0x1B5C
    LD R0,[0x84FB] ; blocktris.c:1355      LD R0,[c_66785F6B696E64]
.org 0x1B60
    LDI R1,0x00 ; blocktris.c:1356      LDI R1,0
.org 0x1B63
    LDI16 RP1,0x0003 ; blocktris.c:1357      LDI16 RP1,0x0003
.org 0x1B67
    CMP16 RP0,RP1 ; blocktris.c:1358      CMP16 RP0,RP1
.org 0x1B69
    BNE +35 ; blocktris.c:1359      BNE L_152
.org 0x1B6B
    LDI16 RP0,0x0003 ; blocktris.c:1361      LDI16 RP0,0x0003
.org 0x1B6F
    LDI R1,0x00 ; blocktris.c:1362      LDI R1,0
.org 0x1B72
    PUSH16 RP0 ; blocktris.c:1363      PUSH16 RP0
.org 0x1B74
    LDI16 RP0,0x002B ; blocktris.c:1364      LDI16 RP0,0x002B
.org 0x1B78
    LD R2,[0x84FA] ; blocktris.c:1365      LD R2,[c_6678]
.org 0x1B7C
    LDI R3,0x00 ; blocktris.c:1366      LDI R3,0
.org 0x1B7F
    SUB16 RP0,RP1 ; blocktris.c:1367      SUB16 RP0,RP1
.org 0x1B81
    LDI R1,0x00 ; blocktris.c:1368      LDI R1,0
.org 0x1B84
    LDI R1,0x00 ; blocktris.c:1369      LDI R1,0
.org 0x1B87
    PUSH16 RP0 ; blocktris.c:1370      PUSH16 RP0
.org 0x1B89
    CALL 0x14CB ; blocktris.c:1371      CALL c_7468656D655F6E6F7465
.org 0x1B8C
    ADJSP +4 ; blocktris.c:1372      ADJSP +4
.org 0x1B8E
    LD R0,[0x84F5] ; blocktris.c:1377      LD R0,[c_7374617465]
.org 0x1B92
    LDI R1,0x00 ; blocktris.c:1378      LDI R1,0
.org 0x1B95
    LDI16 RP1,0x0002 ; blocktris.c:1379      LDI16 RP1,0x0002
.org 0x1B99
    CMP16 RP0,RP1 ; blocktris.c:1380      CMP16 RP0,RP1
.org 0x1B9B
    BEQ +35 ; blocktris.c:1381      BEQ L_156
.org 0x1B9D
    LD R0,[0x84F5] ; blocktris.c:1383      LD R0,[c_7374617465]
.org 0x1BA1
    LDI R1,0x00 ; blocktris.c:1384      LDI R1,0
.org 0x1BA4
    LDI16 RP1,0x0003 ; blocktris.c:1385      LDI16 RP1,0x0003
.org 0x1BA8
    CMP16 RP0,RP1 ; blocktris.c:1386      CMP16 RP0,RP1
.org 0x1BAA
    LDI16 RP0,0x0001 ; blocktris.c:1387      LDI16 RP0,1
.org 0x1BAE
    BEQ +4 ; blocktris.c:1388      BEQ +4
.org 0x1BB0
    LDI16 RP0,0x0000 ; blocktris.c:1389      LDI16 RP0,0
.org 0x1BB4
    OR R0,R1 ; blocktris.c:1390      OR R0,R1
.org 0x1BB6
    LDI16 RP0,0x0000 ; blocktris.c:1391      LDI16 RP0,0
.org 0x1BBA
    BEQ +2 ; blocktris.c:1392      BEQ +2
.org 0x1BBC
    INC16 RP0 ; blocktris.c:1393      INC16 RP0
.org 0x1BBE
    JR +4 ; blocktris.c:1394      JR L_157
.org 0x1BC0
    LDI16 RP0,0x0001 ; blocktris.c:1396      LDI16 RP0,1
.org 0x1BC4
    OR R0,R1 ; blocktris.c:1398      OR R0,R1
.org 0x1BC6
    BEQ +7 ; blocktris.c:1399      BEQ L_154
.org 0x1BC8
    LDI16 RP0,0x0000 ; blocktris.c:1401      LDI16 RP0,0
.org 0x1BCC
    JMP 0x1C88 ; blocktris.c:1402      JMP L_144
.org 0x1BCF
    LD R0,[0x84FD] ; blocktris.c:1404      LD R0,[c_6D636C6F636B]
.org 0x1BD3
    LDI R1,0x00 ; blocktris.c:1405      LDI R1,0
.org 0x1BD6
    OR R0,R1 ; blocktris.c:1406      OR R0,R1
.org 0x1BD8
    BEQ +23 ; blocktris.c:1407      BEQ L_158
.org 0x1BDA
    LD R0,[0x84FD] ; blocktris.c:1409      LD R0,[c_6D636C6F636B]
.org 0x1BDE
    LDI R1,0x00 ; blocktris.c:1410      LDI R1,0
.org 0x1BE1
    DEC16 RP0 ; blocktris.c:1411      DEC16 RP0
.org 0x1BE3
    LDI R1,0x00 ; blocktris.c:1412      LDI R1,0
.org 0x1BE6
    ST [0x84FD],R0 ; blocktris.c:1413      ST [c_6D636C6F636B+0],R0
.org 0x1BEA
    LDI16 RP0,0x0000 ; blocktris.c:1414      LDI16 RP0,0
.org 0x1BEE
    JMP 0x1C88 ; blocktris.c:1415      JMP L_144
.org 0x1BF1
    LDI16 RP0,0x0006 ; blocktris.c:1418      LDI16 RP0,0x0006
.org 0x1BF5
    LDI R1,0x00 ; blocktris.c:1419      LDI R1,0
.org 0x1BF8
    ST [0x84FD],R0 ; blocktris.c:1420      ST [c_6D636C6F636B+0],R0
.org 0x1BFC
    LDI16 RP0,0x0000 ; blocktris.c:1421      LDI16 RP0,0x0000
.org 0x1C00
    LDI R1,0x00 ; blocktris.c:1422      LDI R1,0
.org 0x1C03
    PUSH16 RP0 ; blocktris.c:1423      PUSH16 RP0
.org 0x1C05
    LDI16 RP0,0x81DA ; blocktris.c:1424      LDI16 RP0,c_6C656164
.org 0x1C09
    LD R2,[0x84FC] ; blocktris.c:1425      LD R2,[c_73746570]
.org 0x1C0D
    LDI R3,0x00 ; blocktris.c:1426      LDI R3,0
.org 0x1C10
    ADD16 RP0,RP1 ; blocktris.c:1427      ADD16 RP0,RP1
.org 0x1C12
    LDX R0,[RP0] ; blocktris.c:1428      LDX R0,[RP0]
.org 0x1C14
    LDI R1,0x00 ; blocktris.c:1429      LDI R1,0
.org 0x1C17
    LDI R1,0x00 ; blocktris.c:1430      LDI R1,0
.org 0x1C1A
    PUSH16 RP0 ; blocktris.c:1431      PUSH16 RP0
.org 0x1C1C
    CALL 0x14CB ; blocktris.c:1432      CALL c_7468656D655F6E6F7465
.org 0x1C1F
    ADJSP +4 ; blocktris.c:1433      ADJSP +4
.org 0x1C21
    LDI16 RP0,0x0001 ; blocktris.c:1434      LDI16 RP0,0x0001
.org 0x1C25
    LDI R1,0x00 ; blocktris.c:1435      LDI R1,0
.org 0x1C28
    PUSH16 RP0 ; blocktris.c:1436      PUSH16 RP0
.org 0x1C2A
    LDI16 RP0,0x825A ; blocktris.c:1437      LDI16 RP0,c_62617373
.org 0x1C2E
    LD R2,[0x84FC] ; blocktris.c:1438      LD R2,[c_73746570]
.org 0x1C32
    LDI R3,0x00 ; blocktris.c:1439      LDI R3,0
.org 0x1C35
    ADD16 RP0,RP1 ; blocktris.c:1440      ADD16 RP0,RP1
.org 0x1C37
    LDX R0,[RP0] ; blocktris.c:1441      LDX R0,[RP0]
.org 0x1C39
    LDI R1,0x00 ; blocktris.c:1442      LDI R1,0
.org 0x1C3C
    LDI R1,0x00 ; blocktris.c:1443      LDI R1,0
.org 0x1C3F
    PUSH16 RP0 ; blocktris.c:1444      PUSH16 RP0
.org 0x1C41
    CALL 0x14CB ; blocktris.c:1445      CALL c_7468656D655F6E6F7465
.org 0x1C44
    ADJSP +4 ; blocktris.c:1446      ADJSP +4
.org 0x1C46
    LDI16 RP0,0x0002 ; blocktris.c:1447      LDI16 RP0,0x0002
.org 0x1C4A
    LDI R1,0x00 ; blocktris.c:1448      LDI R1,0
.org 0x1C4D
    PUSH16 RP0 ; blocktris.c:1449      PUSH16 RP0
.org 0x1C4F
    LDI16 RP0,0x82DA ; blocktris.c:1450      LDI16 RP0,c_617270
.org 0x1C53
    LD R2,[0x84FC] ; blocktris.c:1451      LD R2,[c_73746570]
.org 0x1C57
    LDI R3,0x00 ; blocktris.c:1452      LDI R3,0
.org 0x1C5A
    ADD16 RP0,RP1 ; blocktris.c:1453      ADD16 RP0,RP1
.org 0x1C5C
    LDX R0,[RP0] ; blocktris.c:1454      LDX R0,[RP0]
.org 0x1C5E
    LDI R1,0x00 ; blocktris.c:1455      LDI R1,0
.org 0x1C61
    LDI R1,0x00 ; blocktris.c:1456      LDI R1,0
.org 0x1C64
    PUSH16 RP0 ; blocktris.c:1457      PUSH16 RP0
.org 0x1C66
    CALL 0x14CB ; blocktris.c:1458      CALL c_7468656D655F6E6F7465
.org 0x1C69
    ADJSP +4 ; blocktris.c:1459      ADJSP +4
.org 0x1C6B
    LD R0,[0x84FC] ; blocktris.c:1460      LD R0,[c_73746570]
.org 0x1C6F
    LDI R1,0x00 ; blocktris.c:1461      LDI R1,0
.org 0x1C72
    INC16 RP0 ; blocktris.c:1462      INC16 RP0
.org 0x1C74
    ANDI R0,0x7F ; blocktris.c:1463      ANDI R0,127
.org 0x1C77
    LDI R1,0x00 ; blocktris.c:1464      LDI R1,0
.org 0x1C7A
    LDI R1,0x00 ; blocktris.c:1465      LDI R1,0
.org 0x1C7D
    LDI R1,0x00 ; blocktris.c:1466      LDI R1,0
.org 0x1C80
    ST [0x84FC],R0 ; blocktris.c:1467      ST [c_73746570+0],R0
.org 0x1C84
    LDI16 RP0,0x0000 ; blocktris.c:1469      LDI16 RP0,0
.org 0x1C88
    LDI16 RP1,0x000A ; blocktris.c:1471      LDI16 RP1,10
.org 0x1C8C
    ADD16 RP3,RP1 ; blocktris.c:1472      ADD16 RP3,RP1
.org 0x1C8E
    RET ; blocktris.c:1473      RET
.org 0x1C8F
    LDI16 RP1,0x0008 ; blocktris.c:1477      LDI16 RP1,8
.org 0x1C93
    SUB16 RP3,RP1 ; blocktris.c:1478      SUB16 RP3,RP1
.org 0x1C95
    LDI16 RP1,0xA000 ; blocktris.c:1479      LDI16 RP1,0xA000
.org 0x1C99
    CMP16 RP3,RP1 ; blocktris.c:1480      CMP16 RP3,RP1
.org 0x1C9B
    BHS +3 ; blocktris.c:1481      BHS +3
.org 0x1C9D
    JMP 0x3546 ; blocktris.c:1482      JMP __frame_fault
.org 0x1CA0
    LD R0,[0x84FE] ; blocktris.c:1484      LD R0,[c_73656564]
.org 0x1CA4
    LDI R1,0x00 ; blocktris.c:1485      LDI R1,0
.org 0x1CA7
    SAR R1 ; blocktris.c:1486      SAR R1
.org 0x1CA9
    RCR R0 ; blocktris.c:1487      RCR R0
.org 0x1CAB
    PUSH16 RP0 ; blocktris.c:1488      PUSH16 RP0
.org 0x1CAD
    LD R0,[0x84FE] ; blocktris.c:1489      LD R0,[c_73656564]
.org 0x1CB1
    LDI R1,0x00 ; blocktris.c:1490      LDI R1,0
.org 0x1CB4
    ANDI R0,0x01 ; blocktris.c:1491      ANDI R0,1
.org 0x1CB7
    LDI R1,0x00 ; blocktris.c:1492      LDI R1,0
.org 0x1CBA
    OR R0,R1 ; blocktris.c:1493      OR R0,R1
.org 0x1CBC
    BEQ +6 ; blocktris.c:1494      BEQ L_164
.org 0x1CBE
    LDI16 RP0,0x00B8 ; blocktris.c:1496      LDI16 RP0,0x00B8
.org 0x1CC2
    JR +4 ; blocktris.c:1497      JR L_165
.org 0x1CC4
    LDI16 RP0,0x0000 ; blocktris.c:1499      LDI16 RP0,0x0000
.org 0x1CC8
    MOV16 RP1,RP0 ; blocktris.c:1501      MOV16 RP1,RP0
.org 0x1CCA
    POP16 RP0 ; blocktris.c:1502      POP16 RP0
.org 0x1CCC
    XOR R0,R2 ; blocktris.c:1503      XOR R0,R2
.org 0x1CCE
    XOR R1,R3 ; blocktris.c:1504      XOR R1,R3
.org 0x1CD0
    LDI R1,0x00 ; blocktris.c:1505      LDI R1,0
.org 0x1CD3
    LDI R1,0x00 ; blocktris.c:1506      LDI R1,0
.org 0x1CD6
    ST [0x84FE],R0 ; blocktris.c:1507      ST [c_73656564+0],R0
.org 0x1CDA
    LD R0,[0x84FE] ; blocktris.c:1508      LD R0,[c_73656564]
.org 0x1CDE
    LDI R1,0x00 ; blocktris.c:1509      LDI R1,0
.org 0x1CE1
    LDI R1,0x00 ; blocktris.c:1510      LDI R1,0
.org 0x1CE4
    JR +4 ; blocktris.c:1511      JR L_161
.org 0x1CE6
    LDI16 RP0,0x0000 ; blocktris.c:1513      LDI16 RP0,0
.org 0x1CEA
    LDI16 RP1,0x0008 ; blocktris.c:1515      LDI16 RP1,8
.org 0x1CEE
    ADD16 RP3,RP1 ; blocktris.c:1516      ADD16 RP3,RP1
.org 0x1CF0
    RET ; blocktris.c:1517      RET
.org 0x1CF1
    LDI16 RP1,0x0008 ; blocktris.c:1521      LDI16 RP1,8
.org 0x1CF5
    SUB16 RP3,RP1 ; blocktris.c:1522      SUB16 RP3,RP1
.org 0x1CF7
    LDI16 RP1,0xA000 ; blocktris.c:1523      LDI16 RP1,0xA000
.org 0x1CFB
    CMP16 RP3,RP1 ; blocktris.c:1524      CMP16 RP3,RP1
.org 0x1CFD
    BHS +3 ; blocktris.c:1525      BHS +3
.org 0x1CFF
    JMP 0x3546 ; blocktris.c:1526      JMP __frame_fault
.org 0x1D02
    LD R0,[0x84F4] ; blocktris.c:1531      LD R0,[c_6261675F706F73]
.org 0x1D06
    LDI R1,0x00 ; blocktris.c:1532      LDI R1,0
.org 0x1D09
    LDI16 RP1,0x0007 ; blocktris.c:1533      LDI16 RP1,0x0007
.org 0x1D0D
    CMP16 RP0,RP1 ; blocktris.c:1534      CMP16 RP0,RP1
.org 0x1D0F
    BGE +3 ; blocktris.c:1535      BGE +3
.org 0x1D11
    JMP 0x1E05 ; blocktris.c:1536      JMP L_172
.org 0x1D14
    LDI16 RP0,0x0000 ; blocktris.c:1537      LDI16 RP0,0x0000
.org 0x1D18
    LDI R1,0x00 ; blocktris.c:1538      LDI R1,0
.org 0x1D1B
    STXI [RP3+0],R0 ; blocktris.c:1539      STXI [RP3+0],R0
.org 0x1D1E
    LDXI R0,[RP3+0] ; blocktris.c:1541      LDXI R0,[RP3+0]
.org 0x1D21
    LDI R1,0x00 ; blocktris.c:1542      LDI R1,0
.org 0x1D24
    LDI16 RP1,0x0007 ; blocktris.c:1543      LDI16 RP1,0x0007
.org 0x1D28
    CMP16 RP0,RP1 ; blocktris.c:1544      CMP16 RP0,RP1
.org 0x1D2A
    BGE +43 ; blocktris.c:1545      BGE L_178
.org 0x1D2C
    LDI16 RP0,0x84EA ; blocktris.c:1547      LDI16 RP0,c_626167
.org 0x1D30
    LDXI R2,[RP3+0] ; blocktris.c:1548      LDXI R2,[RP3+0]
.org 0x1D33
    LDI R3,0x00 ; blocktris.c:1549      LDI R3,0
.org 0x1D36
    ADD16 RP0,RP1 ; blocktris.c:1550      ADD16 RP0,RP1
.org 0x1D38
    PUSH16 RP0 ; blocktris.c:1551      PUSH16 RP0
.org 0x1D3A
    LDXI R0,[RP3+0] ; blocktris.c:1552      LDXI R0,[RP3+0]
.org 0x1D3D
    LDI R1,0x00 ; blocktris.c:1553      LDI R1,0
.org 0x1D40
    LDI R1,0x00 ; blocktris.c:1554      LDI R1,0
.org 0x1D43
    POP16 RP1 ; blocktris.c:1555      POP16 RP1
.org 0x1D45
    STX [RP1],R0 ; blocktris.c:1556      STX [RP1],R0
.org 0x1D47
    LDXI R0,[RP3+0] ; blocktris.c:1558      LDXI R0,[RP3+0]
.org 0x1D4A
    LDI R1,0x00 ; blocktris.c:1559      LDI R1,0
.org 0x1D4D
    INC16 RP0 ; blocktris.c:1560      INC16 RP0
.org 0x1D4F
    LDI R1,0x00 ; blocktris.c:1561      LDI R1,0
.org 0x1D52
    STXI [RP3+0],R0 ; blocktris.c:1562      STXI [RP3+0],R0
.org 0x1D55
    JR -57 ; blocktris.c:1563      JR L_176
.org 0x1D57
    LDI16 RP0,0x0006 ; blocktris.c:1566      LDI16 RP0,0x0006
.org 0x1D5B
    LDI R1,0x00 ; blocktris.c:1567      LDI R1,0
.org 0x1D5E
    STXI [RP3+0],R0 ; blocktris.c:1568      STXI [RP3+0],R0
.org 0x1D61
    LDXI R0,[RP3+0] ; blocktris.c:1570      LDXI R0,[RP3+0]
.org 0x1D64
    LDI R1,0x00 ; blocktris.c:1571      LDI R1,0
.org 0x1D67
    LDI16 RP1,0x0000 ; blocktris.c:1572      LDI16 RP1,0x0000
.org 0x1D6B
    CMP16 RP0,RP1 ; blocktris.c:1573      CMP16 RP0,RP1
.org 0x1D6D
    BGT +3 ; blocktris.c:1574      BGT +3
.org 0x1D6F
    JMP 0x1DFA ; blocktris.c:1575      JMP L_182
.org 0x1D72
    CALL 0x1C8F ; blocktris.c:1576      CALL c_72616E646F6D5F62797465
.org 0x1D75
    PUSH16 RP0 ; blocktris.c:1577      PUSH16 RP0
.org 0x1D77
    LDXI R0,[RP3+0] ; blocktris.c:1578      LDXI R0,[RP3+0]
.org 0x1D7A
    LDI R1,0x00 ; blocktris.c:1579      LDI R1,0
.org 0x1D7D
    INC16 RP0 ; blocktris.c:1580      INC16 RP0
.org 0x1D7F
    MOV16 RP1,RP0 ; blocktris.c:1581      MOV16 RP1,RP0
.org 0x1D81
    POP16 RP0 ; blocktris.c:1582      POP16 RP0
.org 0x1D83
    CALL 0x3562 ; blocktris.c:1583      CALL __sdiv
.org 0x1D86
    MOV16 RP0,RP2 ; blocktris.c:1584      MOV16 RP0,RP2
.org 0x1D88
    LDI R1,0x00 ; blocktris.c:1585      LDI R1,0
.org 0x1D8B
    LDI R1,0x00 ; blocktris.c:1586      LDI R1,0
.org 0x1D8E
    STXI [RP3+1],R0 ; blocktris.c:1587      STXI [RP3+1],R0
.org 0x1D91
    LDI16 RP0,0x84EA ; blocktris.c:1588      LDI16 RP0,c_626167
.org 0x1D95
    LDXI R2,[RP3+0] ; blocktris.c:1589      LDXI R2,[RP3+0]
.org 0x1D98
    LDI R3,0x00 ; blocktris.c:1590      LDI R3,0
.org 0x1D9B
    ADD16 RP0,RP1 ; blocktris.c:1591      ADD16 RP0,RP1
.org 0x1D9D
    LDX R0,[RP0] ; blocktris.c:1592      LDX R0,[RP0]
.org 0x1D9F
    LDI R1,0x00 ; blocktris.c:1593      LDI R1,0
.org 0x1DA2
    LDI R1,0x00 ; blocktris.c:1594      LDI R1,0
.org 0x1DA5
    STXI [RP3+2],R0 ; blocktris.c:1595      STXI [RP3+2],R0
.org 0x1DA8
    LDI16 RP0,0x84EA ; blocktris.c:1596      LDI16 RP0,c_626167
.org 0x1DAC
    LDXI R2,[RP3+0] ; blocktris.c:1597      LDXI R2,[RP3+0]
.org 0x1DAF
    LDI R3,0x00 ; blocktris.c:1598      LDI R3,0
.org 0x1DB2
    ADD16 RP0,RP1 ; blocktris.c:1599      ADD16 RP0,RP1
.org 0x1DB4
    PUSH16 RP0 ; blocktris.c:1600      PUSH16 RP0
.org 0x1DB6
    LDI16 RP0,0x84EA ; blocktris.c:1601      LDI16 RP0,c_626167
.org 0x1DBA
    LDXI R2,[RP3+1] ; blocktris.c:1602      LDXI R2,[RP3+1]
.org 0x1DBD
    LDI R3,0x00 ; blocktris.c:1603      LDI R3,0
.org 0x1DC0
    ADD16 RP0,RP1 ; blocktris.c:1604      ADD16 RP0,RP1
.org 0x1DC2
    LDX R0,[RP0] ; blocktris.c:1605      LDX R0,[RP0]
.org 0x1DC4
    LDI R1,0x00 ; blocktris.c:1606      LDI R1,0
.org 0x1DC7
    LDI R1,0x00 ; blocktris.c:1607      LDI R1,0
.org 0x1DCA
    POP16 RP1 ; blocktris.c:1608      POP16 RP1
.org 0x1DCC
    STX [RP1],R0 ; blocktris.c:1609      STX [RP1],R0
.org 0x1DCE
    LDI16 RP0,0x84EA ; blocktris.c:1610      LDI16 RP0,c_626167
.org 0x1DD2
    LDXI R2,[RP3+1] ; blocktris.c:1611      LDXI R2,[RP3+1]
.org 0x1DD5
    LDI R3,0x00 ; blocktris.c:1612      LDI R3,0
.org 0x1DD8
    ADD16 RP0,RP1 ; blocktris.c:1613      ADD16 RP0,RP1
.org 0x1DDA
    PUSH16 RP0 ; blocktris.c:1614      PUSH16 RP0
.org 0x1DDC
    LDXI R0,[RP3+2] ; blocktris.c:1615      LDXI R0,[RP3+2]
.org 0x1DDF
    LDI R1,0x00 ; blocktris.c:1616      LDI R1,0
.org 0x1DE2
    LDI R1,0x00 ; blocktris.c:1617      LDI R1,0
.org 0x1DE5
    POP16 RP1 ; blocktris.c:1618      POP16 RP1
.org 0x1DE7
    STX [RP1],R0 ; blocktris.c:1619      STX [RP1],R0
.org 0x1DE9
    LDXI R0,[RP3+0] ; blocktris.c:1622      LDXI R0,[RP3+0]
.org 0x1DEC
    LDI R1,0x00 ; blocktris.c:1623      LDI R1,0
.org 0x1DEF
    DEC16 RP0 ; blocktris.c:1624      DEC16 RP0
.org 0x1DF1
    LDI R1,0x00 ; blocktris.c:1625      LDI R1,0
.org 0x1DF4
    STXI [RP3+0],R0 ; blocktris.c:1626      STXI [RP3+0],R0
.org 0x1DF7
    JMP 0x1D61 ; blocktris.c:1627      JMP L_180
.org 0x1DFA
    LDI16 RP0,0x0000 ; blocktris.c:1630      LDI16 RP0,0x0000
.org 0x1DFE
    LDI R1,0x00 ; blocktris.c:1631      LDI R1,0
.org 0x1E01
    ST [0x84F4],R0 ; blocktris.c:1632      ST [c_6261675F706F73+0],R0
.org 0x1E05
    LDI16 RP0,0x84EA ; blocktris.c:1635      LDI16 RP0,c_626167
.org 0x1E09
    PUSH16 RP0 ; blocktris.c:1636      PUSH16 RP0
.org 0x1E0B
    LD R0,[0x84F4] ; blocktris.c:1637      LD R0,[c_6261675F706F73]
.org 0x1E0F
    LDI R1,0x00 ; blocktris.c:1638      LDI R1,0
.org 0x1E12
    MOV16 RP2,RP0 ; blocktris.c:1639      MOV16 RP2,RP0
.org 0x1E14
    INC16 RP0 ; blocktris.c:1640      INC16 RP0
.org 0x1E16
    LDI R1,0x00 ; blocktris.c:1641      LDI R1,0
.org 0x1E19
    ST [0x84F4],R0 ; blocktris.c:1642      ST [c_6261675F706F73+0],R0
.org 0x1E1D
    MOV16 RP0,RP2 ; blocktris.c:1643      MOV16 RP0,RP2
.org 0x1E1F
    MOV16 RP1,RP0 ; blocktris.c:1644      MOV16 RP1,RP0
.org 0x1E21
    POP16 RP0 ; blocktris.c:1645      POP16 RP0
.org 0x1E23
    ADD16 RP0,RP1 ; blocktris.c:1646      ADD16 RP0,RP1
.org 0x1E25
    LDX R0,[RP0] ; blocktris.c:1647      LDX R0,[RP0]
.org 0x1E27
    LDI R1,0x00 ; blocktris.c:1648      LDI R1,0
.org 0x1E2A
    LDI R1,0x00 ; blocktris.c:1649      LDI R1,0
.org 0x1E2D
    JR +4 ; blocktris.c:1650      JR L_166
.org 0x1E2F
    LDI16 RP0,0x0000 ; blocktris.c:1652      LDI16 RP0,0
.org 0x1E33
    LDI16 RP1,0x0008 ; blocktris.c:1654      LDI16 RP1,8
.org 0x1E37
    ADD16 RP3,RP1 ; blocktris.c:1655      ADD16 RP3,RP1
.org 0x1E39
    RET ; blocktris.c:1656      RET
.org 0x1E3A
    LDI16 RP1,0x0008 ; blocktris.c:1660      LDI16 RP1,8
.org 0x1E3E
    SUB16 RP3,RP1 ; blocktris.c:1661      SUB16 RP3,RP1
.org 0x1E40
    LDI16 RP1,0xA000 ; blocktris.c:1662      LDI16 RP1,0xA000
.org 0x1E44
    CMP16 RP3,RP1 ; blocktris.c:1663      CMP16 RP3,RP1
.org 0x1E46
    BHS +3 ; blocktris.c:1664      BHS +3
.org 0x1E48
    JMP 0x3546 ; blocktris.c:1665      JMP __frame_fault
.org 0x1E4B
    LDS16 RP0,[SP+8] ; blocktris.c:1666      LDS16 RP0,[SP+8]
.org 0x1E4E
    STXI [RP3+0],R0 ; blocktris.c:1667      STXI [RP3+0],R0
.org 0x1E51
    LDS16 RP0,[SP+6] ; blocktris.c:1668      LDS16 RP0,[SP+6]
.org 0x1E54
    STXI [RP3+1],R0 ; blocktris.c:1669      STXI [RP3+1],R0
.org 0x1E57
    LDS16 RP0,[SP+4] ; blocktris.c:1670      LDS16 RP0,[SP+4]
.org 0x1E5A
    STXI [RP3+2],R0 ; blocktris.c:1671      STXI [RP3+2],R0
.org 0x1E5D
    LDS16 RP0,[SP+2] ; blocktris.c:1672      LDS16 RP0,[SP+2]
.org 0x1E60
    STXI [RP3+3],R0 ; blocktris.c:1673      STXI [RP3+3],R0
.org 0x1E63
    LDI16 RP0,0x8010 ; blocktris.c:1675      LDI16 RP0,c_736861706573
.org 0x1E67
    PUSH16 RP0 ; blocktris.c:1676      PUSH16 RP0
.org 0x1E69
    LDXI R0,[RP3+0] ; blocktris.c:1677      LDXI R0,[RP3+0]
.org 0x1E6C
    LDI R1,0x00 ; blocktris.c:1678      LDI R1,0
.org 0x1E6F
    SHL R0 ; blocktris.c:1679      SHL R0
.org 0x1E71
    RCL R1 ; blocktris.c:1680      RCL R1
.org 0x1E73
    SHL R0 ; blocktris.c:1681      SHL R0
.org 0x1E75
    RCL R1 ; blocktris.c:1682      RCL R1
.org 0x1E77
    LDXI R2,[RP3+1] ; blocktris.c:1683      LDXI R2,[RP3+1]
.org 0x1E7A
    LDI R3,0x00 ; blocktris.c:1684      LDI R3,0
.org 0x1E7D
    ADD16 RP0,RP1 ; blocktris.c:1685      ADD16 RP0,RP1
.org 0x1E7F
    MOV16 RP1,RP0 ; blocktris.c:1686      MOV16 RP1,RP0
.org 0x1E81
    POP16 RP0 ; blocktris.c:1687      POP16 RP0
.org 0x1E83
    ADD16 RP1,RP1 ; blocktris.c:1688      ADD16 RP1,RP1
.org 0x1E85
    ADD16 RP0,RP1 ; blocktris.c:1689      ADD16 RP0,RP1
.org 0x1E87
    LDX16 RP0,[RP0] ; blocktris.c:1690      LDX16 RP0,[RP0]
.org 0x1E89
    PUSH16 RP0 ; blocktris.c:1691      PUSH16 RP0
.org 0x1E8B
    LDXI R0,[RP3+3] ; blocktris.c:1692      LDXI R0,[RP3+3]
.org 0x1E8E
    LDI R1,0x00 ; blocktris.c:1693      LDI R1,0
.org 0x1E91
    SHL R0 ; blocktris.c:1694      SHL R0
.org 0x1E93
    RCL R1 ; blocktris.c:1695      RCL R1
.org 0x1E95
    SHL R0 ; blocktris.c:1696      SHL R0
.org 0x1E97
    RCL R1 ; blocktris.c:1697      RCL R1
.org 0x1E99
    LDXI R2,[RP3+2] ; blocktris.c:1698      LDXI R2,[RP3+2]
.org 0x1E9C
    LDI R3,0x00 ; blocktris.c:1699      LDI R3,0
.org 0x1E9F
    ADD16 RP0,RP1 ; blocktris.c:1700      ADD16 RP0,RP1
.org 0x1EA1
    MOV16 RP1,RP0 ; blocktris.c:1701      MOV16 RP1,RP0
.org 0x1EA3
    POP16 RP0 ; blocktris.c:1702      POP16 RP0
.org 0x1EA5
    ANDI R2,0x0F ; blocktris.c:1703      ANDI R2,15
.org 0x1EA8
    BEQ +8 ; blocktris.c:1704      BEQ L_188
.org 0x1EAA
    SHR R1 ; blocktris.c:1706      SHR R1
.org 0x1EAC
    RCR R0 ; blocktris.c:1707      RCR R0
.org 0x1EAE
    DEC R2 ; blocktris.c:1708      DEC R2
.org 0x1EB0
    BNE -8 ; blocktris.c:1709      BNE L_187
.org 0x1EB2
    ANDI R0,0x01 ; blocktris.c:1711      ANDI R0,1
.org 0x1EB5
    LDI R1,0x00 ; blocktris.c:1712      LDI R1,0
.org 0x1EB8
    LDI R1,0x00 ; blocktris.c:1713      LDI R1,0
.org 0x1EBB
    LDI R1,0x00 ; blocktris.c:1714      LDI R1,0
.org 0x1EBE
    JR +4 ; blocktris.c:1715      JR L_184
.org 0x1EC0
    LDI16 RP0,0x0000 ; blocktris.c:1717      LDI16 RP0,0
.org 0x1EC4
    LDI16 RP1,0x0008 ; blocktris.c:1719      LDI16 RP1,8
.org 0x1EC8
    ADD16 RP3,RP1 ; blocktris.c:1720      ADD16 RP3,RP1
.org 0x1ECA
    RET ; blocktris.c:1721      RET
.org 0x1ECB
    LDI16 RP1,0x000E ; blocktris.c:1725      LDI16 RP1,14
.org 0x1ECF
    SUB16 RP3,RP1 ; blocktris.c:1726      SUB16 RP3,RP1
.org 0x1ED1
    LDI16 RP1,0xA000 ; blocktris.c:1727      LDI16 RP1,0xA000
.org 0x1ED5
    CMP16 RP3,RP1 ; blocktris.c:1728      CMP16 RP3,RP1
.org 0x1ED7
    BHS +3 ; blocktris.c:1729      BHS +3
.org 0x1ED9
    JMP 0x3546 ; blocktris.c:1730      JMP __frame_fault
.org 0x1EDC
    LDS16 RP0,[SP+6] ; blocktris.c:1731      LDS16 RP0,[SP+6]
.org 0x1EDF
    STXI16 [RP3+0],RP0 ; blocktris.c:1732      STXI16 [RP3+0],RP0
.org 0x1EE2
    LDS16 RP0,[SP+4] ; blocktris.c:1733      LDS16 RP0,[SP+4]
.org 0x1EE5
    STXI16 [RP3+2],RP0 ; blocktris.c:1734      STXI16 [RP3+2],RP0
.org 0x1EE8
    LDS16 RP0,[SP+2] ; blocktris.c:1735      LDS16 RP0,[SP+2]
.org 0x1EEB
    STXI [RP3+4],R0 ; blocktris.c:1736      STXI [RP3+4],R0
.org 0x1EEE
    LDI16 RP0,0x0000 ; blocktris.c:1742      LDI16 RP0,0x0000
.org 0x1EF2
    LDI R1,0x00 ; blocktris.c:1743      LDI R1,0
.org 0x1EF5
    STXI [RP3+6],R0 ; blocktris.c:1744      STXI [RP3+6],R0
.org 0x1EF8
    LDXI R0,[RP3+6] ; blocktris.c:1746      LDXI R0,[RP3+6]
.org 0x1EFB
    LDI R1,0x00 ; blocktris.c:1747      LDI R1,0
.org 0x1EFE
    LDI16 RP1,0x0004 ; blocktris.c:1748      LDI16 RP1,0x0004
.org 0x1F02
    CMP16 RP0,RP1 ; blocktris.c:1749      CMP16 RP0,RP1
.org 0x1F04
    BLT +3 ; blocktris.c:1750      BLT +3
.org 0x1F06
    JMP 0x2046 ; blocktris.c:1751      JMP L_199
.org 0x1F09
    LDI16 RP0,0x0000 ; blocktris.c:1752      LDI16 RP0,0x0000
.org 0x1F0D
    LDI R1,0x00 ; blocktris.c:1753      LDI R1,0
.org 0x1F10
    STXI [RP3+5],R0 ; blocktris.c:1754      STXI [RP3+5],R0
.org 0x1F13
    LDXI R0,[RP3+5] ; blocktris.c:1756      LDXI R0,[RP3+5]
.org 0x1F16
    LDI R1,0x00 ; blocktris.c:1757      LDI R1,0
.org 0x1F19
    LDI16 RP1,0x0004 ; blocktris.c:1758      LDI16 RP1,0x0004
.org 0x1F1D
    CMP16 RP0,RP1 ; blocktris.c:1759      CMP16 RP0,RP1
.org 0x1F1F
    BLT +3 ; blocktris.c:1760      BLT +3
.org 0x1F21
    JMP 0x2035 ; blocktris.c:1761      JMP L_203
.org 0x1F24
    LD R0,[0x84F1] ; blocktris.c:1762      LD R0,[c_6B696E64]
.org 0x1F28
    LDI R1,0x00 ; blocktris.c:1763      LDI R1,0
.org 0x1F2B
    LDI R1,0x00 ; blocktris.c:1764      LDI R1,0
.org 0x1F2E
    PUSH16 RP0 ; blocktris.c:1765      PUSH16 RP0
.org 0x1F30
    LDXI R0,[RP3+4] ; blocktris.c:1766      LDXI R0,[RP3+4]
.org 0x1F33
    LDI R1,0x00 ; blocktris.c:1767      LDI R1,0
.org 0x1F36
    LDI R1,0x00 ; blocktris.c:1768      LDI R1,0
.org 0x1F39
    PUSH16 RP0 ; blocktris.c:1769      PUSH16 RP0
.org 0x1F3B
    LDXI R0,[RP3+5] ; blocktris.c:1770      LDXI R0,[RP3+5]
.org 0x1F3E
    LDI R1,0x00 ; blocktris.c:1771      LDI R1,0
.org 0x1F41
    LDI R1,0x00 ; blocktris.c:1772      LDI R1,0
.org 0x1F44
    PUSH16 RP0 ; blocktris.c:1773      PUSH16 RP0
.org 0x1F46
    LDXI R0,[RP3+6] ; blocktris.c:1774      LDXI R0,[RP3+6]
.org 0x1F49
    LDI R1,0x00 ; blocktris.c:1775      LDI R1,0
.org 0x1F4C
    LDI R1,0x00 ; blocktris.c:1776      LDI R1,0
.org 0x1F4F
    PUSH16 RP0 ; blocktris.c:1777      PUSH16 RP0
.org 0x1F51
    CALL 0x1E3A ; blocktris.c:1778      CALL c_6269745F6174
.org 0x1F54
    ADJSP +8 ; blocktris.c:1779      ADJSP +8
.org 0x1F56
    OR R0,R1 ; blocktris.c:1780      OR R0,R1
.org 0x1F58
    BNE +3 ; blocktris.c:1781      BNE +3
.org 0x1F5A
    JMP 0x2024 ; blocktris.c:1782      JMP L_204
.org 0x1F5D
    LDXI16 RP0,[RP3+0] ; blocktris.c:1783      LDXI16 RP0,[RP3+0]
.org 0x1F60
    LDXI R2,[RP3+5] ; blocktris.c:1784      LDXI R2,[RP3+5]
.org 0x1F63
    LDI R3,0x00 ; blocktris.c:1785      LDI R3,0
.org 0x1F66
    ADD16 RP0,RP1 ; blocktris.c:1786      ADD16 RP0,RP1
.org 0x1F68
    STXI16 [RP3+7],RP0 ; blocktris.c:1787      STXI16 [RP3+7],RP0
.org 0x1F6B
    LDXI16 RP0,[RP3+2] ; blocktris.c:1788      LDXI16 RP0,[RP3+2]
.org 0x1F6E
    LDXI R2,[RP3+6] ; blocktris.c:1789      LDXI R2,[RP3+6]
.org 0x1F71
    LDI R3,0x00 ; blocktris.c:1790      LDI R3,0
.org 0x1F74
    ADD16 RP0,RP1 ; blocktris.c:1791      ADD16 RP0,RP1
.org 0x1F76
    STXI16 [RP3+9],RP0 ; blocktris.c:1792      STXI16 [RP3+9],RP0
.org 0x1F79
    LDXI16 RP0,[RP3+7] ; blocktris.c:1793      LDXI16 RP0,[RP3+7]
.org 0x1F7C
    LDI16 RP1,0x0000 ; blocktris.c:1794      LDI16 RP1,0x0000
.org 0x1F80
    CMP16 RP0,RP1 ; blocktris.c:1795      CMP16 RP0,RP1
.org 0x1F82
    BLT +31 ; blocktris.c:1796      BLT L_211
.org 0x1F84
    LDXI16 RP0,[RP3+7] ; blocktris.c:1798      LDXI16 RP0,[RP3+7]
.org 0x1F87
    LDI16 RP1,0x000A ; blocktris.c:1799      LDI16 RP1,0x000A
.org 0x1F8B
    CMP16 RP0,RP1 ; blocktris.c:1800      CMP16 RP0,RP1
.org 0x1F8D
    LDI16 RP0,0x0001 ; blocktris.c:1801      LDI16 RP0,1
.org 0x1F91
    BGE +4 ; blocktris.c:1802      BGE +4
.org 0x1F93
    LDI16 RP0,0x0000 ; blocktris.c:1803      LDI16 RP0,0
.org 0x1F97
    OR R0,R1 ; blocktris.c:1804      OR R0,R1
.org 0x1F99
    LDI16 RP0,0x0000 ; blocktris.c:1805      LDI16 RP0,0
.org 0x1F9D
    BEQ +2 ; blocktris.c:1806      BEQ +2
.org 0x1F9F
    INC16 RP0 ; blocktris.c:1807      INC16 RP0
.org 0x1FA1
    JR +4 ; blocktris.c:1808      JR L_212
.org 0x1FA3
    LDI16 RP0,0x0001 ; blocktris.c:1810      LDI16 RP0,1
.org 0x1FA7
    OR R0,R1 ; blocktris.c:1812      OR R0,R1
.org 0x1FA9
    BNE +31 ; blocktris.c:1813      BNE L_209
.org 0x1FAB
    LDXI16 RP0,[RP3+9] ; blocktris.c:1815      LDXI16 RP0,[RP3+9]
.org 0x1FAE
    LDI16 RP1,0x0014 ; blocktris.c:1816      LDI16 RP1,0x0014
.org 0x1FB2
    CMP16 RP0,RP1 ; blocktris.c:1817      CMP16 RP0,RP1
.org 0x1FB4
    LDI16 RP0,0x0001 ; blocktris.c:1818      LDI16 RP0,1
.org 0x1FB8
    BGE +4 ; blocktris.c:1819      BGE +4
.org 0x1FBA
    LDI16 RP0,0x0000 ; blocktris.c:1820      LDI16 RP0,0
.org 0x1FBE
    OR R0,R1 ; blocktris.c:1821      OR R0,R1
.org 0x1FC0
    LDI16 RP0,0x0000 ; blocktris.c:1822      LDI16 RP0,0
.org 0x1FC4
    BEQ +2 ; blocktris.c:1823      BEQ +2
.org 0x1FC6
    INC16 RP0 ; blocktris.c:1824      INC16 RP0
.org 0x1FC8
    JR +4 ; blocktris.c:1825      JR L_210
.org 0x1FCA
    LDI16 RP0,0x0001 ; blocktris.c:1827      LDI16 RP0,1
.org 0x1FCE
    OR R0,R1 ; blocktris.c:1829      OR R0,R1
.org 0x1FD0
    BEQ +10 ; blocktris.c:1830      BEQ L_207
.org 0x1FD2
    LDI16 RP0,0x0000 ; blocktris.c:1832      LDI16 RP0,0x0000
.org 0x1FD6
    LDI R1,0x00 ; blocktris.c:1833      LDI R1,0
.org 0x1FD9
    JMP 0x2053 ; blocktris.c:1834      JMP L_189
.org 0x1FDC
    LDXI16 RP0,[RP3+9] ; blocktris.c:1836      LDXI16 RP0,[RP3+9]
.org 0x1FDF
    LDI16 RP1,0x0000 ; blocktris.c:1837      LDI16 RP1,0x0000
.org 0x1FE3
    CMP16 RP0,RP1 ; blocktris.c:1838      CMP16 RP0,RP1
.org 0x1FE5
    BLT +44 ; blocktris.c:1839      BLT L_215
.org 0x1FE7
    LDI16 RP0,0x835A ; blocktris.c:1841      LDI16 RP0,c_626F617264
.org 0x1FEB
    PUSH16 RP0 ; blocktris.c:1842      PUSH16 RP0
.org 0x1FED
    LDXI16 RP0,[RP3+9] ; blocktris.c:1843      LDXI16 RP0,[RP3+9]
.org 0x1FF0
    LDI16 RP1,0x000A ; blocktris.c:1844      LDI16 RP1,0x000A
.org 0x1FF4
    CALL 0x3549 ; blocktris.c:1845      CALL __mul
.org 0x1FF7
    LDXI16 RP1,[RP3+7] ; blocktris.c:1846      LDXI16 RP1,[RP3+7]
.org 0x1FFA
    ADD16 RP0,RP1 ; blocktris.c:1847      ADD16 RP0,RP1
.org 0x1FFC
    MOV16 RP1,RP0 ; blocktris.c:1848      MOV16 RP1,RP0
.org 0x1FFE
    POP16 RP0 ; blocktris.c:1849      POP16 RP0
.org 0x2000
    ADD16 RP0,RP1 ; blocktris.c:1850      ADD16 RP0,RP1
.org 0x2002
    LDX R0,[RP0] ; blocktris.c:1851      LDX R0,[RP0]
.org 0x2004
    LDI R1,0x00 ; blocktris.c:1852      LDI R1,0
.org 0x2007
    OR R0,R1 ; blocktris.c:1853      OR R0,R1
.org 0x2009
    LDI16 RP0,0x0000 ; blocktris.c:1854      LDI16 RP0,0
.org 0x200D
    BEQ +2 ; blocktris.c:1855      BEQ +2
.org 0x200F
    INC16 RP0 ; blocktris.c:1856      INC16 RP0
.org 0x2011
    JR +4 ; blocktris.c:1857      JR L_216
.org 0x2013
    LDI16 RP0,0x0000 ; blocktris.c:1859      LDI16 RP0,0
.org 0x2017
    OR R0,R1 ; blocktris.c:1861      OR R0,R1
.org 0x2019
    BEQ +9 ; blocktris.c:1862      BEQ L_213
.org 0x201B
    LDI16 RP0,0x0000 ; blocktris.c:1864      LDI16 RP0,0x0000
.org 0x201F
    LDI R1,0x00 ; blocktris.c:1865      LDI R1,0
.org 0x2022
    JR +47 ; blocktris.c:1866      JR L_189
.org 0x2024
    LDXI R0,[RP3+5] ; blocktris.c:1871      LDXI R0,[RP3+5]
.org 0x2027
    LDI R1,0x00 ; blocktris.c:1872      LDI R1,0
.org 0x202A
    INC16 RP0 ; blocktris.c:1873      INC16 RP0
.org 0x202C
    LDI R1,0x00 ; blocktris.c:1874      LDI R1,0
.org 0x202F
    STXI [RP3+5],R0 ; blocktris.c:1875      STXI [RP3+5],R0
.org 0x2032
    JMP 0x1F13 ; blocktris.c:1876      JMP L_201
.org 0x2035
    LDXI R0,[RP3+6] ; blocktris.c:1880      LDXI R0,[RP3+6]
.org 0x2038
    LDI R1,0x00 ; blocktris.c:1881      LDI R1,0
.org 0x203B
    INC16 RP0 ; blocktris.c:1882      INC16 RP0
.org 0x203D
    LDI R1,0x00 ; blocktris.c:1883      LDI R1,0
.org 0x2040
    STXI [RP3+6],R0 ; blocktris.c:1884      STXI [RP3+6],R0
.org 0x2043
    JMP 0x1EF8 ; blocktris.c:1885      JMP L_197
.org 0x2046
    LDI16 RP0,0x0001 ; blocktris.c:1888      LDI16 RP0,0x0001
.org 0x204A
    LDI R1,0x00 ; blocktris.c:1889      LDI R1,0
.org 0x204D
    JR +4 ; blocktris.c:1890      JR L_189
.org 0x204F
    LDI16 RP0,0x0000 ; blocktris.c:1892      LDI16 RP0,0
.org 0x2053
    LDI16 RP1,0x000E ; blocktris.c:1894      LDI16 RP1,14
.org 0x2057
    ADD16 RP3,RP1 ; blocktris.c:1895      ADD16 RP3,RP1
.org 0x2059
    RET ; blocktris.c:1896      RET
.org 0x205A
    LDI16 RP1,0x000C ; blocktris.c:1900      LDI16 RP1,12
.org 0x205E
    SUB16 RP3,RP1 ; blocktris.c:1901      SUB16 RP3,RP1
.org 0x2060
    LDI16 RP1,0xA000 ; blocktris.c:1902      LDI16 RP1,0xA000
.org 0x2064
    CMP16 RP3,RP1 ; blocktris.c:1903      CMP16 RP3,RP1
.org 0x2066
    BHS +3 ; blocktris.c:1904      BHS +3
.org 0x2068
    JMP 0x3546 ; blocktris.c:1905      JMP __frame_fault
.org 0x206B
    LDI16 RP0,0x0017 ; blocktris.c:1907      LDI16 RP0,0x0017
.org 0x206F
    LDI R1,0x00 ; blocktris.c:1908      LDI R1,0
.org 0x2072
    PUSH16 RP0 ; blocktris.c:1909      PUSH16 RP0
.org 0x2074
    LDI16 RP0,0x0005 ; blocktris.c:1910      LDI16 RP0,0x0005
.org 0x2078
    LDI R1,0x00 ; blocktris.c:1911      LDI R1,0
.org 0x207B
    PUSH16 RP0 ; blocktris.c:1912      PUSH16 RP0
.org 0x207D
    LD16 RP0,[0x84FF] ; blocktris.c:1913      LD16 RP0,[c_73636F7265]
.org 0x2081
    PUSH16 RP0 ; blocktris.c:1914      PUSH16 RP0
.org 0x2083
    CALL 0x195F ; blocktris.c:1915      CALL c_6E756D626572
.org 0x2086
    ADJSP +6 ; blocktris.c:1916      ADJSP +6
.org 0x2088
    LDI16 RP0,0x0017 ; blocktris.c:1917      LDI16 RP0,0x0017
.org 0x208C
    LDI R1,0x00 ; blocktris.c:1918      LDI R1,0
.org 0x208F
    PUSH16 RP0 ; blocktris.c:1919      PUSH16 RP0
.org 0x2091
    LDI16 RP0,0x0009 ; blocktris.c:1920      LDI16 RP0,0x0009
.org 0x2095
    LDI R1,0x00 ; blocktris.c:1921      LDI R1,0
.org 0x2098
    PUSH16 RP0 ; blocktris.c:1922      PUSH16 RP0
.org 0x209A
    LD16 RP0,[0x8501] ; blocktris.c:1923      LD16 RP0,[c_6C696E6573]
.org 0x209E
    PUSH16 RP0 ; blocktris.c:1924      PUSH16 RP0
.org 0x20A0
    CALL 0x195F ; blocktris.c:1925      CALL c_6E756D626572
.org 0x20A3
    ADJSP +6 ; blocktris.c:1926      ADJSP +6
.org 0x20A5
    LDI16 RP0,0x0017 ; blocktris.c:1927      LDI16 RP0,0x0017
.org 0x20A9
    LDI R1,0x00 ; blocktris.c:1928      LDI R1,0
.org 0x20AC
    PUSH16 RP0 ; blocktris.c:1929      PUSH16 RP0
.org 0x20AE
    LDI16 RP0,0x000D ; blocktris.c:1930      LDI16 RP0,0x000D
.org 0x20B2
    LDI R1,0x00 ; blocktris.c:1931      LDI R1,0
.org 0x20B5
    PUSH16 RP0 ; blocktris.c:1932      PUSH16 RP0
.org 0x20B7
    LD R0,[0x84F6] ; blocktris.c:1933      LD R0,[c_6C6576656C]
.org 0x20BB
    LDI R1,0x00 ; blocktris.c:1934      LDI R1,0
.org 0x20BE
    PUSH16 RP0 ; blocktris.c:1935      PUSH16 RP0
.org 0x20C0
    CALL 0x195F ; blocktris.c:1936      CALL c_6E756D626572
.org 0x20C3
    ADJSP +6 ; blocktris.c:1937      ADJSP +6
.org 0x20C5
    LDI16 RP0,0x0017 ; blocktris.c:1938      LDI16 RP0,0x0017
.org 0x20C9
    LDI R1,0x00 ; blocktris.c:1939      LDI R1,0
.org 0x20CC
    PUSH16 RP0 ; blocktris.c:1940      PUSH16 RP0
.org 0x20CE
    LDI16 RP0,0x0011 ; blocktris.c:1941      LDI16 RP0,0x0011
.org 0x20D2
    LDI R1,0x00 ; blocktris.c:1942      LDI R1,0
.org 0x20D5
    PUSH16 RP0 ; blocktris.c:1943      PUSH16 RP0
.org 0x20D7
    LD16 RP0,[0x8503] ; blocktris.c:1944      LD16 RP0,[c_62657374]
.org 0x20DB
    PUSH16 RP0 ; blocktris.c:1945      PUSH16 RP0
.org 0x20DD
    CALL 0x195F ; blocktris.c:1946      CALL c_6E756D626572
.org 0x20E0
    ADJSP +6 ; blocktris.c:1947      ADJSP +6
.org 0x20E2
    LDI16 RP0,0x0000 ; blocktris.c:1949      LDI16 RP0,0
.org 0x20E6
    LDI16 RP1,0x000C ; blocktris.c:1951      LDI16 RP1,12
.org 0x20EA
    ADD16 RP3,RP1 ; blocktris.c:1952      ADD16 RP3,RP1
.org 0x20EC
    RET ; blocktris.c:1953      RET
.org 0x20ED
    LDI16 RP1,0x0012 ; blocktris.c:1957      LDI16 RP1,18
.org 0x20F1
    SUB16 RP3,RP1 ; blocktris.c:1958      SUB16 RP3,RP1
.org 0x20F3
    LDI16 RP1,0xA000 ; blocktris.c:1959      LDI16 RP1,0xA000
.org 0x20F7
    CMP16 RP3,RP1 ; blocktris.c:1960      CMP16 RP3,RP1
.org 0x20F9
    BHS +3 ; blocktris.c:1961      BHS +3
.org 0x20FB
    JMP 0x3546 ; blocktris.c:1962      JMP __frame_fault
.org 0x20FE
    LDI16 RP0,0x0000 ; blocktris.c:1966      LDI16 RP0,0x0000
.org 0x2102
    LDI R1,0x00 ; blocktris.c:1967      LDI R1,0
.org 0x2105
    STXI [RP3+1],R0 ; blocktris.c:1968      STXI [RP3+1],R0
.org 0x2108
    LDXI R0,[RP3+1] ; blocktris.c:1970      LDXI R0,[RP3+1]
.org 0x210B
    LDI R1,0x00 ; blocktris.c:1971      LDI R1,0
.org 0x210E
    LDI16 RP1,0x0004 ; blocktris.c:1972      LDI16 RP1,0x0004
.org 0x2112
    CMP16 RP0,RP1 ; blocktris.c:1973      CMP16 RP0,RP1
.org 0x2114
    BLT +3 ; blocktris.c:1974      BLT +3
.org 0x2116
    JMP 0x21D0 ; blocktris.c:1975      JMP L_228
.org 0x2119
    LDI16 RP0,0x0000 ; blocktris.c:1976      LDI16 RP0,0x0000
.org 0x211D
    LDI R1,0x00 ; blocktris.c:1977      LDI R1,0
.org 0x2120
    STXI [RP3+0],R0 ; blocktris.c:1978      STXI [RP3+0],R0
.org 0x2123
    LDXI R0,[RP3+0] ; blocktris.c:1980      LDXI R0,[RP3+0]
.org 0x2126
    LDI R1,0x00 ; blocktris.c:1981      LDI R1,0
.org 0x2129
    LDI16 RP1,0x0004 ; blocktris.c:1982      LDI16 RP1,0x0004
.org 0x212D
    CMP16 RP0,RP1 ; blocktris.c:1983      CMP16 RP0,RP1
.org 0x212F
    BLT +3 ; blocktris.c:1984      BLT +3
.org 0x2131
    JMP 0x21BF ; blocktris.c:1985      JMP L_232
.org 0x2134
    LDI16 RP0,0x0019 ; blocktris.c:1986      LDI16 RP0,0x0019
.org 0x2138
    LDXI R2,[RP3+0] ; blocktris.c:1987      LDXI R2,[RP3+0]
.org 0x213B
    LDI R3,0x00 ; blocktris.c:1988      LDI R3,0
.org 0x213E
    ADD16 RP0,RP1 ; blocktris.c:1989      ADD16 RP0,RP1
.org 0x2140
    LDI R1,0x00 ; blocktris.c:1990      LDI R1,0
.org 0x2143
    LDI R1,0x00 ; blocktris.c:1991      LDI R1,0
.org 0x2146
    PUSH16 RP0 ; blocktris.c:1992      PUSH16 RP0
.org 0x2148
    LDI16 RP0,0x0016 ; blocktris.c:1993      LDI16 RP0,0x0016
.org 0x214C
    LDXI R2,[RP3+1] ; blocktris.c:1994      LDXI R2,[RP3+1]
.org 0x214F
    LDI R3,0x00 ; blocktris.c:1995      LDI R3,0
.org 0x2152
    ADD16 RP0,RP1 ; blocktris.c:1996      ADD16 RP0,RP1
.org 0x2154
    LDI R1,0x00 ; blocktris.c:1997      LDI R1,0
.org 0x2157
    LDI R1,0x00 ; blocktris.c:1998      LDI R1,0
.org 0x215A
    PUSH16 RP0 ; blocktris.c:1999      PUSH16 RP0
.org 0x215C
    LD R0,[0x84F3] ; blocktris.c:2000      LD R0,[c_6E6578745F7069656365]
.org 0x2160
    LDI R1,0x00 ; blocktris.c:2001      LDI R1,0
.org 0x2163
    LDI R1,0x00 ; blocktris.c:2002      LDI R1,0
.org 0x2166
    PUSH16 RP0 ; blocktris.c:2003      PUSH16 RP0
.org 0x2168
    LDI16 RP0,0x0000 ; blocktris.c:2004      LDI16 RP0,0x0000
.org 0x216C
    LDI R1,0x00 ; blocktris.c:2005      LDI R1,0
.org 0x216F
    PUSH16 RP0 ; blocktris.c:2006      PUSH16 RP0
.org 0x2171
    LDXI R0,[RP3+0] ; blocktris.c:2007      LDXI R0,[RP3+0]
.org 0x2174
    LDI R1,0x00 ; blocktris.c:2008      LDI R1,0
.org 0x2177
    LDI R1,0x00 ; blocktris.c:2009      LDI R1,0
.org 0x217A
    PUSH16 RP0 ; blocktris.c:2010      PUSH16 RP0
.org 0x217C
    LDXI R0,[RP3+1] ; blocktris.c:2011      LDXI R0,[RP3+1]
.org 0x217F
    LDI R1,0x00 ; blocktris.c:2012      LDI R1,0
.org 0x2182
    LDI R1,0x00 ; blocktris.c:2013      LDI R1,0
.org 0x2185
    PUSH16 RP0 ; blocktris.c:2014      PUSH16 RP0
.org 0x2187
    CALL 0x1E3A ; blocktris.c:2015      CALL c_6269745F6174
.org 0x218A
    ADJSP +8 ; blocktris.c:2016      ADJSP +8
.org 0x218C
    OR R0,R1 ; blocktris.c:2017      OR R0,R1
.org 0x218E
    BEQ +16 ; blocktris.c:2018      BEQ L_233
.org 0x2190
    LD R0,[0x84F3] ; blocktris.c:2020      LD R0,[c_6E6578745F7069656365]
.org 0x2194
    LDI R1,0x00 ; blocktris.c:2021      LDI R1,0
.org 0x2197
    INC16 RP0 ; blocktris.c:2022      INC16 RP0
.org 0x2199
    INC16 RP0 ; blocktris.c:2023      INC16 RP0
.org 0x219B
    LDI R1,0x00 ; blocktris.c:2024      LDI R1,0
.org 0x219E
    JR +4 ; blocktris.c:2025      JR L_234
.org 0x21A0
    LDI16 RP0,0x0000 ; blocktris.c:2027      LDI16 RP0,0x0000
.org 0x21A4
    LDI R1,0x00 ; blocktris.c:2029      LDI R1,0
.org 0x21A7
    PUSH16 RP0 ; blocktris.c:2030      PUSH16 RP0
.org 0x21A9
    CALL 0x15B5 ; blocktris.c:2031      CALL c_707574
.org 0x21AC
    ADJSP +6 ; blocktris.c:2032      ADJSP +6
.org 0x21AE
    LDXI R0,[RP3+0] ; blocktris.c:2034      LDXI R0,[RP3+0]
.org 0x21B1
    LDI R1,0x00 ; blocktris.c:2035      LDI R1,0
.org 0x21B4
    INC16 RP0 ; blocktris.c:2036      INC16 RP0
.org 0x21B6
    LDI R1,0x00 ; blocktris.c:2037      LDI R1,0
.org 0x21B9
    STXI [RP3+0],R0 ; blocktris.c:2038      STXI [RP3+0],R0
.org 0x21BC
    JMP 0x2123 ; blocktris.c:2039      JMP L_230
.org 0x21BF
    LDXI R0,[RP3+1] ; blocktris.c:2043      LDXI R0,[RP3+1]
.org 0x21C2
    LDI R1,0x00 ; blocktris.c:2044      LDI R1,0
.org 0x21C5
    INC16 RP0 ; blocktris.c:2045      INC16 RP0
.org 0x21C7
    LDI R1,0x00 ; blocktris.c:2046      LDI R1,0
.org 0x21CA
    STXI [RP3+1],R0 ; blocktris.c:2047      STXI [RP3+1],R0
.org 0x21CD
    JMP 0x2108 ; blocktris.c:2048      JMP L_226
.org 0x21D0
    LDI16 RP0,0x0000 ; blocktris.c:2052      LDI16 RP0,0
.org 0x21D4
    LDI16 RP1,0x0012 ; blocktris.c:2054      LDI16 RP1,18
.org 0x21D8
    ADD16 RP3,RP1 ; blocktris.c:2055      ADD16 RP3,RP1
.org 0x21DA
    RET ; blocktris.c:2056      RET
.org 0x21DB
    LDI16 RP1,0x000E ; blocktris.c:2060      LDI16 RP1,14
.org 0x21DF
    SUB16 RP3,RP1 ; blocktris.c:2061      SUB16 RP3,RP1
.org 0x21E1
    LDI16 RP1,0xA000 ; blocktris.c:2062      LDI16 RP1,0xA000
.org 0x21E5
    CMP16 RP3,RP1 ; blocktris.c:2063      CMP16 RP3,RP1
.org 0x21E7
    BHS +3 ; blocktris.c:2064      BHS +3
.org 0x21E9
    JMP 0x3546 ; blocktris.c:2065      JMP __frame_fault
.org 0x21EC
    LDI16 RP0,0x0000 ; blocktris.c:2073      LDI16 RP0,0x0000
.org 0x21F0
    STXI16 [RP3+7],RP0 ; blocktris.c:2074      STXI16 [RP3+7],RP0
.org 0x21F3
    LDI16 RP0,0x0000 ; blocktris.c:2075      LDI16 RP0,0x0000
.org 0x21F7
    LDI R1,0x00 ; blocktris.c:2076      LDI R1,0
.org 0x21FA
    STXI [RP3+1],R0 ; blocktris.c:2077      STXI [RP3+1],R0
.org 0x21FD
    LDXI R0,[RP3+1] ; blocktris.c:2079      LDXI R0,[RP3+1]
.org 0x2200
    LDI R1,0x00 ; blocktris.c:2080      LDI R1,0
.org 0x2203
    LDI16 RP1,0x0014 ; blocktris.c:2081      LDI16 RP1,0x0014
.org 0x2207
    CMP16 RP0,RP1 ; blocktris.c:2082      CMP16 RP0,RP1
.org 0x2209
    BLT +3 ; blocktris.c:2083      BLT +3
.org 0x220B
    JMP 0x23CE ; blocktris.c:2084      JMP L_247
.org 0x220E
    LDI16 RP0,0x0000 ; blocktris.c:2085      LDI16 RP0,0x0000
.org 0x2212
    LDI R1,0x00 ; blocktris.c:2086      LDI R1,0
.org 0x2215
    STXI [RP3+0],R0 ; blocktris.c:2087      STXI [RP3+0],R0
.org 0x2218
    LDXI R0,[RP3+0] ; blocktris.c:2089      LDXI R0,[RP3+0]
.org 0x221B
    LDI R1,0x00 ; blocktris.c:2090      LDI R1,0
.org 0x221E
    LDI16 RP1,0x000A ; blocktris.c:2091      LDI16 RP1,0x000A
.org 0x2222
    CMP16 RP0,RP1 ; blocktris.c:2092      CMP16 RP0,RP1
.org 0x2224
    BLT +3 ; blocktris.c:2093      BLT +3
.org 0x2226
    JMP 0x23BD ; blocktris.c:2094      JMP L_251
.org 0x2229
    LDI16 RP0,0x835A ; blocktris.c:2095      LDI16 RP0,c_626F617264
.org 0x222D
    LDXI16 RP1,[RP3+7] ; blocktris.c:2096      LDXI16 RP1,[RP3+7]
.org 0x2230
    ADD16 RP0,RP1 ; blocktris.c:2097      ADD16 RP0,RP1
.org 0x2232
    LDX R0,[RP0] ; blocktris.c:2098      LDX R0,[RP0]
.org 0x2234
    LDI R1,0x00 ; blocktris.c:2099      LDI R1,0
.org 0x2237
    LDI R1,0x00 ; blocktris.c:2100      LDI R1,0
.org 0x223A
    STXI [RP3+2],R0 ; blocktris.c:2101      STXI [RP3+2],R0
.org 0x223D
    LDXI R0,[RP3+0] ; blocktris.c:2102      LDXI R0,[RP3+0]
.org 0x2240
    LDI R1,0x00 ; blocktris.c:2103      LDI R1,0
.org 0x2243
    LD16 RP1,[0x8505] ; blocktris.c:2104      LD16 RP1,[c_7078]
.org 0x2247
    SUB16 RP0,RP1 ; blocktris.c:2105      SUB16 RP0,RP1
.org 0x2249
    STXI16 [RP3+3],RP0 ; blocktris.c:2106      STXI16 [RP3+3],RP0
.org 0x224C
    LDXI R0,[RP3+1] ; blocktris.c:2107      LDXI R0,[RP3+1]
.org 0x224F
    LDI R1,0x00 ; blocktris.c:2108      LDI R1,0
.org 0x2252
    LD16 RP1,[0x8507] ; blocktris.c:2109      LD16 RP1,[c_7079]
.org 0x2256
    SUB16 RP0,RP1 ; blocktris.c:2110      SUB16 RP0,RP1
.org 0x2258
    STXI16 [RP3+5],RP0 ; blocktris.c:2111      STXI16 [RP3+5],RP0
.org 0x225B
    LDXI16 RP0,[RP3+3] ; blocktris.c:2112      LDXI16 RP0,[RP3+3]
.org 0x225E
    LDI16 RP1,0x0000 ; blocktris.c:2113      LDI16 RP1,0x0000
.org 0x2262
    CMP16 RP0,RP1 ; blocktris.c:2114      CMP16 RP0,RP1
.org 0x2264
    BLT +31 ; blocktris.c:2115      BLT L_261
.org 0x2266
    LDXI16 RP0,[RP3+3] ; blocktris.c:2117      LDXI16 RP0,[RP3+3]
.org 0x2269
    LDI16 RP1,0x0004 ; blocktris.c:2118      LDI16 RP1,0x0004
.org 0x226D
    CMP16 RP0,RP1 ; blocktris.c:2119      CMP16 RP0,RP1
.org 0x226F
    LDI16 RP0,0x0001 ; blocktris.c:2120      LDI16 RP0,1
.org 0x2273
    BLT +4 ; blocktris.c:2121      BLT +4
.org 0x2275
    LDI16 RP0,0x0000 ; blocktris.c:2122      LDI16 RP0,0
.org 0x2279
    OR R0,R1 ; blocktris.c:2123      OR R0,R1
.org 0x227B
    LDI16 RP0,0x0000 ; blocktris.c:2124      LDI16 RP0,0
.org 0x227F
    BEQ +2 ; blocktris.c:2125      BEQ +2
.org 0x2281
    INC16 RP0 ; blocktris.c:2126      INC16 RP0
.org 0x2283
    JR +4 ; blocktris.c:2127      JR L_262
.org 0x2285
    LDI16 RP0,0x0000 ; blocktris.c:2129      LDI16 RP0,0
.org 0x2289
    OR R0,R1 ; blocktris.c:2131      OR R0,R1
.org 0x228B
    BEQ +31 ; blocktris.c:2132      BEQ L_259
.org 0x228D
    LDXI16 RP0,[RP3+5] ; blocktris.c:2134      LDXI16 RP0,[RP3+5]
.org 0x2290
    LDI16 RP1,0x0000 ; blocktris.c:2135      LDI16 RP1,0x0000
.org 0x2294
    CMP16 RP0,RP1 ; blocktris.c:2136      CMP16 RP0,RP1
.org 0x2296
    LDI16 RP0,0x0001 ; blocktris.c:2137      LDI16 RP0,1
.org 0x229A
    BGE +4 ; blocktris.c:2138      BGE +4
.org 0x229C
    LDI16 RP0,0x0000 ; blocktris.c:2139      LDI16 RP0,0
.org 0x22A0
    OR R0,R1 ; blocktris.c:2140      OR R0,R1
.org 0x22A2
    LDI16 RP0,0x0000 ; blocktris.c:2141      LDI16 RP0,0
.org 0x22A6
    BEQ +2 ; blocktris.c:2142      BEQ +2
.org 0x22A8
    INC16 RP0 ; blocktris.c:2143      INC16 RP0
.org 0x22AA
    JR +4 ; blocktris.c:2144      JR L_260
.org 0x22AC
    LDI16 RP0,0x0000 ; blocktris.c:2146      LDI16 RP0,0
.org 0x22B0
    OR R0,R1 ; blocktris.c:2148      OR R0,R1
.org 0x22B2
    BEQ +31 ; blocktris.c:2149      BEQ L_257
.org 0x22B4
    LDXI16 RP0,[RP3+5] ; blocktris.c:2151      LDXI16 RP0,[RP3+5]
.org 0x22B7
    LDI16 RP1,0x0004 ; blocktris.c:2152      LDI16 RP1,0x0004
.org 0x22BB
    CMP16 RP0,RP1 ; blocktris.c:2153      CMP16 RP0,RP1
.org 0x22BD
    LDI16 RP0,0x0001 ; blocktris.c:2154      LDI16 RP0,1
.org 0x22C1
    BLT +4 ; blocktris.c:2155      BLT +4
.org 0x22C3
    LDI16 RP0,0x0000 ; blocktris.c:2156      LDI16 RP0,0
.org 0x22C7
    OR R0,R1 ; blocktris.c:2157      OR R0,R1
.org 0x22C9
    LDI16 RP0,0x0000 ; blocktris.c:2158      LDI16 RP0,0
.org 0x22CD
    BEQ +2 ; blocktris.c:2159      BEQ +2
.org 0x22CF
    INC16 RP0 ; blocktris.c:2160      INC16 RP0
.org 0x22D1
    JR +4 ; blocktris.c:2161      JR L_258
.org 0x22D3
    LDI16 RP0,0x0000 ; blocktris.c:2163      LDI16 RP0,0
.org 0x22D7
    OR R0,R1 ; blocktris.c:2165      OR R0,R1
.org 0x22D9
    BEQ +63 ; blocktris.c:2166      BEQ L_255
.org 0x22DB
    LD R0,[0x84F1] ; blocktris.c:2168      LD R0,[c_6B696E64]
.org 0x22DF
    LDI R1,0x00 ; blocktris.c:2169      LDI R1,0
.org 0x22E2
    LDI R1,0x00 ; blocktris.c:2170      LDI R1,0
.org 0x22E5
    PUSH16 RP0 ; blocktris.c:2171      PUSH16 RP0
.org 0x22E7
    LD R0,[0x84F2] ; blocktris.c:2172      LD R0,[c_726F74]
.org 0x22EB
    LDI R1,0x00 ; blocktris.c:2173      LDI R1,0
.org 0x22EE
    LDI R1,0x00 ; blocktris.c:2174      LDI R1,0
.org 0x22F1
    PUSH16 RP0 ; blocktris.c:2175      PUSH16 RP0
.org 0x22F3
    LDXI16 RP0,[RP3+3] ; blocktris.c:2176      LDXI16 RP0,[RP3+3]
.org 0x22F6
    LDI R1,0x00 ; blocktris.c:2177      LDI R1,0
.org 0x22F9
    LDI R1,0x00 ; blocktris.c:2178      LDI R1,0
.org 0x22FC
    PUSH16 RP0 ; blocktris.c:2179      PUSH16 RP0
.org 0x22FE
    LDXI16 RP0,[RP3+5] ; blocktris.c:2180      LDXI16 RP0,[RP3+5]
.org 0x2301
    LDI R1,0x00 ; blocktris.c:2181      LDI R1,0
.org 0x2304
    LDI R1,0x00 ; blocktris.c:2182      LDI R1,0
.org 0x2307
    PUSH16 RP0 ; blocktris.c:2183      PUSH16 RP0
.org 0x2309
    CALL 0x1E3A ; blocktris.c:2184      CALL c_6269745F6174
.org 0x230C
    ADJSP +8 ; blocktris.c:2185      ADJSP +8
.org 0x230E
    OR R0,R1 ; blocktris.c:2186      OR R0,R1
.org 0x2310
    LDI16 RP0,0x0000 ; blocktris.c:2187      LDI16 RP0,0
.org 0x2314
    BEQ +2 ; blocktris.c:2188      BEQ +2
.org 0x2316
    INC16 RP0 ; blocktris.c:2189      INC16 RP0
.org 0x2318
    JR +4 ; blocktris.c:2190      JR L_256
.org 0x231A
    LDI16 RP0,0x0000 ; blocktris.c:2192      LDI16 RP0,0
.org 0x231E
    OR R0,R1 ; blocktris.c:2194      OR R0,R1
.org 0x2320
    BEQ +20 ; blocktris.c:2195      BEQ L_253
.org 0x2322
    LD R0,[0x84F1] ; blocktris.c:2197      LD R0,[c_6B696E64]
.org 0x2326
    LDI R1,0x00 ; blocktris.c:2198      LDI R1,0
.org 0x2329
    INC16 RP0 ; blocktris.c:2199      INC16 RP0
.org 0x232B
    INC16 RP0 ; blocktris.c:2200      INC16 RP0
.org 0x232D
    LDI R1,0x00 ; blocktris.c:2201      LDI R1,0
.org 0x2330
    LDI R1,0x00 ; blocktris.c:2202      LDI R1,0
.org 0x2333
    STXI [RP3+2],R0 ; blocktris.c:2203      STXI [RP3+2],R0
.org 0x2336
    LDXI R0,[RP3+2] ; blocktris.c:2205      LDXI R0,[RP3+2]
.org 0x2339
    LDI R1,0x00 ; blocktris.c:2206      LDI R1,0
.org 0x233C
    PUSH16 RP0 ; blocktris.c:2207      PUSH16 RP0
.org 0x233E
    LDI16 RP0,0x8422 ; blocktris.c:2208      LDI16 RP0,c_73686F776E
.org 0x2342
    LDXI16 RP1,[RP3+7] ; blocktris.c:2209      LDXI16 RP1,[RP3+7]
.org 0x2345
    ADD16 RP0,RP1 ; blocktris.c:2210      ADD16 RP0,RP1
.org 0x2347
    LDX R0,[RP0] ; blocktris.c:2211      LDX R0,[RP0]
.org 0x2349
    LDI R1,0x00 ; blocktris.c:2212      LDI R1,0
.org 0x234C
    MOV16 RP1,RP0 ; blocktris.c:2213      MOV16 RP1,RP0
.org 0x234E
    POP16 RP0 ; blocktris.c:2214      POP16 RP0
.org 0x2350
    CMP16 RP0,RP1 ; blocktris.c:2215      CMP16 RP0,RP1
.org 0x2352
    BEQ +80 ; blocktris.c:2216      BEQ L_263
.org 0x2354
    LDI16 RP0,0x000A ; blocktris.c:2218      LDI16 RP0,0x000A
.org 0x2358
    LDXI R2,[RP3+0] ; blocktris.c:2219      LDXI R2,[RP3+0]
.org 0x235B
    LDI R3,0x00 ; blocktris.c:2220      LDI R3,0
.org 0x235E
    ADD16 RP0,RP1 ; blocktris.c:2221      ADD16 RP0,RP1
.org 0x2360
    LDI R1,0x00 ; blocktris.c:2222      LDI R1,0
.org 0x2363
    LDI R1,0x00 ; blocktris.c:2223      LDI R1,0
.org 0x2366
    PUSH16 RP0 ; blocktris.c:2224      PUSH16 RP0
.org 0x2368
    LDI16 RP0,0x0005 ; blocktris.c:2225      LDI16 RP0,0x0005
.org 0x236C
    LDXI R2,[RP3+1] ; blocktris.c:2226      LDXI R2,[RP3+1]
.org 0x236F
    LDI R3,0x00 ; blocktris.c:2227      LDI R3,0
.org 0x2372
    ADD16 RP0,RP1 ; blocktris.c:2228      ADD16 RP0,RP1
.org 0x2374
    LDI R1,0x00 ; blocktris.c:2229      LDI R1,0
.org 0x2377
    LDI R1,0x00 ; blocktris.c:2230      LDI R1,0
.org 0x237A
    PUSH16 RP0 ; blocktris.c:2231      PUSH16 RP0
.org 0x237C
    LDXI R0,[RP3+2] ; blocktris.c:2232      LDXI R0,[RP3+2]
.org 0x237F
    LDI R1,0x00 ; blocktris.c:2233      LDI R1,0
.org 0x2382
    LDI R1,0x00 ; blocktris.c:2234      LDI R1,0
.org 0x2385
    PUSH16 RP0 ; blocktris.c:2235      PUSH16 RP0
.org 0x2387
    CALL 0x15B5 ; blocktris.c:2236      CALL c_707574
.org 0x238A
    ADJSP +6 ; blocktris.c:2237      ADJSP +6
.org 0x238C
    LDI16 RP0,0x8422 ; blocktris.c:2238      LDI16 RP0,c_73686F776E
.org 0x2390
    LDXI16 RP1,[RP3+7] ; blocktris.c:2239      LDXI16 RP1,[RP3+7]
.org 0x2393
    ADD16 RP0,RP1 ; blocktris.c:2240      ADD16 RP0,RP1
.org 0x2395
    PUSH16 RP0 ; blocktris.c:2241      PUSH16 RP0
.org 0x2397
    LDXI R0,[RP3+2] ; blocktris.c:2242      LDXI R0,[RP3+2]
.org 0x239A
    LDI R1,0x00 ; blocktris.c:2243      LDI R1,0
.org 0x239D
    LDI R1,0x00 ; blocktris.c:2244      LDI R1,0
.org 0x23A0
    POP16 RP1 ; blocktris.c:2245      POP16 RP1
.org 0x23A2
    STX [RP1],R0 ; blocktris.c:2246      STX [RP1],R0
.org 0x23A4
    LDXI16 RP0,[RP3+7] ; blocktris.c:2249      LDXI16 RP0,[RP3+7]
.org 0x23A7
    INC16 RP0 ; blocktris.c:2250      INC16 RP0
.org 0x23A9
    STXI16 [RP3+7],RP0 ; blocktris.c:2251      STXI16 [RP3+7],RP0
.org 0x23AC
    LDXI R0,[RP3+0] ; blocktris.c:2254      LDXI R0,[RP3+0]
.org 0x23AF
    LDI R1,0x00 ; blocktris.c:2255      LDI R1,0
.org 0x23B2
    INC16 RP0 ; blocktris.c:2256      INC16 RP0
.org 0x23B4
    LDI R1,0x00 ; blocktris.c:2257      LDI R1,0
.org 0x23B7
    STXI [RP3+0],R0 ; blocktris.c:2258      STXI [RP3+0],R0
.org 0x23BA
    JMP 0x2218 ; blocktris.c:2259      JMP L_249
.org 0x23BD
    LDXI R0,[RP3+1] ; blocktris.c:2263      LDXI R0,[RP3+1]
.org 0x23C0
    LDI R1,0x00 ; blocktris.c:2264      LDI R1,0
.org 0x23C3
    INC16 RP0 ; blocktris.c:2265      INC16 RP0
.org 0x23C5
    LDI R1,0x00 ; blocktris.c:2266      LDI R1,0
.org 0x23C8
    STXI [RP3+1],R0 ; blocktris.c:2267      STXI [RP3+1],R0
.org 0x23CB
    JMP 0x21FD ; blocktris.c:2268      JMP L_245
.org 0x23CE
    LDI16 RP0,0x0000 ; blocktris.c:2272      LDI16 RP0,0
.org 0x23D2
    LDI16 RP1,0x000E ; blocktris.c:2274      LDI16 RP1,14
.org 0x23D6
    ADD16 RP3,RP1 ; blocktris.c:2275      ADD16 RP3,RP1
.org 0x23D8
    RET ; blocktris.c:2276      RET
.org 0x23D9
    LDI16 RP1,0x000C ; blocktris.c:2280      LDI16 RP1,12
.org 0x23DD
    SUB16 RP3,RP1 ; blocktris.c:2281      SUB16 RP3,RP1
.org 0x23DF
    LDI16 RP1,0xA000 ; blocktris.c:2282      LDI16 RP1,0xA000
.org 0x23E3
    CMP16 RP3,RP1 ; blocktris.c:2283      CMP16 RP3,RP1
.org 0x23E5
    BHS +3 ; blocktris.c:2284      BHS +3
.org 0x23E7
    JMP 0x3546 ; blocktris.c:2285      JMP __frame_fault
.org 0x23EA
    LD R0,[0x84F3] ; blocktris.c:2287      LD R0,[c_6E6578745F7069656365]
.org 0x23EE
    LDI R1,0x00 ; blocktris.c:2288      LDI R1,0
.org 0x23F1
    LDI R1,0x00 ; blocktris.c:2289      LDI R1,0
.org 0x23F4
    ST [0x84F1],R0 ; blocktris.c:2290      ST [c_6B696E64+0],R0
.org 0x23F8
    CALL 0x1CF1 ; blocktris.c:2291      CALL c_74616B65
.org 0x23FB
    LDI R1,0x00 ; blocktris.c:2292      LDI R1,0
.org 0x23FE
    ST [0x84F3],R0 ; blocktris.c:2293      ST [c_6E6578745F7069656365+0],R0
.org 0x2402
    LDI16 RP0,0x0000 ; blocktris.c:2294      LDI16 RP0,0x0000
.org 0x2406
    LDI R1,0x00 ; blocktris.c:2295      LDI R1,0
.org 0x2409
    ST [0x84F2],R0 ; blocktris.c:2296      ST [c_726F74+0],R0
.org 0x240D
    LDI16 RP0,0x0003 ; blocktris.c:2297      LDI16 RP0,0x0003
.org 0x2411
    ST16 [0x8505],RP0 ; blocktris.c:2298      ST16 [c_7078+0],RP0
.org 0x2415
    LDI16 RP0,0x0000 ; blocktris.c:2299      LDI16 RP0,0x0000
.org 0x2419
    ST16 [0x8507],RP0 ; blocktris.c:2300      ST16 [c_7079+0],RP0
.org 0x241D
    LDI16 RP0,0x0000 ; blocktris.c:2301      LDI16 RP0,0x0000
.org 0x2421
    LDI R1,0x00 ; blocktris.c:2302      LDI R1,0
.org 0x2424
    ST [0x84F7],R0 ; blocktris.c:2303      ST [c_636C6F636B+0],R0
.org 0x2428
    CALL 0x20ED ; blocktris.c:2304      CALL c_70726576696577
.org 0x242B
    LD16 RP0,[0x8505] ; blocktris.c:2305      LD16 RP0,[c_7078]
.org 0x242F
    PUSH16 RP0 ; blocktris.c:2306      PUSH16 RP0
.org 0x2431
    LD16 RP0,[0x8507] ; blocktris.c:2307      LD16 RP0,[c_7079]
.org 0x2435
    PUSH16 RP0 ; blocktris.c:2308      PUSH16 RP0
.org 0x2437
    LD R0,[0x84F2] ; blocktris.c:2309      LD R0,[c_726F74]
.org 0x243B
    LDI R1,0x00 ; blocktris.c:2310      LDI R1,0
.org 0x243E
    LDI R1,0x00 ; blocktris.c:2311      LDI R1,0
.org 0x2441
    PUSH16 RP0 ; blocktris.c:2312      PUSH16 RP0
.org 0x2443
    CALL 0x1ECB ; blocktris.c:2313      CALL c_66697473
.org 0x2446
    ADJSP +6 ; blocktris.c:2314      ADJSP +6
.org 0x2448
    OR R0,R1 ; blocktris.c:2315      OR R0,R1
.org 0x244A
    LDI16 RP0,0x0000 ; blocktris.c:2316      LDI16 RP0,0
.org 0x244E
    BNE +2 ; blocktris.c:2317      BNE +2
.org 0x2450
    INC16 RP0 ; blocktris.c:2318      INC16 RP0
.org 0x2452
    OR R0,R1 ; blocktris.c:2319      OR R0,R1
.org 0x2454
    BEQ +72 ; blocktris.c:2320      BEQ L_269
.org 0x2456
    LDI16 RP0,0x0002 ; blocktris.c:2322      LDI16 RP0,0x0002
.org 0x245A
    LDI R1,0x00 ; blocktris.c:2323      LDI R1,0
.org 0x245D
    ST [0x84F5],R0 ; blocktris.c:2324      ST [c_7374617465+0],R0
.org 0x2461
    CALL 0x1A0E ; blocktris.c:2325      CALL c_73696C656E6365
.org 0x2464
    LDI16 RP0,0x0017 ; blocktris.c:2326      LDI16 RP0,0x0017
.org 0x2468
    LDI R1,0x00 ; blocktris.c:2327      LDI R1,0
.org 0x246B
    PUSH16 RP0 ; blocktris.c:2328      PUSH16 RP0
.org 0x246D
    LDI16 RP0,0x001B ; blocktris.c:2329      LDI16 RP0,0x001B
.org 0x2471
    LDI R1,0x00 ; blocktris.c:2330      LDI R1,0
.org 0x2474
    PUSH16 RP0 ; blocktris.c:2331      PUSH16 RP0
.org 0x2476
    LDI16 RP0,0x35BF ; blocktris.c:2332      LDI16 RP0,str_0
.org 0x247A
    PUSH16 RP0 ; blocktris.c:2333      PUSH16 RP0
.org 0x247C
    CALL 0x1298 ; blocktris.c:2334      CALL c_746578745F6174
.org 0x247F
    ADJSP +6 ; blocktris.c:2335      ADJSP +6
.org 0x2481
    LDI16 RP0,0x0005 ; blocktris.c:2336      LDI16 RP0,0x0005
.org 0x2485
    LDI R1,0x00 ; blocktris.c:2337      LDI R1,0
.org 0x2488
    PUSH16 RP0 ; blocktris.c:2338      PUSH16 RP0
.org 0x248A
    LDI16 RP0,0x001C ; blocktris.c:2339      LDI16 RP0,0x001C
.org 0x248E
    LDI R1,0x00 ; blocktris.c:2340      LDI R1,0
.org 0x2491
    PUSH16 RP0 ; blocktris.c:2341      PUSH16 RP0
.org 0x2493
    LDI16 RP0,0x35C9 ; blocktris.c:2342      LDI16 RP0,str_1
.org 0x2497
    PUSH16 RP0 ; blocktris.c:2343      PUSH16 RP0
.org 0x2499
    CALL 0x1298 ; blocktris.c:2344      CALL c_746578745F6174
.org 0x249C
    ADJSP +6 ; blocktris.c:2345      ADJSP +6
.org 0x249E
    LDI16 RP0,0x0000 ; blocktris.c:2349      LDI16 RP0,0
.org 0x24A2
    LDI16 RP1,0x000C ; blocktris.c:2351      LDI16 RP1,12
.org 0x24A6
    ADD16 RP3,RP1 ; blocktris.c:2352      ADD16 RP3,RP1
.org 0x24A8
    RET ; blocktris.c:2353      RET
.org 0x24A9
    LDI16 RP1,0x0008 ; blocktris.c:2357      LDI16 RP1,8
.org 0x24AD
    SUB16 RP3,RP1 ; blocktris.c:2358      SUB16 RP3,RP1
.org 0x24AF
    LDI16 RP1,0xA000 ; blocktris.c:2359      LDI16 RP1,0xA000
.org 0x24B3
    CMP16 RP3,RP1 ; blocktris.c:2360      CMP16 RP3,RP1
.org 0x24B5
    BHS +3 ; blocktris.c:2361      BHS +3
.org 0x24B7
    JMP 0x3546 ; blocktris.c:2362      JMP __frame_fault
.org 0x24BA
    LDS16 RP0,[SP+2] ; blocktris.c:2363      LDS16 RP0,[SP+2]
.org 0x24BD
    STXI16 [RP3+0],RP0 ; blocktris.c:2364      STXI16 [RP3+0],RP0
.org 0x24C0
    LD16 RP0,[0x84FF] ; blocktris.c:2366      LD16 RP0,[c_73636F7265]
.org 0x24C4
    PUSH16 RP0 ; blocktris.c:2367      PUSH16 RP0
.org 0x24C6
    LDI16 RP0,0xFFFF ; blocktris.c:2368      LDI16 RP0,0xFFFF
.org 0x24CA
    LDXI16 RP1,[RP3+0] ; blocktris.c:2369      LDXI16 RP1,[RP3+0]
.org 0x24CD
    SUB16 RP0,RP1 ; blocktris.c:2370      SUB16 RP0,RP1
.org 0x24CF
    MOV16 RP1,RP0 ; blocktris.c:2371      MOV16 RP1,RP0
.org 0x24D1
    POP16 RP0 ; blocktris.c:2372      POP16 RP0
.org 0x24D3
    CMP16 RP0,RP1 ; blocktris.c:2373      CMP16 RP0,RP1
.org 0x24D5
    BLS +10 ; blocktris.c:2374      BLS L_275
.org 0x24D7
    LDI16 RP0,0xFFFF ; blocktris.c:2376      LDI16 RP0,0xFFFF
.org 0x24DB
    ST16 [0x84FF],RP0 ; blocktris.c:2377      ST16 [c_73636F7265+0],RP0
.org 0x24DF
    JR +13 ; blocktris.c:2378      JR L_276
.org 0x24E1
    LD16 RP0,[0x84FF] ; blocktris.c:2380      LD16 RP0,[c_73636F7265]
.org 0x24E5
    LDXI16 RP1,[RP3+0] ; blocktris.c:2381      LDXI16 RP1,[RP3+0]
.org 0x24E8
    ADD16 RP0,RP1 ; blocktris.c:2382      ADD16 RP0,RP1
.org 0x24EA
    ST16 [0x84FF],RP0 ; blocktris.c:2383      ST16 [c_73636F7265+0],RP0
.org 0x24EE
    LD16 RP0,[0x84FF] ; blocktris.c:2385      LD16 RP0,[c_73636F7265]
.org 0x24F2
    LD16 RP1,[0x8503] ; blocktris.c:2386      LD16 RP1,[c_62657374]
.org 0x24F6
    CMP16 RP0,RP1 ; blocktris.c:2387      CMP16 RP0,RP1
.org 0x24F8
    BLS +8 ; blocktris.c:2388      BLS L_277
.org 0x24FA
    LD16 RP0,[0x84FF] ; blocktris.c:2390      LD16 RP0,[c_73636F7265]
.org 0x24FE
    ST16 [0x8503],RP0 ; blocktris.c:2391      ST16 [c_62657374+0],RP0
.org 0x2502
    LDI16 RP0,0x0000 ; blocktris.c:2394      LDI16 RP0,0
.org 0x2506
    LDI16 RP1,0x0008 ; blocktris.c:2396      LDI16 RP1,8
.org 0x250A
    ADD16 RP3,RP1 ; blocktris.c:2397      ADD16 RP3,RP1
.org 0x250C
    RET ; blocktris.c:2398      RET
.org 0x250D
    LDI16 RP1,0x000E ; blocktris.c:2402      LDI16 RP1,14
.org 0x2511
    SUB16 RP3,RP1 ; blocktris.c:2403      SUB16 RP3,RP1
.org 0x2513
    LDI16 RP1,0xA000 ; blocktris.c:2404      LDI16 RP1,0xA000
.org 0x2517
    CMP16 RP3,RP1 ; blocktris.c:2405      CMP16 RP3,RP1
.org 0x2519
    BHS +3 ; blocktris.c:2406      BHS +3
.org 0x251B
    JMP 0x3546 ; blocktris.c:2407      JMP __frame_fault
.org 0x251E
    LDI16 RP0,0x0000 ; blocktris.c:2417      LDI16 RP0,0x0000
.org 0x2522
    LDI R1,0x00 ; blocktris.c:2418      LDI R1,0
.org 0x2525
    STXI [RP3+1],R0 ; blocktris.c:2419      STXI [RP3+1],R0
.org 0x2528
    LDXI R0,[RP3+1] ; blocktris.c:2421      LDXI R0,[RP3+1]
.org 0x252B
    LDI R1,0x00 ; blocktris.c:2422      LDI R1,0
.org 0x252E
    LDI16 RP1,0x0004 ; blocktris.c:2423      LDI16 RP1,0x0004
.org 0x2532
    CMP16 RP0,RP1 ; blocktris.c:2424      CMP16 RP0,RP1
.org 0x2534
    BLT +3 ; blocktris.c:2425      BLT +3
.org 0x2536
    JMP 0x263D ; blocktris.c:2426      JMP L_293
.org 0x2539
    LDI16 RP0,0x0000 ; blocktris.c:2427      LDI16 RP0,0x0000
.org 0x253D
    LDI R1,0x00 ; blocktris.c:2428      LDI R1,0
.org 0x2540
    STXI [RP3+0],R0 ; blocktris.c:2429      STXI [RP3+0],R0
.org 0x2543
    LDXI R0,[RP3+0] ; blocktris.c:2431      LDXI R0,[RP3+0]
.org 0x2546
    LDI R1,0x00 ; blocktris.c:2432      LDI R1,0
.org 0x2549
    LDI16 RP1,0x0004 ; blocktris.c:2433      LDI16 RP1,0x0004
.org 0x254D
    CMP16 RP0,RP1 ; blocktris.c:2434      CMP16 RP0,RP1
.org 0x254F
    BLT +3 ; blocktris.c:2435      BLT +3
.org 0x2551
    JMP 0x262C ; blocktris.c:2436      JMP L_297
.org 0x2554
    LD R0,[0x84F1] ; blocktris.c:2437      LD R0,[c_6B696E64]
.org 0x2558
    LDI R1,0x00 ; blocktris.c:2438      LDI R1,0
.org 0x255B
    LDI R1,0x00 ; blocktris.c:2439      LDI R1,0
.org 0x255E
    PUSH16 RP0 ; blocktris.c:2440      PUSH16 RP0
.org 0x2560
    LD R0,[0x84F2] ; blocktris.c:2441      LD R0,[c_726F74]
.org 0x2564
    LDI R1,0x00 ; blocktris.c:2442      LDI R1,0
.org 0x2567
    LDI R1,0x00 ; blocktris.c:2443      LDI R1,0
.org 0x256A
    PUSH16 RP0 ; blocktris.c:2444      PUSH16 RP0
.org 0x256C
    LDXI R0,[RP3+0] ; blocktris.c:2445      LDXI R0,[RP3+0]
.org 0x256F
    LDI R1,0x00 ; blocktris.c:2446      LDI R1,0
.org 0x2572
    LDI R1,0x00 ; blocktris.c:2447      LDI R1,0
.org 0x2575
    PUSH16 RP0 ; blocktris.c:2448      PUSH16 RP0
.org 0x2577
    LDXI R0,[RP3+1] ; blocktris.c:2449      LDXI R0,[RP3+1]
.org 0x257A
    LDI R1,0x00 ; blocktris.c:2450      LDI R1,0
.org 0x257D
    LDI R1,0x00 ; blocktris.c:2451      LDI R1,0
.org 0x2580
    PUSH16 RP0 ; blocktris.c:2452      PUSH16 RP0
.org 0x2582
    CALL 0x1E3A ; blocktris.c:2453      CALL c_6269745F6174
.org 0x2585
    ADJSP +8 ; blocktris.c:2454      ADJSP +8
.org 0x2587
    OR R0,R1 ; blocktris.c:2455      OR R0,R1
.org 0x2589
    BNE +3 ; blocktris.c:2456      BNE +3
.org 0x258B
    JMP 0x261B ; blocktris.c:2457      JMP L_298
.org 0x258E
    LD16 RP0,[0x8507] ; blocktris.c:2458      LD16 RP0,[c_7079]
.org 0x2592
    LDXI R2,[RP3+1] ; blocktris.c:2459      LDXI R2,[RP3+1]
.org 0x2595
    LDI R3,0x00 ; blocktris.c:2460      LDI R3,0
.org 0x2598
    ADD16 RP0,RP1 ; blocktris.c:2461      ADD16 RP0,RP1
.org 0x259A
    STXI16 [RP3+7],RP0 ; blocktris.c:2462      STXI16 [RP3+7],RP0
.org 0x259D
    LD16 RP0,[0x8505] ; blocktris.c:2463      LD16 RP0,[c_7078]
.org 0x25A1
    LDXI R2,[RP3+0] ; blocktris.c:2464      LDXI R2,[RP3+0]
.org 0x25A4
    LDI R3,0x00 ; blocktris.c:2465      LDI R3,0
.org 0x25A7
    ADD16 RP0,RP1 ; blocktris.c:2466      ADD16 RP0,RP1
.org 0x25A9
    STXI16 [RP3+9],RP0 ; blocktris.c:2467      STXI16 [RP3+9],RP0
.org 0x25AC
    LDXI16 RP0,[RP3+7] ; blocktris.c:2468      LDXI16 RP0,[RP3+7]
.org 0x25AF
    LDI16 RP1,0x0000 ; blocktris.c:2469      LDI16 RP1,0x0000
.org 0x25B3
    CMP16 RP0,RP1 ; blocktris.c:2470      CMP16 RP0,RP1
.org 0x25B5
    BGE +50 ; blocktris.c:2471      BGE L_301
.org 0x25B7
    LDI16 RP0,0x0002 ; blocktris.c:2473      LDI16 RP0,0x0002
.org 0x25BB
    LDI R1,0x00 ; blocktris.c:2474      LDI R1,0
.org 0x25BE
    ST [0x84F5],R0 ; blocktris.c:2475      ST [c_7374617465+0],R0
.org 0x25C2
    CALL 0x1A0E ; blocktris.c:2476      CALL c_73696C656E6365
.org 0x25C5
    LDI16 RP0,0x0017 ; blocktris.c:2477      LDI16 RP0,0x0017
.org 0x25C9
    LDI R1,0x00 ; blocktris.c:2478      LDI R1,0
.org 0x25CC
    PUSH16 RP0 ; blocktris.c:2479      PUSH16 RP0
.org 0x25CE
    LDI16 RP0,0x001B ; blocktris.c:2480      LDI16 RP0,0x001B
.org 0x25D2
    LDI R1,0x00 ; blocktris.c:2481      LDI R1,0
.org 0x25D5
    PUSH16 RP0 ; blocktris.c:2482      PUSH16 RP0
.org 0x25D7
    LDI16 RP0,0x35D8 ; blocktris.c:2483      LDI16 RP0,str_2
.org 0x25DB
    PUSH16 RP0 ; blocktris.c:2484      PUSH16 RP0
.org 0x25DD
    CALL 0x1298 ; blocktris.c:2485      CALL c_746578745F6174
.org 0x25E0
    ADJSP +6 ; blocktris.c:2486      ADJSP +6
.org 0x25E2
    LDI16 RP0,0x0000 ; blocktris.c:2487      LDI16 RP0,0
.org 0x25E6
    JMP 0x28D6 ; blocktris.c:2488      JMP L_279
.org 0x25E9
    LDI16 RP0,0x835A ; blocktris.c:2491      LDI16 RP0,c_626F617264
.org 0x25ED
    PUSH16 RP0 ; blocktris.c:2492      PUSH16 RP0
.org 0x25EF
    LDXI16 RP0,[RP3+7] ; blocktris.c:2493      LDXI16 RP0,[RP3+7]
.org 0x25F2
    LDI16 RP1,0x000A ; blocktris.c:2494      LDI16 RP1,0x000A
.org 0x25F6
    CALL 0x3549 ; blocktris.c:2495      CALL __mul
.org 0x25F9
    LDXI16 RP1,[RP3+9] ; blocktris.c:2496      LDXI16 RP1,[RP3+9]
.org 0x25FC
    ADD16 RP0,RP1 ; blocktris.c:2497      ADD16 RP0,RP1
.org 0x25FE
    MOV16 RP1,RP0 ; blocktris.c:2498      MOV16 RP1,RP0
.org 0x2600
    POP16 RP0 ; blocktris.c:2499      POP16 RP0
.org 0x2602
    ADD16 RP0,RP1 ; blocktris.c:2500      ADD16 RP0,RP1
.org 0x2604
    PUSH16 RP0 ; blocktris.c:2501      PUSH16 RP0
.org 0x2606
    LD R0,[0x84F1] ; blocktris.c:2502      LD R0,[c_6B696E64]
.org 0x260A
    LDI R1,0x00 ; blocktris.c:2503      LDI R1,0
.org 0x260D
    INC16 RP0 ; blocktris.c:2504      INC16 RP0
.org 0x260F
    INC16 RP0 ; blocktris.c:2505      INC16 RP0
.org 0x2611
    LDI R1,0x00 ; blocktris.c:2506      LDI R1,0
.org 0x2614
    LDI R1,0x00 ; blocktris.c:2507      LDI R1,0
.org 0x2617
    POP16 RP1 ; blocktris.c:2508      POP16 RP1
.org 0x2619
    STX [RP1],R0 ; blocktris.c:2509      STX [RP1],R0
.org 0x261B
    LDXI R0,[RP3+0] ; blocktris.c:2513      LDXI R0,[RP3+0]
.org 0x261E
    LDI R1,0x00 ; blocktris.c:2514      LDI R1,0
.org 0x2621
    INC16 RP0 ; blocktris.c:2515      INC16 RP0
.org 0x2623
    LDI R1,0x00 ; blocktris.c:2516      LDI R1,0
.org 0x2626
    STXI [RP3+0],R0 ; blocktris.c:2517      STXI [RP3+0],R0
.org 0x2629
    JMP 0x2543 ; blocktris.c:2518      JMP L_295
.org 0x262C
    LDXI R0,[RP3+1] ; blocktris.c:2522      LDXI R0,[RP3+1]
.org 0x262F
    LDI R1,0x00 ; blocktris.c:2523      LDI R1,0
.org 0x2632
    INC16 RP0 ; blocktris.c:2524      INC16 RP0
.org 0x2634
    LDI R1,0x00 ; blocktris.c:2525      LDI R1,0
.org 0x2637
    STXI [RP3+1],R0 ; blocktris.c:2526      STXI [RP3+1],R0
.org 0x263A
    JMP 0x2528 ; blocktris.c:2527      JMP L_291
.org 0x263D
    LDI16 RP0,0x0000 ; blocktris.c:2530      LDI16 RP0,0x0000
.org 0x2641
    LDI R1,0x00 ; blocktris.c:2531      LDI R1,0
.org 0x2644
    STXI [RP3+4],R0 ; blocktris.c:2532      STXI [RP3+4],R0
.org 0x2647
    LDI16 RP0,0x0013 ; blocktris.c:2533      LDI16 RP0,0x0013
.org 0x264B
    STXI16 [RP3+5],RP0 ; blocktris.c:2534      STXI16 [RP3+5],RP0
.org 0x264E
    LDXI16 RP0,[RP3+5] ; blocktris.c:2536      LDXI16 RP0,[RP3+5]
.org 0x2651
    LDI16 RP1,0x0000 ; blocktris.c:2537      LDI16 RP1,0x0000
.org 0x2655
    CMP16 RP0,RP1 ; blocktris.c:2538      CMP16 RP0,RP1
.org 0x2657
    BGE +3 ; blocktris.c:2539      BGE +3
.org 0x2659
    JMP 0x27C5 ; blocktris.c:2540      JMP L_307
.org 0x265C
    LDI16 RP0,0x0001 ; blocktris.c:2541      LDI16 RP0,0x0001
.org 0x2660
    LDI R1,0x00 ; blocktris.c:2542      LDI R1,0
.org 0x2663
    STXI [RP3+3],R0 ; blocktris.c:2543      STXI [RP3+3],R0
.org 0x2666
    LDI16 RP0,0x0000 ; blocktris.c:2544      LDI16 RP0,0x0000
.org 0x266A
    LDI R1,0x00 ; blocktris.c:2545      LDI R1,0
.org 0x266D
    STXI [RP3+2],R0 ; blocktris.c:2546      STXI [RP3+2],R0
.org 0x2670
    LDXI R0,[RP3+2] ; blocktris.c:2548      LDXI R0,[RP3+2]
.org 0x2673
    LDI R1,0x00 ; blocktris.c:2549      LDI R1,0
.org 0x2676
    LDI16 RP1,0x000A ; blocktris.c:2550      LDI16 RP1,0x000A
.org 0x267A
    CMP16 RP0,RP1 ; blocktris.c:2551      CMP16 RP0,RP1
.org 0x267C
    BGE +75 ; blocktris.c:2552      BGE L_312
.org 0x267E
    LDI16 RP0,0x835A ; blocktris.c:2554      LDI16 RP0,c_626F617264
.org 0x2682
    PUSH16 RP0 ; blocktris.c:2555      PUSH16 RP0
.org 0x2684
    LDXI16 RP0,[RP3+5] ; blocktris.c:2556      LDXI16 RP0,[RP3+5]
.org 0x2687
    LDI16 RP1,0x000A ; blocktris.c:2557      LDI16 RP1,0x000A
.org 0x268B
    CALL 0x3549 ; blocktris.c:2558      CALL __mul
.org 0x268E
    LDXI R2,[RP3+2] ; blocktris.c:2559      LDXI R2,[RP3+2]
.org 0x2691
    LDI R3,0x00 ; blocktris.c:2560      LDI R3,0
.org 0x2694
    ADD16 RP0,RP1 ; blocktris.c:2561      ADD16 RP0,RP1
.org 0x2696
    MOV16 RP1,RP0 ; blocktris.c:2562      MOV16 RP1,RP0
.org 0x2698
    POP16 RP0 ; blocktris.c:2563      POP16 RP0
.org 0x269A
    ADD16 RP0,RP1 ; blocktris.c:2564      ADD16 RP0,RP1
.org 0x269C
    LDX R0,[RP0] ; blocktris.c:2565      LDX R0,[RP0]
.org 0x269E
    LDI R1,0x00 ; blocktris.c:2566      LDI R1,0
.org 0x26A1
    OR R0,R1 ; blocktris.c:2567      OR R0,R1
.org 0x26A3
    LDI16 RP0,0x0000 ; blocktris.c:2568      LDI16 RP0,0
.org 0x26A7
    BNE +2 ; blocktris.c:2569      BNE +2
.org 0x26A9
    INC16 RP0 ; blocktris.c:2570      INC16 RP0
.org 0x26AB
    OR R0,R1 ; blocktris.c:2571      OR R0,R1
.org 0x26AD
    BEQ +10 ; blocktris.c:2572      BEQ L_313
.org 0x26AF
    LDI16 RP0,0x0000 ; blocktris.c:2574      LDI16 RP0,0x0000
.org 0x26B3
    LDI R1,0x00 ; blocktris.c:2575      LDI R1,0
.org 0x26B6
    STXI [RP3+3],R0 ; blocktris.c:2576      STXI [RP3+3],R0
.org 0x26B9
    LDXI R0,[RP3+2] ; blocktris.c:2579      LDXI R0,[RP3+2]
.org 0x26BC
    LDI R1,0x00 ; blocktris.c:2580      LDI R1,0
.org 0x26BF
    INC16 RP0 ; blocktris.c:2581      INC16 RP0
.org 0x26C1
    LDI R1,0x00 ; blocktris.c:2582      LDI R1,0
.org 0x26C4
    STXI [RP3+2],R0 ; blocktris.c:2583      STXI [RP3+2],R0
.org 0x26C7
    JR -89 ; blocktris.c:2584      JR L_310
.org 0x26C9
    LDXI R0,[RP3+3] ; blocktris.c:2587      LDXI R0,[RP3+3]
.org 0x26CC
    LDI R1,0x00 ; blocktris.c:2588      LDI R1,0
.org 0x26CF
    OR R0,R1 ; blocktris.c:2589      OR R0,R1
.org 0x26D1
    BNE +3 ; blocktris.c:2590      BNE +3
.org 0x26D3
    JMP 0x27BA ; blocktris.c:2591      JMP L_315
.org 0x26D6
    LDXI R0,[RP3+4] ; blocktris.c:2592      LDXI R0,[RP3+4]
.org 0x26D9
    LDI R1,0x00 ; blocktris.c:2593      LDI R1,0
.org 0x26DC
    INC16 RP0 ; blocktris.c:2594      INC16 RP0
.org 0x26DE
    LDI R1,0x00 ; blocktris.c:2595      LDI R1,0
.org 0x26E1
    STXI [RP3+4],R0 ; blocktris.c:2596      STXI [RP3+4],R0
.org 0x26E4
    LDXI16 RP0,[RP3+5] ; blocktris.c:2597      LDXI16 RP0,[RP3+5]
.org 0x26E7
    STXI16 [RP3+7],RP0 ; blocktris.c:2598      STXI16 [RP3+7],RP0
.org 0x26EA
    LDXI16 RP0,[RP3+7] ; blocktris.c:2600      LDXI16 RP0,[RP3+7]
.org 0x26ED
    LDI16 RP1,0x0000 ; blocktris.c:2601      LDI16 RP1,0x0000
.org 0x26F1
    CMP16 RP0,RP1 ; blocktris.c:2602      CMP16 RP0,RP1
.org 0x26F3
    BGT +3 ; blocktris.c:2603      BGT +3
.org 0x26F5
    JMP 0x2777 ; blocktris.c:2604      JMP L_321
.org 0x26F8
    LDI16 RP0,0x0000 ; blocktris.c:2605      LDI16 RP0,0x0000
.org 0x26FC
    LDI R1,0x00 ; blocktris.c:2606      LDI R1,0
.org 0x26FF
    STXI [RP3+2],R0 ; blocktris.c:2607      STXI [RP3+2],R0
.org 0x2702
    LDXI R0,[RP3+2] ; blocktris.c:2609      LDXI R0,[RP3+2]
.org 0x2705
    LDI R1,0x00 ; blocktris.c:2610      LDI R1,0
.org 0x2708
    LDI16 RP1,0x000A ; blocktris.c:2611      LDI16 RP1,0x000A
.org 0x270C
    CMP16 RP0,RP1 ; blocktris.c:2612      CMP16 RP0,RP1
.org 0x270E
    BGE +92 ; blocktris.c:2613      BGE L_325
.org 0x2710
    LDI16 RP0,0x835A ; blocktris.c:2615      LDI16 RP0,c_626F617264
.org 0x2714
    PUSH16 RP0 ; blocktris.c:2616      PUSH16 RP0
.org 0x2716
    LDXI16 RP0,[RP3+7] ; blocktris.c:2617      LDXI16 RP0,[RP3+7]
.org 0x2719
    LDI16 RP1,0x000A ; blocktris.c:2618      LDI16 RP1,0x000A
.org 0x271D
    CALL 0x3549 ; blocktris.c:2619      CALL __mul
.org 0x2720
    LDXI R2,[RP3+2] ; blocktris.c:2620      LDXI R2,[RP3+2]
.org 0x2723
    LDI R3,0x00 ; blocktris.c:2621      LDI R3,0
.org 0x2726
    ADD16 RP0,RP1 ; blocktris.c:2622      ADD16 RP0,RP1
.org 0x2728
    MOV16 RP1,RP0 ; blocktris.c:2623      MOV16 RP1,RP0
.org 0x272A
    POP16 RP0 ; blocktris.c:2624      POP16 RP0
.org 0x272C
    ADD16 RP0,RP1 ; blocktris.c:2625      ADD16 RP0,RP1
.org 0x272E
    PUSH16 RP0 ; blocktris.c:2626      PUSH16 RP0
.org 0x2730
    LDI16 RP0,0x835A ; blocktris.c:2627      LDI16 RP0,c_626F617264
.org 0x2734
    PUSH16 RP0 ; blocktris.c:2628      PUSH16 RP0
.org 0x2736
    LDXI16 RP0,[RP3+7] ; blocktris.c:2629      LDXI16 RP0,[RP3+7]
.org 0x2739
    DEC16 RP0 ; blocktris.c:2630      DEC16 RP0
.org 0x273B
    LDI16 RP1,0x000A ; blocktris.c:2631      LDI16 RP1,0x000A
.org 0x273F
    CALL 0x3549 ; blocktris.c:2632      CALL __mul
.org 0x2742
    LDXI R2,[RP3+2] ; blocktris.c:2633      LDXI R2,[RP3+2]
.org 0x2745
    LDI R3,0x00 ; blocktris.c:2634      LDI R3,0
.org 0x2748
    ADD16 RP0,RP1 ; blocktris.c:2635      ADD16 RP0,RP1
.org 0x274A
    MOV16 RP1,RP0 ; blocktris.c:2636      MOV16 RP1,RP0
.org 0x274C
    POP16 RP0 ; blocktris.c:2637      POP16 RP0
.org 0x274E
    ADD16 RP0,RP1 ; blocktris.c:2638      ADD16 RP0,RP1
.org 0x2750
    LDX R0,[RP0] ; blocktris.c:2639      LDX R0,[RP0]
.org 0x2752
    LDI R1,0x00 ; blocktris.c:2640      LDI R1,0
.org 0x2755
    LDI R1,0x00 ; blocktris.c:2641      LDI R1,0
.org 0x2758
    POP16 RP1 ; blocktris.c:2642      POP16 RP1
.org 0x275A
    STX [RP1],R0 ; blocktris.c:2643      STX [RP1],R0
.org 0x275C
    LDXI R0,[RP3+2] ; blocktris.c:2645      LDXI R0,[RP3+2]
.org 0x275F
    LDI R1,0x00 ; blocktris.c:2646      LDI R1,0
.org 0x2762
    INC16 RP0 ; blocktris.c:2647      INC16 RP0
.org 0x2764
    LDI R1,0x00 ; blocktris.c:2648      LDI R1,0
.org 0x2767
    STXI [RP3+2],R0 ; blocktris.c:2649      STXI [RP3+2],R0
.org 0x276A
    JR -106 ; blocktris.c:2650      JR L_323
.org 0x276C
    LDXI16 RP0,[RP3+7] ; blocktris.c:2654      LDXI16 RP0,[RP3+7]
.org 0x276F
    DEC16 RP0 ; blocktris.c:2655      DEC16 RP0
.org 0x2771
    STXI16 [RP3+7],RP0 ; blocktris.c:2656      STXI16 [RP3+7],RP0
.org 0x2774
    JMP 0x26EA ; blocktris.c:2657      JMP L_319
.org 0x2777
    LDI16 RP0,0x0000 ; blocktris.c:2660      LDI16 RP0,0x0000
.org 0x277B
    LDI R1,0x00 ; blocktris.c:2661      LDI R1,0
.org 0x277E
    STXI [RP3+2],R0 ; blocktris.c:2662      STXI [RP3+2],R0
.org 0x2781
    LDXI R0,[RP3+2] ; blocktris.c:2664      LDXI R0,[RP3+2]
.org 0x2784
    LDI R1,0x00 ; blocktris.c:2665      LDI R1,0
.org 0x2787
    LDI16 RP1,0x000A ; blocktris.c:2666      LDI16 RP1,0x000A
.org 0x278B
    CMP16 RP0,RP1 ; blocktris.c:2667      CMP16 RP0,RP1
.org 0x278D
    BGE +41 ; blocktris.c:2668      BGE L_329
.org 0x278F
    LDI16 RP0,0x835A ; blocktris.c:2670      LDI16 RP0,c_626F617264
.org 0x2793
    LDXI R2,[RP3+2] ; blocktris.c:2671      LDXI R2,[RP3+2]
.org 0x2796
    LDI R3,0x00 ; blocktris.c:2672      LDI R3,0
.org 0x2799
    ADD16 RP0,RP1 ; blocktris.c:2673      ADD16 RP0,RP1
.org 0x279B
    PUSH16 RP0 ; blocktris.c:2674      PUSH16 RP0
.org 0x279D
    LDI16 RP0,0x0000 ; blocktris.c:2675      LDI16 RP0,0x0000
.org 0x27A1
    LDI R1,0x00 ; blocktris.c:2676      LDI R1,0
.org 0x27A4
    POP16 RP1 ; blocktris.c:2677      POP16 RP1
.org 0x27A6
    STX [RP1],R0 ; blocktris.c:2678      STX [RP1],R0
.org 0x27A8
    LDXI R0,[RP3+2] ; blocktris.c:2680      LDXI R0,[RP3+2]
.org 0x27AB
    LDI R1,0x00 ; blocktris.c:2681      LDI R1,0
.org 0x27AE
    INC16 RP0 ; blocktris.c:2682      INC16 RP0
.org 0x27B0
    LDI R1,0x00 ; blocktris.c:2683      LDI R1,0
.org 0x27B3
    STXI [RP3+2],R0 ; blocktris.c:2684      STXI [RP3+2],R0
.org 0x27B6
    JR -55 ; blocktris.c:2685      JR L_327
.org 0x27B8
    JR +8 ; blocktris.c:2689      JR L_316
.org 0x27BA
    LDXI16 RP0,[RP3+5] ; blocktris.c:2691      LDXI16 RP0,[RP3+5]
.org 0x27BD
    DEC16 RP0 ; blocktris.c:2692      DEC16 RP0
.org 0x27BF
    STXI16 [RP3+5],RP0 ; blocktris.c:2693      STXI16 [RP3+5],RP0
.org 0x27C2
    JMP 0x264E ; blocktris.c:2697      JMP L_305
.org 0x27C5
    LDXI R0,[RP3+4] ; blocktris.c:2700      LDXI R0,[RP3+4]
.org 0x27C8
    LDI R1,0x00 ; blocktris.c:2701      LDI R1,0
.org 0x27CB
    OR R0,R1 ; blocktris.c:2702      OR R0,R1
.org 0x27CD
    BNE +3 ; blocktris.c:2703      BNE +3
.org 0x27CF
    JMP 0x28BE ; blocktris.c:2704      JMP L_330
.org 0x27D2
    LD16 RP0,[0x8501] ; blocktris.c:2705      LD16 RP0,[c_6C696E6573]
.org 0x27D6
    LDXI R2,[RP3+4] ; blocktris.c:2706      LDXI R2,[RP3+4]
.org 0x27D9
    LDI R3,0x00 ; blocktris.c:2707      LDI R3,0
.org 0x27DC
    ADD16 RP0,RP1 ; blocktris.c:2708      ADD16 RP0,RP1
.org 0x27DE
    ST16 [0x8501],RP0 ; blocktris.c:2709      ST16 [c_6C696E6573+0],RP0
.org 0x27E2
    LDXI R0,[RP3+4] ; blocktris.c:2710      LDXI R0,[RP3+4]
.org 0x27E5
    LDI R1,0x00 ; blocktris.c:2711      LDI R1,0
.org 0x27E8
    LDI16 RP1,0x0001 ; blocktris.c:2712      LDI16 RP1,0x0001
.org 0x27EC
    CMP16 RP0,RP1 ; blocktris.c:2713      CMP16 RP0,RP1
.org 0x27EE
    BNE +23 ; blocktris.c:2714      BNE L_333
.org 0x27F0
    LDI16 RP0,0x0028 ; blocktris.c:2716      LDI16 RP0,0x0028
.org 0x27F4
    LD R2,[0x84F6] ; blocktris.c:2717      LD R2,[c_6C6576656C]
.org 0x27F8
    LDI R3,0x00 ; blocktris.c:2718      LDI R3,0
.org 0x27FB
    CALL 0x3549 ; blocktris.c:2719      CALL __mul
.org 0x27FE
    PUSH16 RP0 ; blocktris.c:2720      PUSH16 RP0
.org 0x2800
    CALL 0x24A9 ; blocktris.c:2721      CALL c_6164645F73636F7265
.org 0x2803
    ADJSP +2 ; blocktris.c:2722      ADJSP +2
.org 0x2805
    JR +95 ; blocktris.c:2723      JR L_334
.org 0x2807
    LDXI R0,[RP3+4] ; blocktris.c:2725      LDXI R0,[RP3+4]
.org 0x280A
    LDI R1,0x00 ; blocktris.c:2726      LDI R1,0
.org 0x280D
    LDI16 RP1,0x0002 ; blocktris.c:2727      LDI16 RP1,0x0002
.org 0x2811
    CMP16 RP0,RP1 ; blocktris.c:2728      CMP16 RP0,RP1
.org 0x2813
    BNE +23 ; blocktris.c:2729      BNE L_335
.org 0x2815
    LDI16 RP0,0x0064 ; blocktris.c:2731      LDI16 RP0,0x0064
.org 0x2819
    LD R2,[0x84F6] ; blocktris.c:2732      LD R2,[c_6C6576656C]
.org 0x281D
    LDI R3,0x00 ; blocktris.c:2733      LDI R3,0
.org 0x2820
    CALL 0x3549 ; blocktris.c:2734      CALL __mul
.org 0x2823
    PUSH16 RP0 ; blocktris.c:2735      PUSH16 RP0
.org 0x2825
    CALL 0x24A9 ; blocktris.c:2736      CALL c_6164645F73636F7265
.org 0x2828
    ADJSP +2 ; blocktris.c:2737      ADJSP +2
.org 0x282A
    JR +58 ; blocktris.c:2738      JR L_336
.org 0x282C
    LDXI R0,[RP3+4] ; blocktris.c:2740      LDXI R0,[RP3+4]
.org 0x282F
    LDI R1,0x00 ; blocktris.c:2741      LDI R1,0
.org 0x2832
    LDI16 RP1,0x0003 ; blocktris.c:2742      LDI16 RP1,0x0003
.org 0x2836
    CMP16 RP0,RP1 ; blocktris.c:2743      CMP16 RP0,RP1
.org 0x2838
    BNE +23 ; blocktris.c:2744      BNE L_337
.org 0x283A
    LDI16 RP0,0x012C ; blocktris.c:2746      LDI16 RP0,0x012C
.org 0x283E
    LD R2,[0x84F6] ; blocktris.c:2747      LD R2,[c_6C6576656C]
.org 0x2842
    LDI R3,0x00 ; blocktris.c:2748      LDI R3,0
.org 0x2845
    CALL 0x3549 ; blocktris.c:2749      CALL __mul
.org 0x2848
    PUSH16 RP0 ; blocktris.c:2750      PUSH16 RP0
.org 0x284A
    CALL 0x24A9 ; blocktris.c:2751      CALL c_6164645F73636F7265
.org 0x284D
    ADJSP +2 ; blocktris.c:2752      ADJSP +2
.org 0x284F
    JR +21 ; blocktris.c:2753      JR L_338
.org 0x2851
    LDI16 RP0,0x04B0 ; blocktris.c:2755      LDI16 RP0,0x04B0
.org 0x2855
    LD R2,[0x84F6] ; blocktris.c:2756      LD R2,[c_6C6576656C]
.org 0x2859
    LDI R3,0x00 ; blocktris.c:2757      LDI R3,0
.org 0x285C
    CALL 0x3549 ; blocktris.c:2758      CALL __mul
.org 0x285F
    PUSH16 RP0 ; blocktris.c:2759      PUSH16 RP0
.org 0x2861
    CALL 0x24A9 ; blocktris.c:2760      CALL c_6164645F73636F7265
.org 0x2864
    ADJSP +2 ; blocktris.c:2761      ADJSP +2
.org 0x2866
    LD R0,[0x84F6] ; blocktris.c:2765      LD R0,[c_6C6576656C]
.org 0x286A
    LDI R1,0x00 ; blocktris.c:2766      LDI R1,0
.org 0x286D
    LDI16 RP1,0x0014 ; blocktris.c:2767      LDI16 RP1,0x0014
.org 0x2871
    CMP16 RP0,RP1 ; blocktris.c:2768      CMP16 RP0,RP1
.org 0x2873
    BGE +57 ; blocktris.c:2769      BGE L_339
.org 0x2875
    LD16 RP0,[0x8501] ; blocktris.c:2771      LD16 RP0,[c_6C696E6573]
.org 0x2879
    LDI16 RP1,0x000A ; blocktris.c:2772      LDI16 RP1,0x000A
.org 0x287D
    CALL 0x3583 ; blocktris.c:2773      CALL __udiv
.org 0x2880
    INC16 RP0 ; blocktris.c:2774      INC16 RP0
.org 0x2882
    LDI16 RP1,0x0014 ; blocktris.c:2775      LDI16 RP1,0x0014
.org 0x2886
    CMP16 RP0,RP1 ; blocktris.c:2776      CMP16 RP0,RP1
.org 0x2888
    BLS +13 ; blocktris.c:2777      BLS L_342
.org 0x288A
    LDI16 RP0,0x0014 ; blocktris.c:2779      LDI16 RP0,0x0014
.org 0x288E
    LDI R1,0x00 ; blocktris.c:2780      LDI R1,0
.org 0x2891
    ST [0x84F6],R0 ; blocktris.c:2781      ST [c_6C6576656C+0],R0
.org 0x2895
    JR +23 ; blocktris.c:2782      JR L_343
.org 0x2897
    LD16 RP0,[0x8501] ; blocktris.c:2784      LD16 RP0,[c_6C696E6573]
.org 0x289B
    LDI16 RP1,0x000A ; blocktris.c:2785      LDI16 RP1,0x000A
.org 0x289F
    CALL 0x3583 ; blocktris.c:2786      CALL __udiv
.org 0x28A2
    INC16 RP0 ; blocktris.c:2787      INC16 RP0
.org 0x28A4
    LDI R1,0x00 ; blocktris.c:2788      LDI R1,0
.org 0x28A7
    LDI R1,0x00 ; blocktris.c:2789      LDI R1,0
.org 0x28AA
    ST [0x84F6],R0 ; blocktris.c:2790      ST [c_6C6576656C+0],R0
.org 0x28AE
    LDI16 RP0,0x0003 ; blocktris.c:2794      LDI16 RP0,0x0003
.org 0x28B2
    LDI R1,0x00 ; blocktris.c:2795      LDI R1,0
.org 0x28B5
    PUSH16 RP0 ; blocktris.c:2796      PUSH16 RP0
.org 0x28B7
    CALL 0x1A6D ; blocktris.c:2797      CALL c_656666656374
.org 0x28BA
    ADJSP +2 ; blocktris.c:2798      ADJSP +2
.org 0x28BC
    JR +14 ; blocktris.c:2800      JR L_331
.org 0x28BE
    LDI16 RP0,0x0002 ; blocktris.c:2802      LDI16 RP0,0x0002
.org 0x28C2
    LDI R1,0x00 ; blocktris.c:2803      LDI R1,0
.org 0x28C5
    PUSH16 RP0 ; blocktris.c:2804      PUSH16 RP0
.org 0x28C7
    CALL 0x1A6D ; blocktris.c:2805      CALL c_656666656374
.org 0x28CA
    ADJSP +2 ; blocktris.c:2806      ADJSP +2
.org 0x28CC
    CALL 0x205A ; blocktris.c:2808      CALL c_687564
.org 0x28CF
    CALL 0x23D9 ; blocktris.c:2809      CALL c_737061776E
.org 0x28D2
    LDI16 RP0,0x0000 ; blocktris.c:2811      LDI16 RP0,0
.org 0x28D6
    LDI16 RP1,0x000E ; blocktris.c:2813      LDI16 RP1,14
.org 0x28DA
    ADD16 RP3,RP1 ; blocktris.c:2814      ADD16 RP3,RP1
.org 0x28DC
    RET ; blocktris.c:2815      RET
.org 0x28DD
    LDI16 RP1,0x000C ; blocktris.c:2819      LDI16 RP1,12
.org 0x28E1
    SUB16 RP3,RP1 ; blocktris.c:2820      SUB16 RP3,RP1
.org 0x28E3
    LDI16 RP1,0xA000 ; blocktris.c:2821      LDI16 RP1,0xA000
.org 0x28E7
    CMP16 RP3,RP1 ; blocktris.c:2822      CMP16 RP3,RP1
.org 0x28E9
    BHS +3 ; blocktris.c:2823      BHS +3
.org 0x28EB
    JMP 0x3546 ; blocktris.c:2824      JMP __frame_fault
.org 0x28EE
    LD16 RP0,[0x8505] ; blocktris.c:2826      LD16 RP0,[c_7078]
.org 0x28F2
    PUSH16 RP0 ; blocktris.c:2827      PUSH16 RP0
.org 0x28F4
    LD16 RP0,[0x8507] ; blocktris.c:2828      LD16 RP0,[c_7079]
.org 0x28F8
    INC16 RP0 ; blocktris.c:2829      INC16 RP0
.org 0x28FA
    PUSH16 RP0 ; blocktris.c:2830      PUSH16 RP0
.org 0x28FC
    LD R0,[0x84F2] ; blocktris.c:2831      LD R0,[c_726F74]
.org 0x2900
    LDI R1,0x00 ; blocktris.c:2832      LDI R1,0
.org 0x2903
    LDI R1,0x00 ; blocktris.c:2833      LDI R1,0
.org 0x2906
    PUSH16 RP0 ; blocktris.c:2834      PUSH16 RP0
.org 0x2908
    CALL 0x1ECB ; blocktris.c:2835      CALL c_66697473
.org 0x290B
    ADJSP +6 ; blocktris.c:2836      ADJSP +6
.org 0x290D
    OR R0,R1 ; blocktris.c:2837      OR R0,R1
.org 0x290F
    BEQ +12 ; blocktris.c:2838      BEQ L_347
.org 0x2911
    LD16 RP0,[0x8507] ; blocktris.c:2840      LD16 RP0,[c_7079]
.org 0x2915
    INC16 RP0 ; blocktris.c:2841      INC16 RP0
.org 0x2917
    ST16 [0x8507],RP0 ; blocktris.c:2842      ST16 [c_7079+0],RP0
.org 0x291B
    JR +3 ; blocktris.c:2843      JR L_348
.org 0x291D
    CALL 0x250D ; blocktris.c:2845      CALL c_6C6F636B
.org 0x2920
    LDI16 RP0,0x0000 ; blocktris.c:2848      LDI16 RP0,0
.org 0x2924
    LDI16 RP1,0x000C ; blocktris.c:2850      LDI16 RP1,12
.org 0x2928
    ADD16 RP3,RP1 ; blocktris.c:2851      ADD16 RP3,RP1
.org 0x292A
    RET ; blocktris.c:2852      RET
.org 0x292B
    LDI16 RP1,0x000C ; blocktris.c:2856      LDI16 RP1,12
.org 0x292F
    SUB16 RP3,RP1 ; blocktris.c:2857      SUB16 RP3,RP1
.org 0x2931
    LDI16 RP1,0xA000 ; blocktris.c:2858      LDI16 RP1,0xA000
.org 0x2935
    CMP16 RP3,RP1 ; blocktris.c:2859      CMP16 RP3,RP1
.org 0x2937
    BHS +3 ; blocktris.c:2860      BHS +3
.org 0x2939
    JMP 0x3546 ; blocktris.c:2861      JMP __frame_fault
.org 0x293C
    LD R0,[0x84F2] ; blocktris.c:2864      LD R0,[c_726F74]
.org 0x2940
    LDI R1,0x00 ; blocktris.c:2865      LDI R1,0
.org 0x2943
    INC16 RP0 ; blocktris.c:2866      INC16 RP0
.org 0x2945
    ANDI R0,0x03 ; blocktris.c:2867      ANDI R0,3
.org 0x2948
    LDI R1,0x00 ; blocktris.c:2868      LDI R1,0
.org 0x294B
    LDI R1,0x00 ; blocktris.c:2869      LDI R1,0
.org 0x294E
    LDI R1,0x00 ; blocktris.c:2870      LDI R1,0
.org 0x2951
    STXI [RP3+0],R0 ; blocktris.c:2871      STXI [RP3+0],R0
.org 0x2954
    LD16 RP0,[0x8505] ; blocktris.c:2872      LD16 RP0,[c_7078]
.org 0x2958
    PUSH16 RP0 ; blocktris.c:2873      PUSH16 RP0
.org 0x295A
    LD16 RP0,[0x8507] ; blocktris.c:2874      LD16 RP0,[c_7079]
.org 0x295E
    PUSH16 RP0 ; blocktris.c:2875      PUSH16 RP0
.org 0x2960
    LDXI R0,[RP3+0] ; blocktris.c:2876      LDXI R0,[RP3+0]
.org 0x2963
    LDI R1,0x00 ; blocktris.c:2877      LDI R1,0
.org 0x2966
    LDI R1,0x00 ; blocktris.c:2878      LDI R1,0
.org 0x2969
    PUSH16 RP0 ; blocktris.c:2879      PUSH16 RP0
.org 0x296B
    CALL 0x1ECB ; blocktris.c:2880      CALL c_66697473
.org 0x296E
    ADJSP +6 ; blocktris.c:2881      ADJSP +6
.org 0x2970
    OR R0,R1 ; blocktris.c:2882      OR R0,R1
.org 0x2972
    BEQ +16 ; blocktris.c:2883      BEQ L_353
.org 0x2974
    LDXI R0,[RP3+0] ; blocktris.c:2885      LDXI R0,[RP3+0]
.org 0x2977
    LDI R1,0x00 ; blocktris.c:2886      LDI R1,0
.org 0x297A
    LDI R1,0x00 ; blocktris.c:2887      LDI R1,0
.org 0x297D
    ST [0x84F2],R0 ; blocktris.c:2888      ST [c_726F74+0],R0
.org 0x2981
    JMP 0x2A80 ; blocktris.c:2889      JMP L_354
.org 0x2984
    LD16 RP0,[0x8505] ; blocktris.c:2891      LD16 RP0,[c_7078]
.org 0x2988
    DEC16 RP0 ; blocktris.c:2892      DEC16 RP0
.org 0x298A
    PUSH16 RP0 ; blocktris.c:2893      PUSH16 RP0
.org 0x298C
    LD16 RP0,[0x8507] ; blocktris.c:2894      LD16 RP0,[c_7079]
.org 0x2990
    PUSH16 RP0 ; blocktris.c:2895      PUSH16 RP0
.org 0x2992
    LDXI R0,[RP3+0] ; blocktris.c:2896      LDXI R0,[RP3+0]
.org 0x2995
    LDI R1,0x00 ; blocktris.c:2897      LDI R1,0
.org 0x2998
    LDI R1,0x00 ; blocktris.c:2898      LDI R1,0
.org 0x299B
    PUSH16 RP0 ; blocktris.c:2899      PUSH16 RP0
.org 0x299D
    CALL 0x1ECB ; blocktris.c:2900      CALL c_66697473
.org 0x29A0
    ADJSP +6 ; blocktris.c:2901      ADJSP +6
.org 0x29A2
    OR R0,R1 ; blocktris.c:2902      OR R0,R1
.org 0x29A4
    BEQ +26 ; blocktris.c:2903      BEQ L_355
.org 0x29A6
    LD16 RP0,[0x8505] ; blocktris.c:2905      LD16 RP0,[c_7078]
.org 0x29AA
    DEC16 RP0 ; blocktris.c:2906      DEC16 RP0
.org 0x29AC
    ST16 [0x8505],RP0 ; blocktris.c:2907      ST16 [c_7078+0],RP0
.org 0x29B0
    LDXI R0,[RP3+0] ; blocktris.c:2908      LDXI R0,[RP3+0]
.org 0x29B3
    LDI R1,0x00 ; blocktris.c:2909      LDI R1,0
.org 0x29B6
    LDI R1,0x00 ; blocktris.c:2910      LDI R1,0
.org 0x29B9
    ST [0x84F2],R0 ; blocktris.c:2911      ST [c_726F74+0],R0
.org 0x29BD
    JMP 0x2A80 ; blocktris.c:2913      JMP L_356
.org 0x29C0
    LD16 RP0,[0x8505] ; blocktris.c:2915      LD16 RP0,[c_7078]
.org 0x29C4
    INC16 RP0 ; blocktris.c:2916      INC16 RP0
.org 0x29C6
    PUSH16 RP0 ; blocktris.c:2917      PUSH16 RP0
.org 0x29C8
    LD16 RP0,[0x8507] ; blocktris.c:2918      LD16 RP0,[c_7079]
.org 0x29CC
    PUSH16 RP0 ; blocktris.c:2919      PUSH16 RP0
.org 0x29CE
    LDXI R0,[RP3+0] ; blocktris.c:2920      LDXI R0,[RP3+0]
.org 0x29D1
    LDI R1,0x00 ; blocktris.c:2921      LDI R1,0
.org 0x29D4
    LDI R1,0x00 ; blocktris.c:2922      LDI R1,0
.org 0x29D7
    PUSH16 RP0 ; blocktris.c:2923      PUSH16 RP0
.org 0x29D9
    CALL 0x1ECB ; blocktris.c:2924      CALL c_66697473
.org 0x29DC
    ADJSP +6 ; blocktris.c:2925      ADJSP +6
.org 0x29DE
    OR R0,R1 ; blocktris.c:2926      OR R0,R1
.org 0x29E0
    BEQ +26 ; blocktris.c:2927      BEQ L_358
.org 0x29E2
    LD16 RP0,[0x8505] ; blocktris.c:2929      LD16 RP0,[c_7078]
.org 0x29E6
    INC16 RP0 ; blocktris.c:2930      INC16 RP0
.org 0x29E8
    ST16 [0x8505],RP0 ; blocktris.c:2931      ST16 [c_7078+0],RP0
.org 0x29EC
    LDXI R0,[RP3+0] ; blocktris.c:2932      LDXI R0,[RP3+0]
.org 0x29EF
    LDI R1,0x00 ; blocktris.c:2933      LDI R1,0
.org 0x29F2
    LDI R1,0x00 ; blocktris.c:2934      LDI R1,0
.org 0x29F5
    ST [0x84F2],R0 ; blocktris.c:2935      ST [c_726F74+0],R0
.org 0x29F9
    JMP 0x2A80 ; blocktris.c:2937      JMP L_359
.org 0x29FC
    LD16 RP0,[0x8505] ; blocktris.c:2939      LD16 RP0,[c_7078]
.org 0x2A00
    DEC16 RP0 ; blocktris.c:2940      DEC16 RP0
.org 0x2A02
    DEC16 RP0 ; blocktris.c:2941      DEC16 RP0
.org 0x2A04
    PUSH16 RP0 ; blocktris.c:2942      PUSH16 RP0
.org 0x2A06
    LD16 RP0,[0x8507] ; blocktris.c:2943      LD16 RP0,[c_7079]
.org 0x2A0A
    PUSH16 RP0 ; blocktris.c:2944      PUSH16 RP0
.org 0x2A0C
    LDXI R0,[RP3+0] ; blocktris.c:2945      LDXI R0,[RP3+0]
.org 0x2A0F
    LDI R1,0x00 ; blocktris.c:2946      LDI R1,0
.org 0x2A12
    LDI R1,0x00 ; blocktris.c:2947      LDI R1,0
.org 0x2A15
    PUSH16 RP0 ; blocktris.c:2948      PUSH16 RP0
.org 0x2A17
    CALL 0x1ECB ; blocktris.c:2949      CALL c_66697473
.org 0x2A1A
    ADJSP +6 ; blocktris.c:2950      ADJSP +6
.org 0x2A1C
    OR R0,R1 ; blocktris.c:2951      OR R0,R1
.org 0x2A1E
    BEQ +27 ; blocktris.c:2952      BEQ L_361
.org 0x2A20
    LD16 RP0,[0x8505] ; blocktris.c:2954      LD16 RP0,[c_7078]
.org 0x2A24
    DEC16 RP0 ; blocktris.c:2955      DEC16 RP0
.org 0x2A26
    DEC16 RP0 ; blocktris.c:2956      DEC16 RP0
.org 0x2A28
    ST16 [0x8505],RP0 ; blocktris.c:2957      ST16 [c_7078+0],RP0
.org 0x2A2C
    LDXI R0,[RP3+0] ; blocktris.c:2958      LDXI R0,[RP3+0]
.org 0x2A2F
    LDI R1,0x00 ; blocktris.c:2959      LDI R1,0
.org 0x2A32
    LDI R1,0x00 ; blocktris.c:2960      LDI R1,0
.org 0x2A35
    ST [0x84F2],R0 ; blocktris.c:2961      ST [c_726F74+0],R0
.org 0x2A39
    JR +69 ; blocktris.c:2963      JR L_362
.org 0x2A3B
    LD16 RP0,[0x8505] ; blocktris.c:2965      LD16 RP0,[c_7078]
.org 0x2A3F
    INC16 RP0 ; blocktris.c:2966      INC16 RP0
.org 0x2A41
    INC16 RP0 ; blocktris.c:2967      INC16 RP0
.org 0x2A43
    PUSH16 RP0 ; blocktris.c:2968      PUSH16 RP0
.org 0x2A45
    LD16 RP0,[0x8507] ; blocktris.c:2969      LD16 RP0,[c_7079]
.org 0x2A49
    PUSH16 RP0 ; blocktris.c:2970      PUSH16 RP0
.org 0x2A4B
    LDXI R0,[RP3+0] ; blocktris.c:2971      LDXI R0,[RP3+0]
.org 0x2A4E
    LDI R1,0x00 ; blocktris.c:2972      LDI R1,0
.org 0x2A51
    LDI R1,0x00 ; blocktris.c:2973      LDI R1,0
.org 0x2A54
    PUSH16 RP0 ; blocktris.c:2974      PUSH16 RP0
.org 0x2A56
    CALL 0x1ECB ; blocktris.c:2975      CALL c_66697473
.org 0x2A59
    ADJSP +6 ; blocktris.c:2976      ADJSP +6
.org 0x2A5B
    OR R0,R1 ; blocktris.c:2977      OR R0,R1
.org 0x2A5D
    BEQ +27 ; blocktris.c:2978      BEQ L_364
.org 0x2A5F
    LD16 RP0,[0x8505] ; blocktris.c:2980      LD16 RP0,[c_7078]
.org 0x2A63
    INC16 RP0 ; blocktris.c:2981      INC16 RP0
.org 0x2A65
    INC16 RP0 ; blocktris.c:2982      INC16 RP0
.org 0x2A67
    ST16 [0x8505],RP0 ; blocktris.c:2983      ST16 [c_7078+0],RP0
.org 0x2A6B
    LDXI R0,[RP3+0] ; blocktris.c:2984      LDXI R0,[RP3+0]
.org 0x2A6E
    LDI R1,0x00 ; blocktris.c:2985      LDI R1,0
.org 0x2A71
    LDI R1,0x00 ; blocktris.c:2986      LDI R1,0
.org 0x2A74
    ST [0x84F2],R0 ; blocktris.c:2987      ST [c_726F74+0],R0
.org 0x2A78
    JR +6 ; blocktris.c:2989      JR L_365
.org 0x2A7A
    LDI16 RP0,0x0000 ; blocktris.c:2991      LDI16 RP0,0
.org 0x2A7E
    JR +18 ; blocktris.c:2992      JR L_349
.org 0x2A80
    LDI16 RP0,0x0001 ; blocktris.c:2998      LDI16 RP0,0x0001
.org 0x2A84
    LDI R1,0x00 ; blocktris.c:2999      LDI R1,0
.org 0x2A87
    PUSH16 RP0 ; blocktris.c:3000      PUSH16 RP0
.org 0x2A89
    CALL 0x1A6D ; blocktris.c:3001      CALL c_656666656374
.org 0x2A8C
    ADJSP +2 ; blocktris.c:3002      ADJSP +2
.org 0x2A8E
    LDI16 RP0,0x0000 ; blocktris.c:3004      LDI16 RP0,0
.org 0x2A92
    LDI16 RP1,0x000C ; blocktris.c:3006      LDI16 RP1,12
.org 0x2A96
    ADD16 RP3,RP1 ; blocktris.c:3007      ADD16 RP3,RP1
.org 0x2A98
    RET ; blocktris.c:3008      RET
.org 0x2A99
    LDI16 RP1,0x000C ; blocktris.c:3012      LDI16 RP1,12
.org 0x2A9D
    SUB16 RP3,RP1 ; blocktris.c:3013      SUB16 RP3,RP1
.org 0x2A9F
    LDI16 RP1,0xA000 ; blocktris.c:3014      LDI16 RP1,0xA000
.org 0x2AA3
    CMP16 RP3,RP1 ; blocktris.c:3015      CMP16 RP3,RP1
.org 0x2AA5
    BHS +3 ; blocktris.c:3016      BHS +3
.org 0x2AA7
    JMP 0x3546 ; blocktris.c:3017      JMP __frame_fault
.org 0x2AAA
    CALL 0x1A0E ; blocktris.c:3021      CALL c_73696C656E6365
.org 0x2AAD
    CALL 0x1629 ; blocktris.c:3022      CALL c_626C616E6B
.org 0x2AB0
    LDI16 RP0,0x0000 ; blocktris.c:3023      LDI16 RP0,0x0000
.org 0x2AB4
    STXI16 [RP3+0],RP0 ; blocktris.c:3024      STXI16 [RP3+0],RP0
.org 0x2AB7
    LDXI16 RP0,[RP3+0] ; blocktris.c:3026      LDXI16 RP0,[RP3+0]
.org 0x2ABA
    LDI16 RP1,0x00C8 ; blocktris.c:3027      LDI16 RP1,0x00C8
.org 0x2ABE
    CMP16 RP0,RP1 ; blocktris.c:3028      CMP16 RP0,RP1
.org 0x2AC0
    BHS +54 ; blocktris.c:3029      BHS L_375
.org 0x2AC2
    LDI16 RP0,0x835A ; blocktris.c:3031      LDI16 RP0,c_626F617264
.org 0x2AC6
    LDXI16 RP1,[RP3+0] ; blocktris.c:3032      LDXI16 RP1,[RP3+0]
.org 0x2AC9
    ADD16 RP0,RP1 ; blocktris.c:3033      ADD16 RP0,RP1
.org 0x2ACB
    PUSH16 RP0 ; blocktris.c:3034      PUSH16 RP0
.org 0x2ACD
    LDI16 RP0,0x0000 ; blocktris.c:3035      LDI16 RP0,0x0000
.org 0x2AD1
    LDI R1,0x00 ; blocktris.c:3036      LDI R1,0
.org 0x2AD4
    POP16 RP1 ; blocktris.c:3037      POP16 RP1
.org 0x2AD6
    STX [RP1],R0 ; blocktris.c:3038      STX [RP1],R0
.org 0x2AD8
    LDI16 RP0,0x8422 ; blocktris.c:3039      LDI16 RP0,c_73686F776E
.org 0x2ADC
    LDXI16 RP1,[RP3+0] ; blocktris.c:3040      LDXI16 RP1,[RP3+0]
.org 0x2ADF
    ADD16 RP0,RP1 ; blocktris.c:3041      ADD16 RP0,RP1
.org 0x2AE1
    PUSH16 RP0 ; blocktris.c:3042      PUSH16 RP0
.org 0x2AE3
    LDI16 RP0,0x00FF ; blocktris.c:3043      LDI16 RP0,0x00FF
.org 0x2AE7
    LDI R1,0x00 ; blocktris.c:3044      LDI R1,0
.org 0x2AEA
    POP16 RP1 ; blocktris.c:3045      POP16 RP1
.org 0x2AEC
    STX [RP1],R0 ; blocktris.c:3046      STX [RP1],R0
.org 0x2AEE
    LDXI16 RP0,[RP3+0] ; blocktris.c:3049      LDXI16 RP0,[RP3+0]
.org 0x2AF1
    INC16 RP0 ; blocktris.c:3050      INC16 RP0
.org 0x2AF3
    STXI16 [RP3+0],RP0 ; blocktris.c:3051      STXI16 [RP3+0],RP0
.org 0x2AF6
    JR -65 ; blocktris.c:3052      JR L_373
.org 0x2AF8
    LDI16 RP0,0x0000 ; blocktris.c:3055      LDI16 RP0,0x0000
.org 0x2AFC
    ST16 [0x84FF],RP0 ; blocktris.c:3056      ST16 [c_73636F7265+0],RP0
.org 0x2B00
    LDI16 RP0,0x0000 ; blocktris.c:3057      LDI16 RP0,0x0000
.org 0x2B04
    ST16 [0x8501],RP0 ; blocktris.c:3058      ST16 [c_6C696E6573+0],RP0
.org 0x2B08
    LDI16 RP0,0x0001 ; blocktris.c:3059      LDI16 RP0,0x0001
.org 0x2B0C
    LDI R1,0x00 ; blocktris.c:3060      LDI R1,0
.org 0x2B0F
    ST [0x84F6],R0 ; blocktris.c:3061      ST [c_6C6576656C+0],R0
.org 0x2B13
    LDI16 RP0,0x0007 ; blocktris.c:3062      LDI16 RP0,0x0007
.org 0x2B17
    LDI R1,0x00 ; blocktris.c:3063      LDI R1,0
.org 0x2B1A
    ST [0x84F4],R0 ; blocktris.c:3064      ST [c_6261675F706F73+0],R0
.org 0x2B1E
    CALL 0x1CF1 ; blocktris.c:3065      CALL c_74616B65
.org 0x2B21
    LDI R1,0x00 ; blocktris.c:3066      LDI R1,0
.org 0x2B24
    ST [0x84F3],R0 ; blocktris.c:3067      ST [c_6E6578745F7069656365+0],R0
.org 0x2B28
    LDI16 RP0,0x0001 ; blocktris.c:3068      LDI16 RP0,0x0001
.org 0x2B2C
    LDI R1,0x00 ; blocktris.c:3069      LDI R1,0
.org 0x2B2F
    ST [0x84F5],R0 ; blocktris.c:3070      ST [c_7374617465+0],R0
.org 0x2B33
    LDI16 RP0,0x0000 ; blocktris.c:3071      LDI16 RP0,0x0000
.org 0x2B37
    LDI R1,0x00 ; blocktris.c:3072      LDI R1,0
.org 0x2B3A
    ST [0x84FC],R0 ; blocktris.c:3073      ST [c_73746570+0],R0
.org 0x2B3E
    LDI16 RP0,0x0000 ; blocktris.c:3074      LDI16 RP0,0x0000
.org 0x2B42
    LDI R1,0x00 ; blocktris.c:3075      LDI R1,0
.org 0x2B45
    ST [0x84FD],R0 ; blocktris.c:3076      ST [c_6D636C6F636B+0],R0
.org 0x2B49
    LDI16 RP0,0x000A ; blocktris.c:3077      LDI16 RP0,0x000A
.org 0x2B4D
    LDI R1,0x00 ; blocktris.c:3078      LDI R1,0
.org 0x2B50
    PUSH16 RP0 ; blocktris.c:3079      PUSH16 RP0
.org 0x2B52
    LDI16 RP0,0x0002 ; blocktris.c:3080      LDI16 RP0,0x0002
.org 0x2B56
    LDI R1,0x00 ; blocktris.c:3081      LDI R1,0
.org 0x2B59
    PUSH16 RP0 ; blocktris.c:3082      PUSH16 RP0
.org 0x2B5B
    LDI16 RP0,0x35E2 ; blocktris.c:3083      LDI16 RP0,str_3
.org 0x2B5F
    PUSH16 RP0 ; blocktris.c:3084      PUSH16 RP0
.org 0x2B61
    CALL 0x1298 ; blocktris.c:3085      CALL c_746578745F6174
.org 0x2B64
    ADJSP +6 ; blocktris.c:3086      ADJSP +6
.org 0x2B66
    LDI16 RP0,0x0017 ; blocktris.c:3087      LDI16 RP0,0x0017
.org 0x2B6A
    LDI R1,0x00 ; blocktris.c:3088      LDI R1,0
.org 0x2B6D
    PUSH16 RP0 ; blocktris.c:3089      PUSH16 RP0
.org 0x2B6F
    LDI16 RP0,0x0004 ; blocktris.c:3090      LDI16 RP0,0x0004
.org 0x2B73
    LDI R1,0x00 ; blocktris.c:3091      LDI R1,0
.org 0x2B76
    PUSH16 RP0 ; blocktris.c:3092      PUSH16 RP0
.org 0x2B78
    LDI16 RP0,0x35ED ; blocktris.c:3093      LDI16 RP0,str_4
.org 0x2B7C
    PUSH16 RP0 ; blocktris.c:3094      PUSH16 RP0
.org 0x2B7E
    CALL 0x1298 ; blocktris.c:3095      CALL c_746578745F6174
.org 0x2B81
    ADJSP +6 ; blocktris.c:3096      ADJSP +6
.org 0x2B83
    LDI16 RP0,0x0017 ; blocktris.c:3097      LDI16 RP0,0x0017
.org 0x2B87
    LDI R1,0x00 ; blocktris.c:3098      LDI R1,0
.org 0x2B8A
    PUSH16 RP0 ; blocktris.c:3099      PUSH16 RP0
.org 0x2B8C
    LDI16 RP0,0x0008 ; blocktris.c:3100      LDI16 RP0,0x0008
.org 0x2B90
    LDI R1,0x00 ; blocktris.c:3101      LDI R1,0
.org 0x2B93
    PUSH16 RP0 ; blocktris.c:3102      PUSH16 RP0
.org 0x2B95
    LDI16 RP0,0x35F3 ; blocktris.c:3103      LDI16 RP0,str_5
.org 0x2B99
    PUSH16 RP0 ; blocktris.c:3104      PUSH16 RP0
.org 0x2B9B
    CALL 0x1298 ; blocktris.c:3105      CALL c_746578745F6174
.org 0x2B9E
    ADJSP +6 ; blocktris.c:3106      ADJSP +6
.org 0x2BA0
    LDI16 RP0,0x0017 ; blocktris.c:3107      LDI16 RP0,0x0017
.org 0x2BA4
    LDI R1,0x00 ; blocktris.c:3108      LDI R1,0
.org 0x2BA7
    PUSH16 RP0 ; blocktris.c:3109      PUSH16 RP0
.org 0x2BA9
    LDI16 RP0,0x000C ; blocktris.c:3110      LDI16 RP0,0x000C
.org 0x2BAD
    LDI R1,0x00 ; blocktris.c:3111      LDI R1,0
.org 0x2BB0
    PUSH16 RP0 ; blocktris.c:3112      PUSH16 RP0
.org 0x2BB2
    LDI16 RP0,0x35F9 ; blocktris.c:3113      LDI16 RP0,str_6
.org 0x2BB6
    PUSH16 RP0 ; blocktris.c:3114      PUSH16 RP0
.org 0x2BB8
    CALL 0x1298 ; blocktris.c:3115      CALL c_746578745F6174
.org 0x2BBB
    ADJSP +6 ; blocktris.c:3116      ADJSP +6
.org 0x2BBD
    LDI16 RP0,0x0017 ; blocktris.c:3117      LDI16 RP0,0x0017
.org 0x2BC1
    LDI R1,0x00 ; blocktris.c:3118      LDI R1,0
.org 0x2BC4
    PUSH16 RP0 ; blocktris.c:3119      PUSH16 RP0
.org 0x2BC6
    LDI16 RP0,0x0010 ; blocktris.c:3120      LDI16 RP0,0x0010
.org 0x2BCA
    LDI R1,0x00 ; blocktris.c:3121      LDI R1,0
.org 0x2BCD
    PUSH16 RP0 ; blocktris.c:3122      PUSH16 RP0
.org 0x2BCF
    LDI16 RP0,0x35FF ; blocktris.c:3123      LDI16 RP0,str_7
.org 0x2BD3
    PUSH16 RP0 ; blocktris.c:3124      PUSH16 RP0
.org 0x2BD5
    CALL 0x1298 ; blocktris.c:3125      CALL c_746578745F6174
.org 0x2BD8
    ADJSP +6 ; blocktris.c:3126      ADJSP +6
.org 0x2BDA
    LDI16 RP0,0x0017 ; blocktris.c:3127      LDI16 RP0,0x0017
.org 0x2BDE
    LDI R1,0x00 ; blocktris.c:3128      LDI R1,0
.org 0x2BE1
    PUSH16 RP0 ; blocktris.c:3129      PUSH16 RP0
.org 0x2BE3
    LDI16 RP0,0x0015 ; blocktris.c:3130      LDI16 RP0,0x0015
.org 0x2BE7
    LDI R1,0x00 ; blocktris.c:3131      LDI R1,0
.org 0x2BEA
    PUSH16 RP0 ; blocktris.c:3132      PUSH16 RP0
.org 0x2BEC
    LDI16 RP0,0x3604 ; blocktris.c:3133      LDI16 RP0,str_8
.org 0x2BF0
    PUSH16 RP0 ; blocktris.c:3134      PUSH16 RP0
.org 0x2BF2
    CALL 0x1298 ; blocktris.c:3135      CALL c_746578745F6174
.org 0x2BF5
    ADJSP +6 ; blocktris.c:3136      ADJSP +6
.org 0x2BF7
    LDI16 RP0,0x0003 ; blocktris.c:3137      LDI16 RP0,0x0003
.org 0x2BFB
    LDI R1,0x00 ; blocktris.c:3138      LDI R1,0
.org 0x2BFE
    PUSH16 RP0 ; blocktris.c:3139      PUSH16 RP0
.org 0x2C00
    LDI16 RP0,0x001B ; blocktris.c:3140      LDI16 RP0,0x001B
.org 0x2C04
    LDI R1,0x00 ; blocktris.c:3141      LDI R1,0
.org 0x2C07
    PUSH16 RP0 ; blocktris.c:3142      PUSH16 RP0
.org 0x2C09
    LDI16 RP0,0x3609 ; blocktris.c:3143      LDI16 RP0,str_9
.org 0x2C0D
    PUSH16 RP0 ; blocktris.c:3144      PUSH16 RP0
.org 0x2C0F
    CALL 0x1298 ; blocktris.c:3145      CALL c_746578745F6174
.org 0x2C12
    ADJSP +6 ; blocktris.c:3146      ADJSP +6
.org 0x2C14
    LDI16 RP0,0x0003 ; blocktris.c:3147      LDI16 RP0,0x0003
.org 0x2C18
    LDI R1,0x00 ; blocktris.c:3148      LDI R1,0
.org 0x2C1B
    PUSH16 RP0 ; blocktris.c:3149      PUSH16 RP0
.org 0x2C1D
    LDI16 RP0,0x001C ; blocktris.c:3150      LDI16 RP0,0x001C
.org 0x2C21
    LDI R1,0x00 ; blocktris.c:3151      LDI R1,0
.org 0x2C24
    PUSH16 RP0 ; blocktris.c:3152      PUSH16 RP0
.org 0x2C26
    LDI16 RP0,0x3620 ; blocktris.c:3153      LDI16 RP0,str_10
.org 0x2C2A
    PUSH16 RP0 ; blocktris.c:3154      PUSH16 RP0
.org 0x2C2C
    CALL 0x1298 ; blocktris.c:3155      CALL c_746578745F6174
.org 0x2C2F
    ADJSP +6 ; blocktris.c:3156      ADJSP +6
.org 0x2C31
    LDI16 RP0,0x0004 ; blocktris.c:3157      LDI16 RP0,0x0004
.org 0x2C35
    LDI R1,0x00 ; blocktris.c:3158      LDI R1,0
.org 0x2C38
    STXI [RP3+2],R0 ; blocktris.c:3159      STXI [RP3+2],R0
.org 0x2C3B
    LDXI R0,[RP3+2] ; blocktris.c:3161      LDXI R0,[RP3+2]
.org 0x2C3E
    LDI R1,0x00 ; blocktris.c:3162      LDI R1,0
.org 0x2C41
    LDI16 RP1,0x001A ; blocktris.c:3163      LDI16 RP1,0x001A
.org 0x2C45
    CMP16 RP0,RP1 ; blocktris.c:3164      CMP16 RP0,RP1
.org 0x2C47
    BGE +84 ; blocktris.c:3165      BGE L_380
.org 0x2C49
    LDI16 RP0,0x0009 ; blocktris.c:3167      LDI16 RP0,0x0009
.org 0x2C4D
    LDI R1,0x00 ; blocktris.c:3168      LDI R1,0
.org 0x2C50
    PUSH16 RP0 ; blocktris.c:3169      PUSH16 RP0
.org 0x2C52
    LDXI R0,[RP3+2] ; blocktris.c:3170      LDXI R0,[RP3+2]
.org 0x2C55
    LDI R1,0x00 ; blocktris.c:3171      LDI R1,0
.org 0x2C58
    LDI R1,0x00 ; blocktris.c:3172      LDI R1,0
.org 0x2C5B
    PUSH16 RP0 ; blocktris.c:3173      PUSH16 RP0
.org 0x2C5D
    LDI16 RP0,0x0009 ; blocktris.c:3174      LDI16 RP0,0x0009
.org 0x2C61
    LDI R1,0x00 ; blocktris.c:3175      LDI R1,0
.org 0x2C64
    PUSH16 RP0 ; blocktris.c:3176      PUSH16 RP0
.org 0x2C66
    CALL 0x15B5 ; blocktris.c:3177      CALL c_707574
.org 0x2C69
    ADJSP +6 ; blocktris.c:3178      ADJSP +6
.org 0x2C6B
    LDI16 RP0,0x0014 ; blocktris.c:3179      LDI16 RP0,0x0014
.org 0x2C6F
    LDI R1,0x00 ; blocktris.c:3180      LDI R1,0
.org 0x2C72
    PUSH16 RP0 ; blocktris.c:3181      PUSH16 RP0
.org 0x2C74
    LDXI R0,[RP3+2] ; blocktris.c:3182      LDXI R0,[RP3+2]
.org 0x2C77
    LDI R1,0x00 ; blocktris.c:3183      LDI R1,0
.org 0x2C7A
    LDI R1,0x00 ; blocktris.c:3184      LDI R1,0
.org 0x2C7D
    PUSH16 RP0 ; blocktris.c:3185      PUSH16 RP0
.org 0x2C7F
    LDI16 RP0,0x0009 ; blocktris.c:3186      LDI16 RP0,0x0009
.org 0x2C83
    LDI R1,0x00 ; blocktris.c:3187      LDI R1,0
.org 0x2C86
    PUSH16 RP0 ; blocktris.c:3188      PUSH16 RP0
.org 0x2C88
    CALL 0x15B5 ; blocktris.c:3189      CALL c_707574
.org 0x2C8B
    ADJSP +6 ; blocktris.c:3190      ADJSP +6
.org 0x2C8D
    LDXI R0,[RP3+2] ; blocktris.c:3193      LDXI R0,[RP3+2]
.org 0x2C90
    LDI R1,0x00 ; blocktris.c:3194      LDI R1,0
.org 0x2C93
    INC16 RP0 ; blocktris.c:3195      INC16 RP0
.org 0x2C95
    LDI R1,0x00 ; blocktris.c:3196      LDI R1,0
.org 0x2C98
    STXI [RP3+2],R0 ; blocktris.c:3197      STXI [RP3+2],R0
.org 0x2C9B
    JR -98 ; blocktris.c:3198      JR L_378
.org 0x2C9D
    LDI16 RP0,0x000A ; blocktris.c:3201      LDI16 RP0,0x000A
.org 0x2CA1
    LDI R1,0x00 ; blocktris.c:3202      LDI R1,0
.org 0x2CA4
    STXI [RP3+2],R0 ; blocktris.c:3203      STXI [RP3+2],R0
.org 0x2CA7
    LDXI R0,[RP3+2] ; blocktris.c:3205      LDXI R0,[RP3+2]
.org 0x2CAA
    LDI R1,0x00 ; blocktris.c:3206      LDI R1,0
.org 0x2CAD
    LDI16 RP1,0x0014 ; blocktris.c:3207      LDI16 RP1,0x0014
.org 0x2CB1
    CMP16 RP0,RP1 ; blocktris.c:3208      CMP16 RP0,RP1
.org 0x2CB3
    BGE +50 ; blocktris.c:3209      BGE L_385
.org 0x2CB5
    LDXI R0,[RP3+2] ; blocktris.c:3211      LDXI R0,[RP3+2]
.org 0x2CB8
    LDI R1,0x00 ; blocktris.c:3212      LDI R1,0
.org 0x2CBB
    LDI R1,0x00 ; blocktris.c:3213      LDI R1,0
.org 0x2CBE
    PUSH16 RP0 ; blocktris.c:3214      PUSH16 RP0
.org 0x2CC0
    LDI16 RP0,0x0019 ; blocktris.c:3215      LDI16 RP0,0x0019
.org 0x2CC4
    LDI R1,0x00 ; blocktris.c:3216      LDI R1,0
.org 0x2CC7
    PUSH16 RP0 ; blocktris.c:3217      PUSH16 RP0
.org 0x2CC9
    LDI16 RP0,0x0009 ; blocktris.c:3218      LDI16 RP0,0x0009
.org 0x2CCD
    LDI R1,0x00 ; blocktris.c:3219      LDI R1,0
.org 0x2CD0
    PUSH16 RP0 ; blocktris.c:3220      PUSH16 RP0
.org 0x2CD2
    CALL 0x15B5 ; blocktris.c:3221      CALL c_707574
.org 0x2CD5
    ADJSP +6 ; blocktris.c:3222      ADJSP +6
.org 0x2CD7
    LDXI R0,[RP3+2] ; blocktris.c:3224      LDXI R0,[RP3+2]
.org 0x2CDA
    LDI R1,0x00 ; blocktris.c:3225      LDI R1,0
.org 0x2CDD
    INC16 RP0 ; blocktris.c:3226      INC16 RP0
.org 0x2CDF
    LDI R1,0x00 ; blocktris.c:3227      LDI R1,0
.org 0x2CE2
    STXI [RP3+2],R0 ; blocktris.c:3228      STXI [RP3+2],R0
.org 0x2CE5
    JR -64 ; blocktris.c:3229      JR L_383
.org 0x2CE7
    CALL 0x205A ; blocktris.c:3232      CALL c_687564
.org 0x2CEA
    CALL 0x23D9 ; blocktris.c:3233      CALL c_737061776E
.org 0x2CED
    CALL 0x21DB ; blocktris.c:3234      CALL c_72656E646572
.org 0x2CF0
    LDI16 RP0,0xF100 ; blocktris.c:3235      LDI16 RP0,0xF100
.org 0x2CF4
    PUSH16 RP0 ; blocktris.c:3236      PUSH16 RP0
.org 0x2CF6
    LDI16 RP0,0x0005 ; blocktris.c:3237      LDI16 RP0,0x0005
.org 0x2CFA
    LDI R1,0x00 ; blocktris.c:3238      LDI R1,0
.org 0x2CFD
    POP16 RP1 ; blocktris.c:3239      POP16 RP1
.org 0x2CFF
    STX [RP1],R0 ; blocktris.c:3240      STX [RP1],R0
.org 0x2D01
    LDI16 RP0,0x0000 ; blocktris.c:3242      LDI16 RP0,0
.org 0x2D05
    LDI16 RP1,0x000C ; blocktris.c:3244      LDI16 RP1,12
.org 0x2D09
    ADD16 RP3,RP1 ; blocktris.c:3245      ADD16 RP3,RP1
.org 0x2D0B
    RET ; blocktris.c:3246      RET
.org 0x2D0C
    LDI16 RP1,0x000C ; blocktris.c:3250      LDI16 RP1,12
.org 0x2D10
    SUB16 RP3,RP1 ; blocktris.c:3251      SUB16 RP3,RP1
.org 0x2D12
    LDI16 RP1,0xA000 ; blocktris.c:3252      LDI16 RP1,0xA000
.org 0x2D16
    CMP16 RP3,RP1 ; blocktris.c:3253      CMP16 RP3,RP1
.org 0x2D18
    BHS +3 ; blocktris.c:3254      BHS +3
.org 0x2D1A
    JMP 0x3546 ; blocktris.c:3255      JMP __frame_fault
.org 0x2D1D
    CALL 0x1629 ; blocktris.c:3257      CALL c_626C616E6B
.org 0x2D20
    LDI16 RP0,0x000E ; blocktris.c:3258      LDI16 RP0,0x000E
.org 0x2D24
    LDI R1,0x00 ; blocktris.c:3259      LDI R1,0
.org 0x2D27
    PUSH16 RP0 ; blocktris.c:3260      PUSH16 RP0
.org 0x2D29
    LDI16 RP0,0x0005 ; blocktris.c:3261      LDI16 RP0,0x0005
.org 0x2D2D
    LDI R1,0x00 ; blocktris.c:3262      LDI R1,0
.org 0x2D30
    PUSH16 RP0 ; blocktris.c:3263      PUSH16 RP0
.org 0x2D32
    LDI16 RP0,0x3638 ; blocktris.c:3264      LDI16 RP0,str_11
.org 0x2D36
    PUSH16 RP0 ; blocktris.c:3265      PUSH16 RP0
.org 0x2D38
    CALL 0x1298 ; blocktris.c:3266      CALL c_746578745F6174
.org 0x2D3B
    ADJSP +6 ; blocktris.c:3267      ADJSP +6
.org 0x2D3D
    LDI16 RP0,0x0009 ; blocktris.c:3268      LDI16 RP0,0x0009
.org 0x2D41
    LDI R1,0x00 ; blocktris.c:3269      LDI R1,0
.org 0x2D44
    PUSH16 RP0 ; blocktris.c:3270      PUSH16 RP0
.org 0x2D46
    LDI16 RP0,0x0009 ; blocktris.c:3271      LDI16 RP0,0x0009
.org 0x2D4A
    LDI R1,0x00 ; blocktris.c:3272      LDI R1,0
.org 0x2D4D
    PUSH16 RP0 ; blocktris.c:3273      PUSH16 RP0
.org 0x2D4F
    LDI16 RP0,0x3643 ; blocktris.c:3274      LDI16 RP0,str_12
.org 0x2D53
    PUSH16 RP0 ; blocktris.c:3275      PUSH16 RP0
.org 0x2D55
    CALL 0x1298 ; blocktris.c:3276      CALL c_746578745F6174
.org 0x2D58
    ADJSP +6 ; blocktris.c:3277      ADJSP +6
.org 0x2D5A
    LDI16 RP0,0x0008 ; blocktris.c:3278      LDI16 RP0,0x0008
.org 0x2D5E
    LDI R1,0x00 ; blocktris.c:3279      LDI R1,0
.org 0x2D61
    PUSH16 RP0 ; blocktris.c:3280      PUSH16 RP0
.org 0x2D63
    LDI16 RP0,0x0015 ; blocktris.c:3281      LDI16 RP0,0x0015
.org 0x2D67
    LDI R1,0x00 ; blocktris.c:3282      LDI R1,0
.org 0x2D6A
    PUSH16 RP0 ; blocktris.c:3283      PUSH16 RP0
.org 0x2D6C
    LDI16 RP0,0x365A ; blocktris.c:3284      LDI16 RP0,str_13
.org 0x2D70
    PUSH16 RP0 ; blocktris.c:3285      PUSH16 RP0
.org 0x2D72
    CALL 0x1298 ; blocktris.c:3286      CALL c_746578745F6174
.org 0x2D75
    ADJSP +6 ; blocktris.c:3287      ADJSP +6
.org 0x2D77
    LDI16 RP0,0x000A ; blocktris.c:3288      LDI16 RP0,0x000A
.org 0x2D7B
    LDI R1,0x00 ; blocktris.c:3289      LDI R1,0
.org 0x2D7E
    PUSH16 RP0 ; blocktris.c:3290      PUSH16 RP0
.org 0x2D80
    LDI16 RP0,0x0018 ; blocktris.c:3291      LDI16 RP0,0x0018
.org 0x2D84
    LDI R1,0x00 ; blocktris.c:3292      LDI R1,0
.org 0x2D87
    PUSH16 RP0 ; blocktris.c:3293      PUSH16 RP0
.org 0x2D89
    LDI16 RP0,0x366F ; blocktris.c:3294      LDI16 RP0,str_14
.org 0x2D8D
    PUSH16 RP0 ; blocktris.c:3295      PUSH16 RP0
.org 0x2D8F
    CALL 0x1298 ; blocktris.c:3296      CALL c_746578745F6174
.org 0x2D92
    ADJSP +6 ; blocktris.c:3297      ADJSP +6
.org 0x2D94
    LDI16 RP0,0x0000 ; blocktris.c:3298      LDI16 RP0,0x0000
.org 0x2D98
    LDI R1,0x00 ; blocktris.c:3299      LDI R1,0
.org 0x2D9B
    ST [0x84F5],R0 ; blocktris.c:3300      ST [c_7374617465+0],R0
.org 0x2D9F
    LDI16 RP0,0xF100 ; blocktris.c:3301      LDI16 RP0,0xF100
.org 0x2DA3
    PUSH16 RP0 ; blocktris.c:3302      PUSH16 RP0
.org 0x2DA5
    LDI16 RP0,0x0005 ; blocktris.c:3303      LDI16 RP0,0x0005
.org 0x2DA9
    LDI R1,0x00 ; blocktris.c:3304      LDI R1,0
.org 0x2DAC
    POP16 RP1 ; blocktris.c:3305      POP16 RP1
.org 0x2DAE
    STX [RP1],R0 ; blocktris.c:3306      STX [RP1],R0
.org 0x2DB0
    LDI16 RP0,0x0000 ; blocktris.c:3308      LDI16 RP0,0
.org 0x2DB4
    LDI16 RP1,0x000C ; blocktris.c:3310      LDI16 RP1,12
.org 0x2DB8
    ADD16 RP3,RP1 ; blocktris.c:3311      ADD16 RP3,RP1
.org 0x2DBA
    RET ; blocktris.c:3312      RET
.org 0x2DBB
    LDI16 RP1,0x0008 ; blocktris.c:3316      LDI16 RP1,8
.org 0x2DBF
    SUB16 RP3,RP1 ; blocktris.c:3317      SUB16 RP3,RP1
.org 0x2DC1
    LDI16 RP1,0xA000 ; blocktris.c:3318      LDI16 RP1,0xA000
.org 0x2DC5
    CMP16 RP3,RP1 ; blocktris.c:3319      CMP16 RP3,RP1
.org 0x2DC7
    BHS +3 ; blocktris.c:3320      BHS +3
.org 0x2DC9
    JMP 0x3546 ; blocktris.c:3321      JMP __frame_fault
.org 0x2DCC
    LDI16 RP0,0x0000 ; blocktris.c:3326      LDI16 RP0,0x0000
.org 0x2DD0
    LDI R1,0x00 ; blocktris.c:3327      LDI R1,0
.org 0x2DD3
    STXI [RP3+3],R0 ; blocktris.c:3328      STXI [RP3+3],R0
.org 0x2DD6
    LDI16 RP0,0x0000 ; blocktris.c:3329      LDI16 RP0,0x0000
.org 0x2DDA
    LDI R1,0x00 ; blocktris.c:3330      LDI R1,0
.org 0x2DDD
    STXI [RP3+2],R0 ; blocktris.c:3331      STXI [RP3+2],R0
.org 0x2DE0
    LDXI R0,[RP3+2] ; blocktris.c:3333      LDXI R0,[RP3+2]
.org 0x2DE3
    LDI R1,0x00 ; blocktris.c:3334      LDI R1,0
.org 0x2DE6
    LDI16 RP1,0x0008 ; blocktris.c:3335      LDI16 RP1,0x0008
.org 0x2DEA
    CMP16 RP0,RP1 ; blocktris.c:3336      CMP16 RP0,RP1
.org 0x2DEC
    BLT +3 ; blocktris.c:3337      BLT +3
.org 0x2DEE
    JMP 0x2ED0 ; blocktris.c:3338      JMP L_398
.org 0x2DF1
    CALL 0x0F9A ; blocktris.c:3339      CALL c_61686E385F6B6579
.org 0x2DF4
    STXI16 [RP3+0],RP0 ; blocktris.c:3340      STXI16 [RP3+0],RP0
.org 0x2DF7
    LDXI16 RP0,[RP3+0] ; blocktris.c:3341      LDXI16 RP0,[RP3+0]
.org 0x2DFA
    LDI16 RP1,0xFFFF ; blocktris.c:3342      LDI16 RP1,0xFFFF
.org 0x2DFE
    CMP16 RP0,RP1 ; blocktris.c:3343      CMP16 RP0,RP1
.org 0x2E00
    BNE +3 ; blocktris.c:3344      BNE L_400
.org 0x2E02
    JMP 0x2ED0 ; blocktris.c:3346      JMP L_398
.org 0x2E05
    LDXI16 RP0,[RP3+0] ; blocktris.c:3348      LDXI16 RP0,[RP3+0]
.org 0x2E08
    LDI16 RP1,0x00F0 ; blocktris.c:3349      LDI16 RP1,0x00F0
.org 0x2E0C
    CMP16 RP0,RP1 ; blocktris.c:3350      CMP16 RP0,RP1
.org 0x2E0E
    BNE +14 ; blocktris.c:3351      BNE L_402
.org 0x2E10
    LDI16 RP0,0x0001 ; blocktris.c:3353      LDI16 RP0,0x0001
.org 0x2E14
    LDI R1,0x00 ; blocktris.c:3354      LDI R1,0
.org 0x2E17
    ST [0x8529],R0 ; blocktris.c:3355      ST [c_6272+0],R0
.org 0x2E1B
    JMP 0x2EBF ; blocktris.c:3356      JMP L_403
.org 0x2E1E
    LDXI16 RP0,[RP3+0] ; blocktris.c:3358      LDXI16 RP0,[RP3+0]
.org 0x2E21
    LDI16 RP1,0x00E0 ; blocktris.c:3359      LDI16 RP1,0x00E0
.org 0x2E25
    CMP16 RP0,RP1 ; blocktris.c:3360      CMP16 RP0,RP1
.org 0x2E27
    BNE +14 ; blocktris.c:3361      BNE L_404
.org 0x2E29
    LDI16 RP0,0x0001 ; blocktris.c:3363      LDI16 RP0,0x0001
.org 0x2E2D
    LDI R1,0x00 ; blocktris.c:3364      LDI R1,0
.org 0x2E30
    ST [0x852A],R0 ; blocktris.c:3365      ST [c_657874+0],R0
.org 0x2E34
    JMP 0x2EBF ; blocktris.c:3366      JMP L_405
.org 0x2E37
    LDXI16 RP0,[RP3+0] ; blocktris.c:3368      LDXI16 RP0,[RP3+0]
.org 0x2E3A
    LDI16 RP1,0x0029 ; blocktris.c:3369      LDI16 RP1,0x0029
.org 0x2E3E
    CMP16 RP0,RP1 ; blocktris.c:3370      CMP16 RP0,RP1
.org 0x2E40
    BNE +29 ; blocktris.c:3371      BNE L_409
.org 0x2E42
    LD R0,[0x852A] ; blocktris.c:3373      LD R0,[c_657874]
.org 0x2E46
    LDI R1,0x00 ; blocktris.c:3374      LDI R1,0
.org 0x2E49
    OR R0,R1 ; blocktris.c:3375      OR R0,R1
.org 0x2E4B
    LDI16 RP0,0x0000 ; blocktris.c:3376      LDI16 RP0,0
.org 0x2E4F
    BNE +2 ; blocktris.c:3377      BNE +2
.org 0x2E51
    INC16 RP0 ; blocktris.c:3378      INC16 RP0
.org 0x2E53
    OR R0,R1 ; blocktris.c:3379      OR R0,R1
.org 0x2E55
    LDI16 RP0,0x0000 ; blocktris.c:3380      LDI16 RP0,0
.org 0x2E59
    BEQ +2 ; blocktris.c:3381      BEQ +2
.org 0x2E5B
    INC16 RP0 ; blocktris.c:3382      INC16 RP0
.org 0x2E5D
    JR +4 ; blocktris.c:3383      JR L_410
.org 0x2E5F
    LDI16 RP0,0x0000 ; blocktris.c:3385      LDI16 RP0,0
.org 0x2E63
    OR R0,R1 ; blocktris.c:3387      OR R0,R1
.org 0x2E65
    BEQ +66 ; blocktris.c:3388      BEQ L_407
.org 0x2E67
    LD R0,[0x8529] ; blocktris.c:3390      LD R0,[c_6272]
.org 0x2E6B
    LDI R1,0x00 ; blocktris.c:3391      LDI R1,0
.org 0x2E6E
    OR R0,R1 ; blocktris.c:3392      OR R0,R1
.org 0x2E70
    BEQ +13 ; blocktris.c:3393      BEQ L_412
.org 0x2E72
    LDI16 RP0,0x0000 ; blocktris.c:3395      LDI16 RP0,0x0000
.org 0x2E76
    LDI R1,0x00 ; blocktris.c:3396      LDI R1,0
.org 0x2E79
    ST [0x852B],R0 ; blocktris.c:3397      ST [c_68656C64+0],R0
.org 0x2E7D
    JR +42 ; blocktris.c:3398      JR L_413
.org 0x2E7F
    LD R0,[0x852B] ; blocktris.c:3400      LD R0,[c_68656C64]
.org 0x2E83
    LDI R1,0x00 ; blocktris.c:3401      LDI R1,0
.org 0x2E86
    OR R0,R1 ; blocktris.c:3402      OR R0,R1
.org 0x2E88
    LDI16 RP0,0x0000 ; blocktris.c:3403      LDI16 RP0,0
.org 0x2E8C
    BNE +2 ; blocktris.c:3404      BNE +2
.org 0x2E8E
    INC16 RP0 ; blocktris.c:3405      INC16 RP0
.org 0x2E90
    OR R0,R1 ; blocktris.c:3406      OR R0,R1
.org 0x2E92
    BEQ +21 ; blocktris.c:3407      BEQ L_414
.org 0x2E94
    LDI16 RP0,0x0001 ; blocktris.c:3409      LDI16 RP0,0x0001
.org 0x2E98
    LDI R1,0x00 ; blocktris.c:3410      LDI R1,0
.org 0x2E9B
    ST [0x852B],R0 ; blocktris.c:3411      ST [c_68656C64+0],R0
.org 0x2E9F
    LDI16 RP0,0x0001 ; blocktris.c:3412      LDI16 RP0,0x0001
.org 0x2EA3
    LDI R1,0x00 ; blocktris.c:3413      LDI R1,0
.org 0x2EA6
    STXI [RP3+3],R0 ; blocktris.c:3414      STXI [RP3+3],R0
.org 0x2EA9
    LDI16 RP0,0x0000 ; blocktris.c:3420      LDI16 RP0,0x0000
.org 0x2EAD
    LDI R1,0x00 ; blocktris.c:3421      LDI R1,0
.org 0x2EB0
    ST [0x8529],R0 ; blocktris.c:3422      ST [c_6272+0],R0
.org 0x2EB4
    LDI16 RP0,0x0000 ; blocktris.c:3423      LDI16 RP0,0x0000
.org 0x2EB8
    LDI R1,0x00 ; blocktris.c:3424      LDI R1,0
.org 0x2EBB
    ST [0x852A],R0 ; blocktris.c:3425      ST [c_657874+0],R0
.org 0x2EBF
    LDXI R0,[RP3+2] ; blocktris.c:3431      LDXI R0,[RP3+2]
.org 0x2EC2
    LDI R1,0x00 ; blocktris.c:3432      LDI R1,0
.org 0x2EC5
    INC16 RP0 ; blocktris.c:3433      INC16 RP0
.org 0x2EC7
    LDI R1,0x00 ; blocktris.c:3434      LDI R1,0
.org 0x2ECA
    STXI [RP3+2],R0 ; blocktris.c:3435      STXI [RP3+2],R0
.org 0x2ECD
    JMP 0x2DE0 ; blocktris.c:3436      JMP L_396
.org 0x2ED0
    LDXI R0,[RP3+3] ; blocktris.c:3439      LDXI R0,[RP3+3]
.org 0x2ED3
    LDI R1,0x00 ; blocktris.c:3440      LDI R1,0
.org 0x2ED6
    LDI R1,0x00 ; blocktris.c:3441      LDI R1,0
.org 0x2ED9
    JR +4 ; blocktris.c:3442      JR L_389
.org 0x2EDB
    LDI16 RP0,0x0000 ; blocktris.c:3444      LDI16 RP0,0
.org 0x2EDF
    LDI16 RP1,0x0008 ; blocktris.c:3446      LDI16 RP1,8
.org 0x2EE3
    ADD16 RP3,RP1 ; blocktris.c:3447      ADD16 RP3,RP1
.org 0x2EE5
    RET ; blocktris.c:3448      RET
.org 0x2EE6
    LDI16 RP1,0x0010 ; blocktris.c:3452      LDI16 RP1,16
.org 0x2EEA
    SUB16 RP3,RP1 ; blocktris.c:3453      SUB16 RP3,RP1
.org 0x2EEC
    LDI16 RP1,0xA000 ; blocktris.c:3454      LDI16 RP1,0xA000
.org 0x2EF0
    CMP16 RP3,RP1 ; blocktris.c:3455      CMP16 RP3,RP1
.org 0x2EF2
    BHS +3 ; blocktris.c:3456      BHS +3
.org 0x2EF4
    JMP 0x3546 ; blocktris.c:3457      JMP __frame_fault
.org 0x2EF7
    LDI16 RP0,0xF100 ; blocktris.c:3465      LDI16 RP0,0xF100
.org 0x2EFB
    PUSH16 RP0 ; blocktris.c:3466      PUSH16 RP0
.org 0x2EFD
    LDI16 RP0,0x0000 ; blocktris.c:3467      LDI16 RP0,0x0000
.org 0x2F01
    LDI R1,0x00 ; blocktris.c:3468      LDI R1,0
.org 0x2F04
    POP16 RP1 ; blocktris.c:3469      POP16 RP1
.org 0x2F06
    STX [RP1],R0 ; blocktris.c:3470      STX [RP1],R0
.org 0x2F08
    LDI16 RP0,0xF107 ; blocktris.c:3471      LDI16 RP0,0xF107
.org 0x2F0C
    PUSH16 RP0 ; blocktris.c:3472      PUSH16 RP0
.org 0x2F0E
    LDI16 RP0,0x0001 ; blocktris.c:3473      LDI16 RP0,0x0001
.org 0x2F12
    LDI R1,0x00 ; blocktris.c:3474      LDI R1,0
.org 0x2F15
    POP16 RP1 ; blocktris.c:3475      POP16 RP1
.org 0x2F17
    STX [RP1],R0 ; blocktris.c:3476      STX [RP1],R0
.org 0x2F19
    LDI16 RP0,0xF108 ; blocktris.c:3477      LDI16 RP0,0xF108
.org 0x2F1D
    PUSH16 RP0 ; blocktris.c:3478      PUSH16 RP0
.org 0x2F1F
    LDI16 RP0,0x0000 ; blocktris.c:3479      LDI16 RP0,0x0000
.org 0x2F23
    LDI R1,0x00 ; blocktris.c:3480      LDI R1,0
.org 0x2F26
    POP16 RP1 ; blocktris.c:3481      POP16 RP1
.org 0x2F28
    STX [RP1],R0 ; blocktris.c:3482      STX [RP1],R0
.org 0x2F2A
    LDI16 RP0,0xF109 ; blocktris.c:3483      LDI16 RP0,0xF109
.org 0x2F2E
    PUSH16 RP0 ; blocktris.c:3484      PUSH16 RP0
.org 0x2F30
    LDI16 RP0,0x0000 ; blocktris.c:3485      LDI16 RP0,0x0000
.org 0x2F34
    LDI R1,0x00 ; blocktris.c:3486      LDI R1,0
.org 0x2F37
    POP16 RP1 ; blocktris.c:3487      POP16 RP1
.org 0x2F39
    STX [RP1],R0 ; blocktris.c:3488      STX [RP1],R0
.org 0x2F3B
    LDI16 RP0,0xF600 ; blocktris.c:3489      LDI16 RP0,0xF600
.org 0x2F3F
    PUSH16 RP0 ; blocktris.c:3490      PUSH16 RP0
.org 0x2F41
    CALL 0x1136 ; blocktris.c:3491      CALL c_61646472657373
.org 0x2F44
    ADJSP +2 ; blocktris.c:3492      ADJSP +2
.org 0x2F46
    LDI16 RP0,0x0000 ; blocktris.c:3493      LDI16 RP0,0x0000
.org 0x2F4A
    STXI16 [RP3+0],RP0 ; blocktris.c:3494      STXI16 [RP3+0],RP0
.org 0x2F4D
    LDXI16 RP0,[RP3+0] ; blocktris.c:3496      LDXI16 RP0,[RP3+0]
.org 0x2F50
    LDI16 RP1,0x0200 ; blocktris.c:3497      LDI16 RP1,0x0200
.org 0x2F54
    CMP16 RP0,RP1 ; blocktris.c:3498      CMP16 RP0,RP1
.org 0x2F56
    BHS +27 ; blocktris.c:3499      BHS L_429
.org 0x2F58
    LDI16 RP0,0xF106 ; blocktris.c:3501      LDI16 RP0,0xF106
.org 0x2F5C
    PUSH16 RP0 ; blocktris.c:3502      PUSH16 RP0
.org 0x2F5E
    LDI16 RP0,0x0000 ; blocktris.c:3503      LDI16 RP0,0x0000
.org 0x2F62
    LDI R1,0x00 ; blocktris.c:3504      LDI R1,0
.org 0x2F65
    POP16 RP1 ; blocktris.c:3505      POP16 RP1
.org 0x2F67
    STX [RP1],R0 ; blocktris.c:3506      STX [RP1],R0
.org 0x2F69
    LDXI16 RP0,[RP3+0] ; blocktris.c:3508      LDXI16 RP0,[RP3+0]
.org 0x2F6C
    INC16 RP0 ; blocktris.c:3509      INC16 RP0
.org 0x2F6E
    STXI16 [RP3+0],RP0 ; blocktris.c:3510      STXI16 [RP3+0],RP0
.org 0x2F71
    JR -38 ; blocktris.c:3511      JR L_427
.org 0x2F73
    CALL 0x168B ; blocktris.c:3514      CALL c_617274
.org 0x2F76
    LDI16 RP0,0xF110 ; blocktris.c:3515      LDI16 RP0,0xF110
.org 0x2F7A
    PUSH16 RP0 ; blocktris.c:3516      PUSH16 RP0
.org 0x2F7C
    LDI16 RP0,0x0000 ; blocktris.c:3517      LDI16 RP0,0x0000
.org 0x2F80
    LDI R1,0x00 ; blocktris.c:3518      LDI R1,0
.org 0x2F83
    POP16 RP1 ; blocktris.c:3519      POP16 RP1
.org 0x2F85
    STX [RP1],R0 ; blocktris.c:3520      STX [RP1],R0
.org 0x2F87
    LDI16 RP0,0xF111 ; blocktris.c:3521      LDI16 RP0,0xF111
.org 0x2F8B
    PUSH16 RP0 ; blocktris.c:3522      PUSH16 RP0
.org 0x2F8D
    LDI16 RP0,0x0000 ; blocktris.c:3523      LDI16 RP0,0x0000
.org 0x2F91
    LDI R1,0x00 ; blocktris.c:3524      LDI R1,0
.org 0x2F94
    POP16 RP1 ; blocktris.c:3525      POP16 RP1
.org 0x2F96
    STX [RP1],R0 ; blocktris.c:3526      STX [RP1],R0
.org 0x2F98
    LDI16 RP0,0x0000 ; blocktris.c:3527      LDI16 RP0,0x0000
.org 0x2F9C
    STXI16 [RP3+0],RP0 ; blocktris.c:3528      STXI16 [RP3+0],RP0
.org 0x2F9F
    LDXI16 RP0,[RP3+0] ; blocktris.c:3530      LDXI16 RP0,[RP3+0]
.org 0x2FA2
    LDI16 RP1,0x0020 ; blocktris.c:3531      LDI16 RP1,0x0020
.org 0x2FA6
    CMP16 RP0,RP1 ; blocktris.c:3532      CMP16 RP0,RP1
.org 0x2FA8
    BHS +37 ; blocktris.c:3533      BHS L_433
.org 0x2FAA
    LDI16 RP0,0xF112 ; blocktris.c:3535      LDI16 RP0,0xF112
.org 0x2FAE
    PUSH16 RP0 ; blocktris.c:3536      PUSH16 RP0
.org 0x2FB0
    LDI16 RP0,0x8509 ; blocktris.c:3537      LDI16 RP0,c_636F6C6F7273
.org 0x2FB4
    LDXI16 RP1,[RP3+0] ; blocktris.c:3538      LDXI16 RP1,[RP3+0]
.org 0x2FB7
    ADD16 RP0,RP1 ; blocktris.c:3539      ADD16 RP0,RP1
.org 0x2FB9
    LDX R0,[RP0] ; blocktris.c:3540      LDX R0,[RP0]
.org 0x2FBB
    LDI R1,0x00 ; blocktris.c:3541      LDI R1,0
.org 0x2FBE
    LDI R1,0x00 ; blocktris.c:3542      LDI R1,0
.org 0x2FC1
    POP16 RP1 ; blocktris.c:3543      POP16 RP1
.org 0x2FC3
    STX [RP1],R0 ; blocktris.c:3544      STX [RP1],R0
.org 0x2FC5
    LDXI16 RP0,[RP3+0] ; blocktris.c:3546      LDXI16 RP0,[RP3+0]
.org 0x2FC8
    INC16 RP0 ; blocktris.c:3547      INC16 RP0
.org 0x2FCA
    STXI16 [RP3+0],RP0 ; blocktris.c:3548      STXI16 [RP3+0],RP0
.org 0x2FCD
    JR -48 ; blocktris.c:3549      JR L_431
.org 0x2FCF
    LDI16 RP0,0xF200 ; blocktris.c:3552      LDI16 RP0,0xF200
.org 0x2FD3
    PUSH16 RP0 ; blocktris.c:3553      PUSH16 RP0
.org 0x2FD5
    LDI16 RP0,0x0001 ; blocktris.c:3554      LDI16 RP0,0x0001
.org 0x2FD9
    LDI R1,0x00 ; blocktris.c:3555      LDI R1,0
.org 0x2FDC
    POP16 RP1 ; blocktris.c:3556      POP16 RP1
.org 0x2FDE
    STX [RP1],R0 ; blocktris.c:3557      STX [RP1],R0
.org 0x2FE0
    LDI16 RP0,0xF201 ; blocktris.c:3558      LDI16 RP0,0xF201
.org 0x2FE4
    PUSH16 RP0 ; blocktris.c:3559      PUSH16 RP0
.org 0x2FE6
    LDI16 RP0,0x00B4 ; blocktris.c:3560      LDI16 RP0,0x00B4
.org 0x2FEA
    LDI R1,0x00 ; blocktris.c:3561      LDI R1,0
.org 0x2FED
    POP16 RP1 ; blocktris.c:3562      POP16 RP1
.org 0x2FEF
    STX [RP1],R0 ; blocktris.c:3563      STX [RP1],R0
.org 0x2FF1
    LDI16 RP0,0x0000 ; blocktris.c:3564      LDI16 RP0,0x0000
.org 0x2FF5
    LDI R1,0x00 ; blocktris.c:3565      LDI R1,0
.org 0x2FF8
    PUSH16 RP0 ; blocktris.c:3566      PUSH16 RP0
.org 0x2FFA
    LDI16 RP0,0x006E ; blocktris.c:3567      LDI16 RP0,0x006E
.org 0x2FFE
    LDI R1,0x00 ; blocktris.c:3568      LDI R1,0
.org 0x3001
    PUSH16 RP0 ; blocktris.c:3569      PUSH16 RP0
.org 0x3003
    LDI16 RP0,0x0064 ; blocktris.c:3570      LDI16 RP0,0x0064
.org 0x3007
    LDI R1,0x00 ; blocktris.c:3571      LDI R1,0
.org 0x300A
    PUSH16 RP0 ; blocktris.c:3572      PUSH16 RP0
.org 0x300C
    LDI16 RP0,0x0010 ; blocktris.c:3573      LDI16 RP0,0x0010
.org 0x3010
    LDI R1,0x00 ; blocktris.c:3574      LDI R1,0
.org 0x3013
    PUSH16 RP0 ; blocktris.c:3575      PUSH16 RP0
.org 0x3015
    LDI16 RP0,0x0055 ; blocktris.c:3576      LDI16 RP0,0x0055
.org 0x3019
    LDI R1,0x00 ; blocktris.c:3577      LDI R1,0
.org 0x301C
    PUSH16 RP0 ; blocktris.c:3578      PUSH16 RP0
.org 0x301E
    CALL 0x1331 ; blocktris.c:3579      CALL c_766F696365
.org 0x3021
    ADJSP +10 ; blocktris.c:3580      ADJSP +10
.org 0x3023
    LDI16 RP0,0x0001 ; blocktris.c:3581      LDI16 RP0,0x0001
.org 0x3027
    LDI R1,0x00 ; blocktris.c:3582      LDI R1,0
.org 0x302A
    PUSH16 RP0 ; blocktris.c:3583      PUSH16 RP0
.org 0x302C
    LDI16 RP0,0x0064 ; blocktris.c:3584      LDI16 RP0,0x0064
.org 0x3030
    LDI R1,0x00 ; blocktris.c:3585      LDI R1,0
.org 0x3033
    PUSH16 RP0 ; blocktris.c:3586      PUSH16 RP0
.org 0x3035
    LDI16 RP0,0x00A0 ; blocktris.c:3587      LDI16 RP0,0x00A0
.org 0x3039
    LDI R1,0x00 ; blocktris.c:3588      LDI R1,0
.org 0x303C
    PUSH16 RP0 ; blocktris.c:3589      PUSH16 RP0
.org 0x303E
    LDI16 RP0,0x0020 ; blocktris.c:3590      LDI16 RP0,0x0020
.org 0x3042
    LDI R1,0x00 ; blocktris.c:3591      LDI R1,0
.org 0x3045
    PUSH16 RP0 ; blocktris.c:3592      PUSH16 RP0
.org 0x3047
    LDI16 RP0,0x0073 ; blocktris.c:3593      LDI16 RP0,0x0073
.org 0x304B
    LDI R1,0x00 ; blocktris.c:3594      LDI R1,0
.org 0x304E
    PUSH16 RP0 ; blocktris.c:3595      PUSH16 RP0
.org 0x3050
    CALL 0x1331 ; blocktris.c:3596      CALL c_766F696365
.org 0x3053
    ADJSP +10 ; blocktris.c:3597      ADJSP +10
.org 0x3055
    LDI16 RP0,0x0002 ; blocktris.c:3598      LDI16 RP0,0x0002
.org 0x3059
    LDI R1,0x00 ; blocktris.c:3599      LDI R1,0
.org 0x305C
    PUSH16 RP0 ; blocktris.c:3600      PUSH16 RP0
.org 0x305E
    LDI16 RP0,0x003C ; blocktris.c:3601      LDI16 RP0,0x003C
.org 0x3062
    LDI R1,0x00 ; blocktris.c:3602      LDI R1,0
.org 0x3065
    PUSH16 RP0 ; blocktris.c:3603      PUSH16 RP0
.org 0x3067
    LDI16 RP0,0x00CD ; blocktris.c:3604      LDI16 RP0,0x00CD
.org 0x306B
    LDI R1,0x00 ; blocktris.c:3605      LDI R1,0
.org 0x306E
    PUSH16 RP0 ; blocktris.c:3606      PUSH16 RP0
.org 0x3070
    LDI16 RP0,0x0030 ; blocktris.c:3607      LDI16 RP0,0x0030
.org 0x3074
    LDI R1,0x00 ; blocktris.c:3608      LDI R1,0
.org 0x3077
    PUSH16 RP0 ; blocktris.c:3609      PUSH16 RP0
.org 0x3079
    LDI16 RP0,0x0046 ; blocktris.c:3610      LDI16 RP0,0x0046
.org 0x307D
    LDI R1,0x00 ; blocktris.c:3611      LDI R1,0
.org 0x3080
    PUSH16 RP0 ; blocktris.c:3612      PUSH16 RP0
.org 0x3082
    CALL 0x1331 ; blocktris.c:3613      CALL c_766F696365
.org 0x3085
    ADJSP +10 ; blocktris.c:3614      ADJSP +10
.org 0x3087
    LDI16 RP0,0x0003 ; blocktris.c:3615      LDI16 RP0,0x0003
.org 0x308B
    LDI R1,0x00 ; blocktris.c:3616      LDI R1,0
.org 0x308E
    PUSH16 RP0 ; blocktris.c:3617      PUSH16 RP0
.org 0x3090
    LDI16 RP0,0x0096 ; blocktris.c:3618      LDI16 RP0,0x0096
.org 0x3094
    LDI R1,0x00 ; blocktris.c:3619      LDI R1,0
.org 0x3097
    PUSH16 RP0 ; blocktris.c:3620      PUSH16 RP0
.org 0x3099
    LDI16 RP0,0x0080 ; blocktris.c:3621      LDI16 RP0,0x0080
.org 0x309D
    LDI R1,0x00 ; blocktris.c:3622      LDI R1,0
.org 0x30A0
    PUSH16 RP0 ; blocktris.c:3623      PUSH16 RP0
.org 0x30A2
    LDI16 RP0,0x0040 ; blocktris.c:3624      LDI16 RP0,0x0040
.org 0x30A6
    LDI R1,0x00 ; blocktris.c:3625      LDI R1,0
.org 0x30A9
    PUSH16 RP0 ; blocktris.c:3626      PUSH16 RP0
.org 0x30AB
    LDI16 RP0,0x0091 ; blocktris.c:3627      LDI16 RP0,0x0091
.org 0x30AF
    LDI R1,0x00 ; blocktris.c:3628      LDI R1,0
.org 0x30B2
    PUSH16 RP0 ; blocktris.c:3629      PUSH16 RP0
.org 0x30B4
    CALL 0x1331 ; blocktris.c:3630      CALL c_766F696365
.org 0x30B7
    ADJSP +10 ; blocktris.c:3631      ADJSP +10
.org 0x30B9
    CALL 0x2D0C ; blocktris.c:3632      CALL c_7469746C65
.org 0x30BC
    LDI16 RP0,0x0000 ; blocktris.c:3633      LDI16 RP0,0x0000
.org 0x30C0
    LDI R1,0x00 ; blocktris.c:3634      LDI R1,0
.org 0x30C3
    STXI [RP3+6],R0 ; blocktris.c:3635      STXI [RP3+6],R0
.org 0x30C6
    LDI16 RP0,0x0001 ; blocktris.c:3637      LDI16 RP0,0x0001
.org 0x30CA
    OR R0,R1 ; blocktris.c:3638      OR R0,R1
.org 0x30CC
    BNE +3 ; blocktris.c:3639      BNE +3
.org 0x30CE
    JMP 0x3535 ; blocktris.c:3640      JMP L_437
.org 0x30D1
    LDI16 RP0,0xF101 ; blocktris.c:3642      LDI16 RP0,0xF101
.org 0x30D5
    LDX R0,[RP0] ; blocktris.c:3643      LDX R0,[RP0]
.org 0x30D7
    LDI R1,0x00 ; blocktris.c:3644      LDI R1,0
.org 0x30DA
    ANDI R0,0x01 ; blocktris.c:3645      ANDI R0,1
.org 0x30DD
    LDI R1,0x00 ; blocktris.c:3646      LDI R1,0
.org 0x30E0
    OR R0,R1 ; blocktris.c:3647      OR R0,R1
.org 0x30E2
    BEQ +2 ; blocktris.c:3648      BEQ L_442
.org 0x30E4
    JR -21 ; blocktris.c:3652      JR L_440
.org 0x30E6
    LDI16 RP0,0xF101 ; blocktris.c:3656      LDI16 RP0,0xF101
.org 0x30EA
    LDX R0,[RP0] ; blocktris.c:3657      LDX R0,[RP0]
.org 0x30EC
    LDI R1,0x00 ; blocktris.c:3658      LDI R1,0
.org 0x30EF
    ANDI R0,0x01 ; blocktris.c:3659      ANDI R0,1
.org 0x30F2
    LDI R1,0x00 ; blocktris.c:3660      LDI R1,0
.org 0x30F5
    OR R0,R1 ; blocktris.c:3661      OR R0,R1
.org 0x30F7
    LDI16 RP0,0x0000 ; blocktris.c:3662      LDI16 RP0,0
.org 0x30FB
    BNE +2 ; blocktris.c:3663      BNE +2
.org 0x30FD
    INC16 RP0 ; blocktris.c:3664      INC16 RP0
.org 0x30FF
    OR R0,R1 ; blocktris.c:3665      OR R0,R1
.org 0x3101
    BEQ +2 ; blocktris.c:3666      BEQ L_447
.org 0x3103
    JR -31 ; blocktris.c:3670      JR L_445
.org 0x3105
    CALL 0x1B0B ; blocktris.c:3673      CALL c_6D75736963
.org 0x3108
    CALL 0x2DBB ; blocktris.c:3674      CALL c_73706163655F6576656E74
.org 0x310B
    LDI R1,0x00 ; blocktris.c:3675      LDI R1,0
.org 0x310E
    STXI [RP3+4],R0 ; blocktris.c:3676      STXI [RP3+4],R0
.org 0x3111
    LDI16 RP0,0xF410 ; blocktris.c:3677      LDI16 RP0,0xF410
.org 0x3115
    LDX R0,[RP0] ; blocktris.c:3678      LDX R0,[RP0]
.org 0x3117
    LDI R1,0x00 ; blocktris.c:3679      LDI R1,0
.org 0x311A
    LDI R1,0x00 ; blocktris.c:3680      LDI R1,0
.org 0x311D
    STXI [RP3+2],R0 ; blocktris.c:3681      STXI [RP3+2],R0
.org 0x3120
    LDXI R0,[RP3+2] ; blocktris.c:3682      LDXI R0,[RP3+2]
.org 0x3123
    LDI R1,0x00 ; blocktris.c:3683      LDI R1,0
.org 0x3126
    PUSH16 RP0 ; blocktris.c:3684      PUSH16 RP0
.org 0x3128
    LD R0,[0x84F9] ; blocktris.c:3685      LD R0,[c_70726576696F7573]
.org 0x312C
    LDI R1,0x00 ; blocktris.c:3686      LDI R1,0
.org 0x312F
    NOT R0 ; blocktris.c:3687      NOT R0
.org 0x3131
    NOT R1 ; blocktris.c:3688      NOT R1
.org 0x3133
    MOV16 RP1,RP0 ; blocktris.c:3689      MOV16 RP1,RP0
.org 0x3135
    POP16 RP0 ; blocktris.c:3690      POP16 RP0
.org 0x3137
    AND R0,R2 ; blocktris.c:3691      AND R0,R2
.org 0x3139
    AND R1,R3 ; blocktris.c:3692      AND R1,R3
.org 0x313B
    LDI R1,0x00 ; blocktris.c:3693      LDI R1,0
.org 0x313E
    LDI R1,0x00 ; blocktris.c:3694      LDI R1,0
.org 0x3141
    STXI [RP3+3],R0 ; blocktris.c:3695      STXI [RP3+3],R0
.org 0x3144
    LDXI R0,[RP3+2] ; blocktris.c:3696      LDXI R0,[RP3+2]
.org 0x3147
    LDI R1,0x00 ; blocktris.c:3697      LDI R1,0
.org 0x314A
    LDI R1,0x00 ; blocktris.c:3698      LDI R1,0
.org 0x314D
    ST [0x84F9],R0 ; blocktris.c:3699      ST [c_70726576696F7573+0],R0
.org 0x3151
    LDXI R0,[RP3+2] ; blocktris.c:3700      LDXI R0,[RP3+2]
.org 0x3154
    LDI R1,0x00 ; blocktris.c:3701      LDI R1,0
.org 0x3157
    ANDI R0,0x04 ; blocktris.c:3702      ANDI R0,4
.org 0x315A
    LDI R1,0x00 ; blocktris.c:3703      LDI R1,0
.org 0x315D
    OR R0,R1 ; blocktris.c:3704      OR R0,R1
.org 0x315F
    BEQ +27 ; blocktris.c:3705      BEQ L_449
.org 0x3161
    CALL 0x1A0E ; blocktris.c:3707      CALL c_73696C656E6365
.org 0x3164
    LDI16 RP0,0xF200 ; blocktris.c:3708      LDI16 RP0,0xF200
.org 0x3168
    PUSH16 RP0 ; blocktris.c:3709      PUSH16 RP0
.org 0x316A
    LDI16 RP0,0x0000 ; blocktris.c:3710      LDI16 RP0,0x0000
.org 0x316E
    LDI R1,0x00 ; blocktris.c:3711      LDI R1,0
.org 0x3171
    POP16 RP1 ; blocktris.c:3712      POP16 RP1
.org 0x3173
    STX [RP1],R0 ; blocktris.c:3713      STX [RP1],R0
.org 0x3175
    LDI16 RP0,0x0000 ; blocktris.c:3714      LDI16 RP0,0x0000
.org 0x3179
    JMP 0x353F ; blocktris.c:3715      JMP L_417
.org 0x317C
    LD R0,[0x84F5] ; blocktris.c:3718      LD R0,[c_7374617465]
.org 0x3180
    LDI R1,0x00 ; blocktris.c:3719      LDI R1,0
.org 0x3183
    OR R0,R1 ; blocktris.c:3720      OR R0,R1
.org 0x3185
    BEQ +3 ; blocktris.c:3721      BEQ +3
.org 0x3187
    JMP 0x326A ; blocktris.c:3722      JMP L_452
.org 0x318A
    LDXI R0,[RP3+6] ; blocktris.c:3723      LDXI R0,[RP3+6]
.org 0x318D
    LDI R1,0x00 ; blocktris.c:3724      LDI R1,0
.org 0x3190
    INC16 RP0 ; blocktris.c:3725      INC16 RP0
.org 0x3192
    LDI R1,0x00 ; blocktris.c:3726      LDI R1,0
.org 0x3195
    STXI [RP3+6],R0 ; blocktris.c:3727      STXI [RP3+6],R0
.org 0x3198
    CALL 0x1C8F ; blocktris.c:3728      CALL c_72616E646F6D5F62797465
.org 0x319B
    LDXI R0,[RP3+6] ; blocktris.c:3729      LDXI R0,[RP3+6]
.org 0x319E
    LDI R1,0x00 ; blocktris.c:3730      LDI R1,0
.org 0x31A1
    ANDI R0,0x07 ; blocktris.c:3731      ANDI R0,7
.org 0x31A4
    LDI R1,0x00 ; blocktris.c:3732      LDI R1,0
.org 0x31A7
    OR R0,R1 ; blocktris.c:3733      OR R0,R1
.org 0x31A9
    LDI16 RP0,0x0000 ; blocktris.c:3734      LDI16 RP0,0
.org 0x31AD
    BNE +2 ; blocktris.c:3735      BNE +2
.org 0x31AF
    INC16 RP0 ; blocktris.c:3736      INC16 RP0
.org 0x31B1
    OR R0,R1 ; blocktris.c:3737      OR R0,R1
.org 0x31B3
    BNE +3 ; blocktris.c:3738      BNE +3
.org 0x31B5
    JMP 0x326A ; blocktris.c:3739      JMP L_455
.org 0x31B8
    LDI16 RP0,0x000A ; blocktris.c:3740      LDI16 RP0,0x000A
.org 0x31BC
    PUSH16 RP0 ; blocktris.c:3741      PUSH16 RP0
.org 0x31BE
    LDXI R0,[RP3+6] ; blocktris.c:3742      LDXI R0,[RP3+6]
.org 0x31C1
    LDI R1,0x00 ; blocktris.c:3743      LDI R1,0
.org 0x31C4
    SAR R1 ; blocktris.c:3744      SAR R1
.org 0x31C6
    RCR R0 ; blocktris.c:3745      RCR R0
.org 0x31C8
    SAR R1 ; blocktris.c:3746      SAR R1
.org 0x31CA
    RCR R0 ; blocktris.c:3747      RCR R0
.org 0x31CC
    SAR R1 ; blocktris.c:3748      SAR R1
.org 0x31CE
    RCR R0 ; blocktris.c:3749      RCR R0
.org 0x31D0
    ANDI R0,0x0F ; blocktris.c:3750      ANDI R0,15
.org 0x31D3
    LDI R1,0x00 ; blocktris.c:3751      LDI R1,0
.org 0x31D6
    MOV16 RP1,RP0 ; blocktris.c:3752      MOV16 RP1,RP0
.org 0x31D8
    POP16 RP0 ; blocktris.c:3753      POP16 RP0
.org 0x31DA
    ADD16 RP0,RP1 ; blocktris.c:3754      ADD16 RP0,RP1
.org 0x31DC
    LDI R1,0x00 ; blocktris.c:3755      LDI R1,0
.org 0x31DF
    LDI R1,0x00 ; blocktris.c:3756      LDI R1,0
.org 0x31E2
    PUSH16 RP0 ; blocktris.c:3757      PUSH16 RP0
.org 0x31E4
    LDI16 RP0,0x000F ; blocktris.c:3758      LDI16 RP0,0x000F
.org 0x31E8
    LDI R1,0x00 ; blocktris.c:3759      LDI R1,0
.org 0x31EB
    PUSH16 RP0 ; blocktris.c:3760      PUSH16 RP0
.org 0x31ED
    LDI16 RP0,0x0002 ; blocktris.c:3761      LDI16 RP0,0x0002
.org 0x31F1
    PUSH16 RP0 ; blocktris.c:3762      PUSH16 RP0
.org 0x31F3
    LDXI R0,[RP3+6] ; blocktris.c:3763      LDXI R0,[RP3+6]
.org 0x31F6
    LDI R1,0x00 ; blocktris.c:3764      LDI R1,0
.org 0x31F9
    SAR R1 ; blocktris.c:3765      SAR R1
.org 0x31FB
    RCR R0 ; blocktris.c:3766      RCR R0
.org 0x31FD
    SAR R1 ; blocktris.c:3767      SAR R1
.org 0x31FF
    RCR R0 ; blocktris.c:3768      RCR R0
.org 0x3201
    SAR R1 ; blocktris.c:3769      SAR R1
.org 0x3203
    RCR R0 ; blocktris.c:3770      RCR R0
.org 0x3205
    LDI16 RP1,0x0007 ; blocktris.c:3771      LDI16 RP1,0x0007
.org 0x3209
    CALL 0x3562 ; blocktris.c:3772      CALL __sdiv
.org 0x320C
    MOV16 RP0,RP2 ; blocktris.c:3773      MOV16 RP0,RP2
.org 0x320E
    MOV16 RP1,RP0 ; blocktris.c:3774      MOV16 RP1,RP0
.org 0x3210
    POP16 RP0 ; blocktris.c:3775      POP16 RP0
.org 0x3212
    ADD16 RP0,RP1 ; blocktris.c:3776      ADD16 RP0,RP1
.org 0x3214
    LDI R1,0x00 ; blocktris.c:3777      LDI R1,0
.org 0x3217
    LDI R1,0x00 ; blocktris.c:3778      LDI R1,0
.org 0x321A
    PUSH16 RP0 ; blocktris.c:3779      PUSH16 RP0
.org 0x321C
    CALL 0x15B5 ; blocktris.c:3780      CALL c_707574
.org 0x321F
    ADJSP +6 ; blocktris.c:3781      ADJSP +6
.org 0x3221
    LDI16 RP0,0x000A ; blocktris.c:3782      LDI16 RP0,0x000A
.org 0x3225
    PUSH16 RP0 ; blocktris.c:3783      PUSH16 RP0
.org 0x3227
    LDXI R0,[RP3+6] ; blocktris.c:3784      LDXI R0,[RP3+6]
.org 0x322A
    LDI R1,0x00 ; blocktris.c:3785      LDI R1,0
.org 0x322D
    SAR R1 ; blocktris.c:3786      SAR R1
.org 0x322F
    RCR R0 ; blocktris.c:3787      RCR R0
.org 0x3231
    SAR R1 ; blocktris.c:3788      SAR R1
.org 0x3233
    RCR R0 ; blocktris.c:3789      RCR R0
.org 0x3235
    SAR R1 ; blocktris.c:3790      SAR R1
.org 0x3237
    RCR R0 ; blocktris.c:3791      RCR R0
.org 0x3239
    LDI16 RP1,0x000F ; blocktris.c:3792      LDI16 RP1,0x000F
.org 0x323D
    ADD16 RP0,RP1 ; blocktris.c:3793      ADD16 RP0,RP1
.org 0x323F
    ANDI R0,0x0F ; blocktris.c:3794      ANDI R0,15
.org 0x3242
    LDI R1,0x00 ; blocktris.c:3795      LDI R1,0
.org 0x3245
    MOV16 RP1,RP0 ; blocktris.c:3796      MOV16 RP1,RP0
.org 0x3247
    POP16 RP0 ; blocktris.c:3797      POP16 RP0
.org 0x3249
    ADD16 RP0,RP1 ; blocktris.c:3798      ADD16 RP0,RP1
.org 0x324B
    LDI R1,0x00 ; blocktris.c:3799      LDI R1,0
.org 0x324E
    LDI R1,0x00 ; blocktris.c:3800      LDI R1,0
.org 0x3251
    PUSH16 RP0 ; blocktris.c:3801      PUSH16 RP0
.org 0x3253
    LDI16 RP0,0x000F ; blocktris.c:3802      LDI16 RP0,0x000F
.org 0x3257
    LDI R1,0x00 ; blocktris.c:3803      LDI R1,0
.org 0x325A
    PUSH16 RP0 ; blocktris.c:3804      PUSH16 RP0
.org 0x325C
    LDI16 RP0,0x0000 ; blocktris.c:3805      LDI16 RP0,0x0000
.org 0x3260
    LDI R1,0x00 ; blocktris.c:3806      LDI R1,0
.org 0x3263
    PUSH16 RP0 ; blocktris.c:3807      PUSH16 RP0
.org 0x3265
    CALL 0x15B5 ; blocktris.c:3808      CALL c_707574
.org 0x3268
    ADJSP +6 ; blocktris.c:3809      ADJSP +6
.org 0x326A
    LDXI R0,[RP3+3] ; blocktris.c:3814      LDXI R0,[RP3+3]
.org 0x326D
    LDI R1,0x00 ; blocktris.c:3815      LDI R1,0
.org 0x3270
    ANDI R0,0x08 ; blocktris.c:3816      ANDI R0,8
.org 0x3273
    LDI R1,0x00 ; blocktris.c:3817      LDI R1,0
.org 0x3276
    OR R0,R1 ; blocktris.c:3818      OR R0,R1
.org 0x3278
    BNE +3 ; blocktris.c:3819      BNE +3
.org 0x327A
    JMP 0x32F8 ; blocktris.c:3820      JMP L_458
.org 0x327D
    LD R0,[0x84F5] ; blocktris.c:3821      LD R0,[c_7374617465]
.org 0x3281
    LDI R1,0x00 ; blocktris.c:3822      LDI R1,0
.org 0x3284
    LDI16 RP1,0x0001 ; blocktris.c:3823      LDI16 RP1,0x0001
.org 0x3288
    CMP16 RP0,RP1 ; blocktris.c:3824      CMP16 RP0,RP1
.org 0x328A
    BNE +45 ; blocktris.c:3825      BNE L_461
.org 0x328C
    LDI16 RP0,0x0003 ; blocktris.c:3827      LDI16 RP0,0x0003
.org 0x3290
    LDI R1,0x00 ; blocktris.c:3828      LDI R1,0
.org 0x3293
    ST [0x84F5],R0 ; blocktris.c:3829      ST [c_7374617465+0],R0
.org 0x3297
    CALL 0x1A0E ; blocktris.c:3830      CALL c_73696C656E6365
.org 0x329A
    LDI16 RP0,0x0017 ; blocktris.c:3831      LDI16 RP0,0x0017
.org 0x329E
    LDI R1,0x00 ; blocktris.c:3832      LDI R1,0
.org 0x32A1
    PUSH16 RP0 ; blocktris.c:3833      PUSH16 RP0
.org 0x32A3
    LDI16 RP0,0x001B ; blocktris.c:3834      LDI16 RP0,0x001B
.org 0x32A7
    LDI R1,0x00 ; blocktris.c:3835      LDI R1,0
.org 0x32AA
    PUSH16 RP0 ; blocktris.c:3836      PUSH16 RP0
.org 0x32AC
    LDI16 RP0,0x367B ; blocktris.c:3837      LDI16 RP0,str_15
.org 0x32B0
    PUSH16 RP0 ; blocktris.c:3838      PUSH16 RP0
.org 0x32B2
    CALL 0x1298 ; blocktris.c:3839      CALL c_746578745F6174
.org 0x32B5
    ADJSP +6 ; blocktris.c:3840      ADJSP +6
.org 0x32B7
    JR +60 ; blocktris.c:3842      JR L_462
.org 0x32B9
    LD R0,[0x84F5] ; blocktris.c:3844      LD R0,[c_7374617465]
.org 0x32BD
    LDI R1,0x00 ; blocktris.c:3845      LDI R1,0
.org 0x32C0
    LDI16 RP1,0x0003 ; blocktris.c:3846      LDI16 RP1,0x0003
.org 0x32C4
    CMP16 RP0,RP1 ; blocktris.c:3847      CMP16 RP0,RP1
.org 0x32C6
    BNE +42 ; blocktris.c:3848      BNE L_464
.org 0x32C8
    LDI16 RP0,0x0001 ; blocktris.c:3850      LDI16 RP0,0x0001
.org 0x32CC
    LDI R1,0x00 ; blocktris.c:3851      LDI R1,0
.org 0x32CF
    ST [0x84F5],R0 ; blocktris.c:3852      ST [c_7374617465+0],R0
.org 0x32D3
    LDI16 RP0,0x0017 ; blocktris.c:3853      LDI16 RP0,0x0017
.org 0x32D7
    LDI R1,0x00 ; blocktris.c:3854      LDI R1,0
.org 0x32DA
    PUSH16 RP0 ; blocktris.c:3855      PUSH16 RP0
.org 0x32DC
    LDI16 RP0,0x001B ; blocktris.c:3856      LDI16 RP0,0x001B
.org 0x32E0
    LDI R1,0x00 ; blocktris.c:3857      LDI R1,0
.org 0x32E3
    PUSH16 RP0 ; blocktris.c:3858      PUSH16 RP0
.org 0x32E5
    LDI16 RP0,0x3682 ; blocktris.c:3859      LDI16 RP0,str_16
.org 0x32E9
    PUSH16 RP0 ; blocktris.c:3860      PUSH16 RP0
.org 0x32EB
    CALL 0x1298 ; blocktris.c:3861      CALL c_746578745F6174
.org 0x32EE
    ADJSP +6 ; blocktris.c:3862      ADJSP +6
.org 0x32F0
    JR +3 ; blocktris.c:3864      JR L_465
.org 0x32F2
    CALL 0x2A99 ; blocktris.c:3866      CALL c_73746172745F67616D65
.org 0x32F5
    JMP 0x3532 ; blocktris.c:3869      JMP L_436
.org 0x32F8
    LD R0,[0x84F5] ; blocktris.c:3872      LD R0,[c_7374617465]
.org 0x32FC
    LDI R1,0x00 ; blocktris.c:3873      LDI R1,0
.org 0x32FF
    LDI16 RP1,0x0001 ; blocktris.c:3874      LDI16 RP1,0x0001
.org 0x3303
    CMP16 RP0,RP1 ; blocktris.c:3875      CMP16 RP0,RP1
.org 0x3305
    BEQ +3 ; blocktris.c:3876      BEQ L_467
.org 0x3307
    JMP 0x3532 ; blocktris.c:3878      JMP L_436
.org 0x330A
    LDXI R0,[RP3+3] ; blocktris.c:3880      LDXI R0,[RP3+3]
.org 0x330D
    LDI R1,0x00 ; blocktris.c:3881      LDI R1,0
.org 0x3310
    ANDI R0,0x11 ; blocktris.c:3882      ANDI R0,17
.org 0x3313
    LDI R1,0x00 ; blocktris.c:3883      LDI R1,0
.org 0x3316
    OR R0,R1 ; blocktris.c:3884      OR R0,R1
.org 0x3318
    BEQ +3 ; blocktris.c:3885      BEQ L_469
.org 0x331A
    CALL 0x292B ; blocktris.c:3887      CALL c_726F74617465
.org 0x331D
    LD R0,[0x84F8] ; blocktris.c:3889      LD R0,[c_726570656174]
.org 0x3321
    LDI R1,0x00 ; blocktris.c:3890      LDI R1,0
.org 0x3324
    OR R0,R1 ; blocktris.c:3891      OR R0,R1
.org 0x3326
    BEQ +16 ; blocktris.c:3892      BEQ L_471
.org 0x3328
    LD R0,[0x84F8] ; blocktris.c:3894      LD R0,[c_726570656174]
.org 0x332C
    LDI R1,0x00 ; blocktris.c:3895      LDI R1,0
.org 0x332F
    DEC16 RP0 ; blocktris.c:3896      DEC16 RP0
.org 0x3331
    LDI R1,0x00 ; blocktris.c:3897      LDI R1,0
.org 0x3334
    ST [0x84F8],R0 ; blocktris.c:3898      ST [c_726570656174+0],R0
.org 0x3338
    LDXI R0,[RP3+2] ; blocktris.c:3900      LDXI R0,[RP3+2]
.org 0x333B
    LDI R1,0x00 ; blocktris.c:3901      LDI R1,0
.org 0x333E
    ANDI R0,0xC0 ; blocktris.c:3902      ANDI R0,192
.org 0x3341
    LDI R1,0x00 ; blocktris.c:3903      LDI R1,0
.org 0x3344
    OR R0,R1 ; blocktris.c:3904      OR R0,R1
.org 0x3346
    BEQ +61 ; blocktris.c:3905      BEQ L_475
.org 0x3348
    LD R0,[0x84F8] ; blocktris.c:3907      LD R0,[c_726570656174]
.org 0x334C
    LDI R1,0x00 ; blocktris.c:3908      LDI R1,0
.org 0x334F
    OR R0,R1 ; blocktris.c:3909      OR R0,R1
.org 0x3351
    LDI16 RP0,0x0000 ; blocktris.c:3910      LDI16 RP0,0
.org 0x3355
    BNE +2 ; blocktris.c:3911      BNE +2
.org 0x3357
    INC16 RP0 ; blocktris.c:3912      INC16 RP0
.org 0x3359
    OR R0,R1 ; blocktris.c:3913      OR R0,R1
.org 0x335B
    BNE +24 ; blocktris.c:3914      BNE L_477
.org 0x335D
    LDXI R0,[RP3+3] ; blocktris.c:3916      LDXI R0,[RP3+3]
.org 0x3360
    LDI R1,0x00 ; blocktris.c:3917      LDI R1,0
.org 0x3363
    ANDI R0,0xC0 ; blocktris.c:3918      ANDI R0,192
.org 0x3366
    LDI R1,0x00 ; blocktris.c:3919      LDI R1,0
.org 0x3369
    OR R0,R1 ; blocktris.c:3920      OR R0,R1
.org 0x336B
    LDI16 RP0,0x0000 ; blocktris.c:3921      LDI16 RP0,0
.org 0x336F
    BEQ +2 ; blocktris.c:3922      BEQ +2
.org 0x3371
    INC16 RP0 ; blocktris.c:3923      INC16 RP0
.org 0x3373
    JR +4 ; blocktris.c:3924      JR L_478
.org 0x3375
    LDI16 RP0,0x0001 ; blocktris.c:3926      LDI16 RP0,1
.org 0x3379
    OR R0,R1 ; blocktris.c:3928      OR R0,R1
.org 0x337B
    LDI16 RP0,0x0000 ; blocktris.c:3929      LDI16 RP0,0
.org 0x337F
    BEQ +2 ; blocktris.c:3930      BEQ +2
.org 0x3381
    INC16 RP0 ; blocktris.c:3931      INC16 RP0
.org 0x3383
    JR +4 ; blocktris.c:3932      JR L_476
.org 0x3385
    LDI16 RP0,0x0000 ; blocktris.c:3934      LDI16 RP0,0
.org 0x3389
    OR R0,R1 ; blocktris.c:3936      OR R0,R1
.org 0x338B
    BNE +3 ; blocktris.c:3937      BNE +3
.org 0x338D
    JMP 0x3453 ; blocktris.c:3938      JMP L_473
.org 0x3390
    LDI16 RP0,0x0005 ; blocktris.c:3939      LDI16 RP0,0x0005
.org 0x3394
    LDI R1,0x00 ; blocktris.c:3940      LDI R1,0
.org 0x3397
    ST [0x84F8],R0 ; blocktris.c:3941      ST [c_726570656174+0],R0
.org 0x339B
    LDXI R0,[RP3+2] ; blocktris.c:3942      LDXI R0,[RP3+2]
.org 0x339E
    LDI R1,0x00 ; blocktris.c:3943      LDI R1,0
.org 0x33A1
    ANDI R0,0x40 ; blocktris.c:3944      ANDI R0,64
.org 0x33A4
    LDI R1,0x00 ; blocktris.c:3945      LDI R1,0
.org 0x33A7
    OR R0,R1 ; blocktris.c:3946      OR R0,R1
.org 0x33A9
    BEQ +43 ; blocktris.c:3947      BEQ L_482
.org 0x33AB
    LD16 RP0,[0x8505] ; blocktris.c:3949      LD16 RP0,[c_7078]
.org 0x33AF
    DEC16 RP0 ; blocktris.c:3950      DEC16 RP0
.org 0x33B1
    PUSH16 RP0 ; blocktris.c:3951      PUSH16 RP0
.org 0x33B3
    LD16 RP0,[0x8507] ; blocktris.c:3952      LD16 RP0,[c_7079]
.org 0x33B7
    PUSH16 RP0 ; blocktris.c:3953      PUSH16 RP0
.org 0x33B9
    LD R0,[0x84F2] ; blocktris.c:3954      LD R0,[c_726F74]
.org 0x33BD
    LDI R1,0x00 ; blocktris.c:3955      LDI R1,0
.org 0x33C0
    LDI R1,0x00 ; blocktris.c:3956      LDI R1,0
.org 0x33C3
    PUSH16 RP0 ; blocktris.c:3957      PUSH16 RP0
.org 0x33C5
    CALL 0x1ECB ; blocktris.c:3958      CALL c_66697473
.org 0x33C8
    ADJSP +6 ; blocktris.c:3959      ADJSP +6
.org 0x33CA
    OR R0,R1 ; blocktris.c:3960      OR R0,R1
.org 0x33CC
    LDI16 RP0,0x0000 ; blocktris.c:3961      LDI16 RP0,0
.org 0x33D0
    BEQ +2 ; blocktris.c:3962      BEQ +2
.org 0x33D2
    INC16 RP0 ; blocktris.c:3963      INC16 RP0
.org 0x33D4
    JR +4 ; blocktris.c:3964      JR L_483
.org 0x33D6
    LDI16 RP0,0x0000 ; blocktris.c:3966      LDI16 RP0,0
.org 0x33DA
    OR R0,R1 ; blocktris.c:3968      OR R0,R1
.org 0x33DC
    BEQ +26 ; blocktris.c:3969      BEQ L_480
.org 0x33DE
    LD16 RP0,[0x8505] ; blocktris.c:3971      LD16 RP0,[c_7078]
.org 0x33E2
    DEC16 RP0 ; blocktris.c:3972      DEC16 RP0
.org 0x33E4
    ST16 [0x8505],RP0 ; blocktris.c:3973      ST16 [c_7078+0],RP0
.org 0x33E8
    LDI16 RP0,0x0000 ; blocktris.c:3974      LDI16 RP0,0x0000
.org 0x33EC
    LDI R1,0x00 ; blocktris.c:3975      LDI R1,0
.org 0x33EF
    PUSH16 RP0 ; blocktris.c:3976      PUSH16 RP0
.org 0x33F1
    CALL 0x1A6D ; blocktris.c:3977      CALL c_656666656374
.org 0x33F4
    ADJSP +2 ; blocktris.c:3978      ADJSP +2
.org 0x33F6
    JR +91 ; blocktris.c:3980      JR L_481
.org 0x33F8
    LDXI R0,[RP3+2] ; blocktris.c:3982      LDXI R0,[RP3+2]
.org 0x33FB
    LDI R1,0x00 ; blocktris.c:3983      LDI R1,0
.org 0x33FE
    ANDI R0,0x80 ; blocktris.c:3984      ANDI R0,128
.org 0x3401
    LDI R1,0x00 ; blocktris.c:3985      LDI R1,0
.org 0x3404
    OR R0,R1 ; blocktris.c:3986      OR R0,R1
.org 0x3406
    BEQ +43 ; blocktris.c:3987      BEQ L_487
.org 0x3408
    LD16 RP0,[0x8505] ; blocktris.c:3989      LD16 RP0,[c_7078]
.org 0x340C
    INC16 RP0 ; blocktris.c:3990      INC16 RP0
.org 0x340E
    PUSH16 RP0 ; blocktris.c:3991      PUSH16 RP0
.org 0x3410
    LD16 RP0,[0x8507] ; blocktris.c:3992      LD16 RP0,[c_7079]
.org 0x3414
    PUSH16 RP0 ; blocktris.c:3993      PUSH16 RP0
.org 0x3416
    LD R0,[0x84F2] ; blocktris.c:3994      LD R0,[c_726F74]
.org 0x341A
    LDI R1,0x00 ; blocktris.c:3995      LDI R1,0
.org 0x341D
    LDI R1,0x00 ; blocktris.c:3996      LDI R1,0
.org 0x3420
    PUSH16 RP0 ; blocktris.c:3997      PUSH16 RP0
.org 0x3422
    CALL 0x1ECB ; blocktris.c:3998      CALL c_66697473
.org 0x3425
    ADJSP +6 ; blocktris.c:3999      ADJSP +6
.org 0x3427
    OR R0,R1 ; blocktris.c:4000      OR R0,R1
.org 0x3429
    LDI16 RP0,0x0000 ; blocktris.c:4001      LDI16 RP0,0
.org 0x342D
    BEQ +2 ; blocktris.c:4002      BEQ +2
.org 0x342F
    INC16 RP0 ; blocktris.c:4003      INC16 RP0
.org 0x3431
    JR +4 ; blocktris.c:4004      JR L_488
.org 0x3433
    LDI16 RP0,0x0000 ; blocktris.c:4006      LDI16 RP0,0
.org 0x3437
    OR R0,R1 ; blocktris.c:4008      OR R0,R1
.org 0x3439
    BEQ +24 ; blocktris.c:4009      BEQ L_485
.org 0x343B
    LD16 RP0,[0x8505] ; blocktris.c:4011      LD16 RP0,[c_7078]
.org 0x343F
    INC16 RP0 ; blocktris.c:4012      INC16 RP0
.org 0x3441
    ST16 [0x8505],RP0 ; blocktris.c:4013      ST16 [c_7078+0],RP0
.org 0x3445
    LDI16 RP0,0x0000 ; blocktris.c:4014      LDI16 RP0,0x0000
.org 0x3449
    LDI R1,0x00 ; blocktris.c:4015      LDI R1,0
.org 0x344C
    PUSH16 RP0 ; blocktris.c:4016      PUSH16 RP0
.org 0x344E
    CALL 0x1A6D ; blocktris.c:4017      CALL c_656666656374
.org 0x3451
    ADJSP +2 ; blocktris.c:4018      ADJSP +2
.org 0x3453
    LDXI R0,[RP3+4] ; blocktris.c:4024      LDXI R0,[RP3+4]
.org 0x3456
    LDI R1,0x00 ; blocktris.c:4025      LDI R1,0
.org 0x3459
    OR R0,R1 ; blocktris.c:4026      OR R0,R1
.org 0x345B
    BNE +24 ; blocktris.c:4027      BNE L_492
.org 0x345D
    LDXI R0,[RP3+3] ; blocktris.c:4029      LDXI R0,[RP3+3]
.org 0x3460
    LDI R1,0x00 ; blocktris.c:4030      LDI R1,0
.org 0x3463
    ANDI R0,0x02 ; blocktris.c:4031      ANDI R0,2
.org 0x3466
    LDI R1,0x00 ; blocktris.c:4032      LDI R1,0
.org 0x3469
    OR R0,R1 ; blocktris.c:4033      OR R0,R1
.org 0x346B
    LDI16 RP0,0x0000 ; blocktris.c:4034      LDI16 RP0,0
.org 0x346F
    BEQ +2 ; blocktris.c:4035      BEQ +2
.org 0x3471
    INC16 RP0 ; blocktris.c:4036      INC16 RP0
.org 0x3473
    JR +4 ; blocktris.c:4037      JR L_493
.org 0x3475
    LDI16 RP0,0x0001 ; blocktris.c:4039      LDI16 RP0,1
.org 0x3479
    OR R0,R1 ; blocktris.c:4041      OR R0,R1
.org 0x347B
    BEQ +63 ; blocktris.c:4042      BEQ L_490
.org 0x347D
    LD16 RP0,[0x8505] ; blocktris.c:4045      LD16 RP0,[c_7078]
.org 0x3481
    PUSH16 RP0 ; blocktris.c:4046      PUSH16 RP0
.org 0x3483
    LD16 RP0,[0x8507] ; blocktris.c:4047      LD16 RP0,[c_7079]
.org 0x3487
    INC16 RP0 ; blocktris.c:4048      INC16 RP0
.org 0x3489
    PUSH16 RP0 ; blocktris.c:4049      PUSH16 RP0
.org 0x348B
    LD R0,[0x84F2] ; blocktris.c:4050      LD R0,[c_726F74]
.org 0x348F
    LDI R1,0x00 ; blocktris.c:4051      LDI R1,0
.org 0x3492
    LDI R1,0x00 ; blocktris.c:4052      LDI R1,0
.org 0x3495
    PUSH16 RP0 ; blocktris.c:4053      PUSH16 RP0
.org 0x3497
    CALL 0x1ECB ; blocktris.c:4054      CALL c_66697473
.org 0x349A
    ADJSP +6 ; blocktris.c:4055      ADJSP +6
.org 0x349C
    OR R0,R1 ; blocktris.c:4056      OR R0,R1
.org 0x349E
    BEQ +23 ; blocktris.c:4057      BEQ L_498
.org 0x34A0
    LD16 RP0,[0x8507] ; blocktris.c:4059      LD16 RP0,[c_7079]
.org 0x34A4
    INC16 RP0 ; blocktris.c:4060      INC16 RP0
.org 0x34A6
    ST16 [0x8507],RP0 ; blocktris.c:4061      ST16 [c_7079+0],RP0
.org 0x34AA
    LDI16 RP0,0x0002 ; blocktris.c:4062      LDI16 RP0,0x0002
.org 0x34AE
    PUSH16 RP0 ; blocktris.c:4063      PUSH16 RP0
.org 0x34B0
    CALL 0x24A9 ; blocktris.c:4064      CALL c_6164645F73636F7265
.org 0x34B3
    ADJSP +2 ; blocktris.c:4065      ADJSP +2
.org 0x34B5
    JR -58 ; blocktris.c:4068      JR L_496
.org 0x34B7
    CALL 0x250D ; blocktris.c:4071      CALL c_6C6F636B
.org 0x34BA
    JR +100 ; blocktris.c:4073      JR L_491
.org 0x34BC
    LDI16 RP0,0x0030 ; blocktris.c:4075      LDI16 RP0,0x0030
.org 0x34C0
    PUSH16 RP0 ; blocktris.c:4076      PUSH16 RP0
.org 0x34C2
    LD R0,[0x84F6] ; blocktris.c:4077      LD R0,[c_6C6576656C]
.org 0x34C6
    LDI R1,0x00 ; blocktris.c:4078      LDI R1,0
.org 0x34C9
    DEC16 RP0 ; blocktris.c:4079      DEC16 RP0
.org 0x34CB
    SHL R0 ; blocktris.c:4080      SHL R0
.org 0x34CD
    RCL R1 ; blocktris.c:4081      RCL R1
.org 0x34CF
    MOV16 RP1,RP0 ; blocktris.c:4082      MOV16 RP1,RP0
.org 0x34D1
    POP16 RP0 ; blocktris.c:4083      POP16 RP0
.org 0x34D3
    SUB16 RP0,RP1 ; blocktris.c:4084      SUB16 RP0,RP1
.org 0x34D5
    LDI R1,0x00 ; blocktris.c:4085      LDI R1,0
.org 0x34D8
    LDI R1,0x00 ; blocktris.c:4086      LDI R1,0
.org 0x34DB
    STXI [RP3+5],R0 ; blocktris.c:4087      STXI [RP3+5],R0
.org 0x34DE
    LDXI R0,[RP3+2] ; blocktris.c:4088      LDXI R0,[RP3+2]
.org 0x34E1
    LDI R1,0x00 ; blocktris.c:4089      LDI R1,0
.org 0x34E4
    ANDI R0,0x20 ; blocktris.c:4090      ANDI R0,32
.org 0x34E7
    LDI R1,0x00 ; blocktris.c:4091      LDI R1,0
.org 0x34EA
    OR R0,R1 ; blocktris.c:4092      OR R0,R1
.org 0x34EC
    BEQ +10 ; blocktris.c:4093      BEQ L_501
.org 0x34EE
    LDI16 RP0,0x0003 ; blocktris.c:4095      LDI16 RP0,0x0003
.org 0x34F2
    LDI R1,0x00 ; blocktris.c:4096      LDI R1,0
.org 0x34F5
    STXI [RP3+5],R0 ; blocktris.c:4097      STXI [RP3+5],R0
.org 0x34F8
    LD R0,[0x84F7] ; blocktris.c:4099      LD R0,[c_636C6F636B]
.org 0x34FC
    LDI R1,0x00 ; blocktris.c:4100      LDI R1,0
.org 0x34FF
    INC16 RP0 ; blocktris.c:4101      INC16 RP0
.org 0x3501
    LDI R1,0x00 ; blocktris.c:4102      LDI R1,0
.org 0x3504
    ST [0x84F7],R0 ; blocktris.c:4103      ST [c_636C6F636B+0],R0
.org 0x3508
    LDXI R2,[RP3+5] ; blocktris.c:4104      LDXI R2,[RP3+5]
.org 0x350B
    LDI R3,0x00 ; blocktris.c:4105      LDI R3,0
.org 0x350E
    CMP16 RP0,RP1 ; blocktris.c:4106      CMP16 RP0,RP1
.org 0x3510
    BLT +14 ; blocktris.c:4107      BLT L_503
.org 0x3512
    LDI16 RP0,0x0000 ; blocktris.c:4109      LDI16 RP0,0x0000
.org 0x3516
    LDI R1,0x00 ; blocktris.c:4110      LDI R1,0
.org 0x3519
    ST [0x84F7],R0 ; blocktris.c:4111      ST [c_636C6F636B+0],R0
.org 0x351D
    CALL 0x28DD ; blocktris.c:4112      CALL c_646F776E
.org 0x3520
    LD R0,[0x84F5] ; blocktris.c:4117      LD R0,[c_7374617465]
.org 0x3524
    LDI R1,0x00 ; blocktris.c:4118      LDI R1,0
.org 0x3527
    LDI16 RP1,0x0001 ; blocktris.c:4119      LDI16 RP1,0x0001
.org 0x352B
    CMP16 RP0,RP1 ; blocktris.c:4120      CMP16 RP0,RP1
.org 0x352D
    BNE +3 ; blocktris.c:4121      BNE L_506
.org 0x352F
    CALL 0x21DB ; blocktris.c:4123      CALL c_72656E646572
.org 0x3532
    JMP 0x30C6 ; blocktris.c:4127      JMP L_435
.org 0x3535
    LDI16 RP0,0x0000 ; blocktris.c:4130      LDI16 RP0,0x0000
.org 0x3539
    JR +4 ; blocktris.c:4131      JR L_417
.org 0x353B
    LDI16 RP0,0x0000 ; blocktris.c:4133      LDI16 RP0,0
.org 0x353F
    LDI16 RP1,0x0010 ; blocktris.c:4135      LDI16 RP1,16
.org 0x3543
    ADD16 RP3,RP1 ; blocktris.c:4136      ADD16 RP3,RP1
.org 0x3545
    RET ; blocktris.c:4137      RET
.org 0x3546
    HALT ; blocktris.c:4139      HALT
.org 0x3547
    JR -3 ; blocktris.c:4140      JR __frame_fault
.org 0x3549
    LDI16 RP2,0x0000 ; blocktris.c:4143      LDI16 RP2,0
.org 0x354D
    SHR R3 ; blocktris.c:4145      SHR R3
.org 0x354F
    RCR R2 ; blocktris.c:4146      RCR R2
.org 0x3551
    BCC +2 ; blocktris.c:4147      BCC __mul_next
.org 0x3553
    ADD16 RP2,RP0 ; blocktris.c:4148      ADD16 RP2,RP0
.org 0x3555
    ADD16 RP0,RP0 ; blocktris.c:4150      ADD16 RP0,RP0
.org 0x3557
    TEST R3,R3 ; blocktris.c:4151      TEST R3,R3
.org 0x3559
    BNE -14 ; blocktris.c:4152      BNE __mul_loop
.org 0x355B
    TEST R2,R2 ; blocktris.c:4153      TEST R2,R2
.org 0x355D
    BNE -18 ; blocktris.c:4154      BNE __mul_loop
.org 0x355F
    MOV16 RP0,RP2 ; blocktris.c:4155      MOV16 RP0,RP2
.org 0x3561
    RET ; blocktris.c:4156      RET
.org 0x3562
    PUSH16 RP3 ; blocktris.c:4161      PUSH16 RP3
.org 0x3564
    LDI R7,0x00 ; blocktris.c:4162      LDI R7,0
.org 0x3567
    TEST R1,R1 ; blocktris.c:4163      TEST R1,R1
.org 0x3569
    BPL +9 ; blocktris.c:4164      BPL __div_rhs
.org 0x356B
    NOT R0 ; blocktris.c:4165      NOT R0
.org 0x356D
    NOT R1 ; blocktris.c:4166      NOT R1
.org 0x356F
    INC16 RP0 ; blocktris.c:4167      INC16 RP0
.org 0x3571
    LDI R7,0x03 ; blocktris.c:4168      LDI R7,3
.org 0x3574
    TEST R3,R3 ; blocktris.c:4170      TEST R3,R3
.org 0x3576
    BPL +16 ; blocktris.c:4171      BPL __div_run
.org 0x3578
    NOT R2 ; blocktris.c:4172      NOT R2
.org 0x357A
    NOT R3 ; blocktris.c:4173      NOT R3
.org 0x357C
    INC16 RP1 ; blocktris.c:4174      INC16 RP1
.org 0x357E
    XORI R7,0x01 ; blocktris.c:4175      XORI R7,1
.org 0x3581
    JR +5 ; blocktris.c:4176      JR __div_run
.org 0x3583
    PUSH16 RP3 ; blocktris.c:4178      PUSH16 RP3
.org 0x3585
    LDI R7,0x00 ; blocktris.c:4179      LDI R7,0
.org 0x3588
    MOV R6,R2 ; blocktris.c:4181      MOV R6,R2
.org 0x358A
    OR R6,R3 ; blocktris.c:4182      OR R6,R3
.org 0x358C
    BEQ +46 ; blocktris.c:4183      BEQ __div_zero
.org 0x358E
    LDI R6,0x10 ; blocktris.c:4184      LDI R6,16
.org 0x3591
    LDI16 RP2,0x0000 ; blocktris.c:4185      LDI16 RP2,0
.org 0x3595
    ADD16 RP0,RP0 ; blocktris.c:4187      ADD16 RP0,RP0
.org 0x3597
    ADC16 RP2,RP2 ; blocktris.c:4188      ADC16 RP2,RP2
.org 0x3599
    CMP16 RP2,RP1 ; blocktris.c:4189      CMP16 RP2,RP1
.org 0x359B
    BLO +4 ; blocktris.c:4190      BLO __div_next
.org 0x359D
    SUB16 RP2,RP1 ; blocktris.c:4191      SUB16 RP2,RP1
.org 0x359F
    INC16 RP0 ; blocktris.c:4192      INC16 RP0
.org 0x35A1
    DEC R6 ; blocktris.c:4194      DEC R6
.org 0x35A3
    BNE -16 ; blocktris.c:4195      BNE __div_loop
.org 0x35A5
    SHR R7 ; blocktris.c:4196      SHR R7
.org 0x35A7
    BCC +6 ; blocktris.c:4197      BCC __div_sign_r
.org 0x35A9
    NOT R0 ; blocktris.c:4198      NOT R0
.org 0x35AB
    NOT R1 ; blocktris.c:4199      NOT R1
.org 0x35AD
    INC16 RP0 ; blocktris.c:4200      INC16 RP0
.org 0x35AF
    SHR R7 ; blocktris.c:4202      SHR R7
.org 0x35B1
    BCC +6 ; blocktris.c:4203      BCC __div_done
.org 0x35B3
    NOT R4 ; blocktris.c:4204      NOT R4
.org 0x35B5
    NOT R5 ; blocktris.c:4205      NOT R5
.org 0x35B7
    INC16 RP2 ; blocktris.c:4206      INC16 RP2
.org 0x35B9
    POP16 RP3 ; blocktris.c:4208      POP16 RP3
.org 0x35BB
    RET ; blocktris.c:4209      RET
.org 0x35BC
    HALT ; blocktris.c:4211      HALT
.org 0x35BD
    JR -3 ; blocktris.c:4212      JR __div_zero
.org 0x35BF
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x35C9
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52,0x45,0x54,0x52,0x59,0x00
.org 0x35D8
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x35E2
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x35ED
    .byte 0x53,0x43,0x4F,0x52,0x45,0x00
.org 0x35F3
    .byte 0x4C,0x49,0x4E,0x45,0x53,0x00
.org 0x35F9
    .byte 0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x35FF
    .byte 0x42,0x45,0x53,0x54,0x00
.org 0x3604
    .byte 0x4E,0x45,0x58,0x54,0x00
.org 0x3609
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x55,0x50,0x20
.org 0x3619
    .byte 0x52,0x4F,0x54,0x41,0x54,0x45,0x00
.org 0x3620
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x44,0x52,0x4F,0x50,0x20,0x20,0x53,0x54,0x41,0x52
.org 0x3630
    .byte 0x54,0x20,0x50,0x41,0x55,0x53,0x45,0x00
.org 0x3638
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x3643
    .byte 0x41,0x48,0x4E,0x20,0x38,0x20,0x43,0x48,0x49,0x50,0x54,0x55,0x4E,0x45,0x20,0x45
.org 0x3653
    .byte 0x44,0x49,0x54,0x49,0x4F,0x4E,0x00
.org 0x365A
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x366A
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x366F
    .byte 0x54,0x41,0x42,0x20,0x54,0x4F,0x20,0x45,0x58,0x49,0x54,0x00
.org 0x367B
    .byte 0x50,0x41,0x55,0x53,0x45,0x44,0x00
.org 0x3682
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x3689
    .byte 0xF0,0x00,0x44,0x44,0x00,0x0F,0x22,0x22,0x66,0x00,0x66,0x00,0x66,0x00,0x66,0x00
.org 0x3699
    .byte 0x72,0x00,0x62,0x02,0x70,0x02,0x32,0x02,0x36,0x00,0x62,0x04,0x60,0x03,0x31,0x02
.org 0x36A9
    .byte 0x63,0x00,0x64,0x02,0x30,0x06,0x32,0x01,0x71,0x00,0x26,0x02,0x70,0x04,0x22,0x03
.org 0x36B9
    .byte 0x74,0x00,0x22,0x06,0x70,0x01,0x23,0x02
.org 0x36C1
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x36D1
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x36E1
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x36F1
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x3701
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x3711
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x3721
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x3731
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x3741
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x3751
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x3761
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x3771
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x3781
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x3791
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x37A1
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x37B1
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x37BD
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x37CD
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x37DD
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x37ED
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x37FD
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x380D
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x381D
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x382D
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x383D
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x384D
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x3853
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3863
    .byte 0x1E,0x1C,0x1B,0x00,0x17,0x1B,0x1E,0x00,0x23,0x1E,0x1C,0x1B,0x17,0x00,0x12,0x00
.org 0x3873
    .byte 0x1E,0x00,0x25,0x22,0x25,0x00,0x2A,0x25,0x22,0x25,0x1E,0x00,0x19,0x1E,0x25,0x00
.org 0x3883
    .byte 0x20,0x1E,0x1D,0x00,0x19,0x1D,0x20,0x00,0x25,0x20,0x1E,0x1D,0x19,0x00,0x14,0x00
.org 0x3893
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x38A3
    .byte 0x27,0x25,0x23,0x00,0x20,0x23,0x27,0x00,0x2C,0x27,0x25,0x23,0x20,0x00,0x1B,0x00
.org 0x38B3
    .byte 0x16,0x00,0x1D,0x1A,0x1D,0x00,0x22,0x1D,0x1A,0x1D,0x16,0x00,0x11,0x16,0x1D,0x00
.org 0x38C3
    .byte 0x22,0x20,0x1E,0x00,0x1B,0x1E,0x22,0x00,0x27,0x22,0x20,0x1E,0x1B,0x00,0x16,0x00
.org 0x38D3
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x38E3
    .byte 0x0B,0x00,0x0B,0x00,0x17,0x00,0x0B,0x00,0x12,0x00,0x0B,0x00,0x17,0x00,0x12,0x00
.org 0x38F3
    .byte 0x12,0x00,0x12,0x00,0x1E,0x00,0x12,0x00,0x19,0x00,0x12,0x00,0x1E,0x00,0x19,0x00
.org 0x3903
    .byte 0x0D,0x00,0x0D,0x00,0x19,0x00,0x0D,0x00,0x14,0x00,0x0D,0x00,0x19,0x00,0x14,0x00
.org 0x3913
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3923
    .byte 0x14,0x00,0x14,0x00,0x20,0x00,0x14,0x00,0x1B,0x00,0x14,0x00,0x20,0x00,0x1B,0x00
.org 0x3933
    .byte 0x0A,0x00,0x0A,0x00,0x16,0x00,0x0A,0x00,0x11,0x00,0x0A,0x00,0x16,0x00,0x11,0x00
.org 0x3943
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3953
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3963
    .byte 0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23
.org 0x3973
    .byte 0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A
.org 0x3983
    .byte 0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25
.org 0x3993
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x39A3
    .byte 0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C
.org 0x39B3
    .byte 0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22
.org 0x39C3
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x39D3
    .byte 0x00,0x00,0x12,0x01,0xFF,0x05,0xFF,0x0E,0xCF,0x08,0x5F,0x02,0x3F,0x0F,0x9F,0x04
.org 0x39E3
    .byte 0xF0,0x0F,0xFF,0x0F,0x44,0x04,0x77,0x07,0xAA,0x0A,0xCC,0x0C,0xEE,0x0E,0xFF,0x0F
