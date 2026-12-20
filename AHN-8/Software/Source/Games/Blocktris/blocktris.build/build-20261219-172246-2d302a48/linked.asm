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
    LDI16 RP2,0x052F ; LDI16 RP2,1327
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
    CALL 0x32AC ; CALL 12972
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; blocktris.c:154      LDI16 RP0,c_73686170655F78
.org 0x106A
    LDI16 RP1,0x3A8B ; blocktris.c:155      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0070 ; blocktris.c:156      LDI16 RP2,112
.org 0x1072
    PUSH16 RP3 ; blocktris.c:157      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; blocktris.c:159      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; blocktris.c:160      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; blocktris.c:161      INC16 RP0
.org 0x107A
    INC16 RP1 ; blocktris.c:162      INC16 RP1
.org 0x107C
    DEC16 RP2 ; blocktris.c:163      DEC16 RP2
.org 0x107E
    BNE -12 ; blocktris.c:164      BNE L_1
.org 0x1080
    POP16 RP3 ; blocktris.c:165      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8080 ; blocktris.c:167      LDI16 RP0,c_73686170655F79
.org 0x1086
    LDI16 RP1,0x3AFB ; blocktris.c:168      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x0070 ; blocktris.c:169      LDI16 RP2,112
.org 0x108E
    PUSH16 RP3 ; blocktris.c:170      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; blocktris.c:172      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; blocktris.c:173      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; blocktris.c:174      INC16 RP0
.org 0x1096
    INC16 RP1 ; blocktris.c:175      INC16 RP1
.org 0x1098
    DEC16 RP2 ; blocktris.c:176      DEC16 RP2
.org 0x109A
    BNE -12 ; blocktris.c:177      BNE L_2
.org 0x109C
    POP16 RP3 ; blocktris.c:178      POP16 RP3
.org 0x109E
    LDI16 RP0,0x80F0 ; blocktris.c:180      LDI16 RP0,c_666F6E745F726F7773
.org 0x10A2
    LDI16 RP1,0x3B6B ; blocktris.c:181      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x00FC ; blocktris.c:182      LDI16 RP2,252
.org 0x10AA
    PUSH16 RP3 ; blocktris.c:183      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; blocktris.c:185      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; blocktris.c:186      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; blocktris.c:187      INC16 RP0
.org 0x10B2
    INC16 RP1 ; blocktris.c:188      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; blocktris.c:189      DEC16 RP2
.org 0x10B6
    BNE -12 ; blocktris.c:190      BNE L_3
.org 0x10B8
    POP16 RP3 ; blocktris.c:191      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x81EC ; blocktris.c:193      LDI16 RP0,c_7468656D655F7069746368
.org 0x10BE
    LDI16 RP1,0x3C67 ; blocktris.c:194      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0096 ; blocktris.c:195      LDI16 RP2,150
.org 0x10C6
    PUSH16 RP3 ; blocktris.c:196      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; blocktris.c:198      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; blocktris.c:199      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; blocktris.c:200      INC16 RP0
.org 0x10CE
    INC16 RP1 ; blocktris.c:201      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; blocktris.c:202      DEC16 RP2
.org 0x10D2
    BNE -12 ; blocktris.c:203      BNE L_4
.org 0x10D4
    POP16 RP3 ; blocktris.c:204      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x8282 ; blocktris.c:206      LDI16 RP0,c_6C656164
.org 0x10DA
    LDI16 RP1,0x3CFD ; blocktris.c:207      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0080 ; blocktris.c:208      LDI16 RP2,128
.org 0x10E2
    PUSH16 RP3 ; blocktris.c:209      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; blocktris.c:211      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; blocktris.c:212      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; blocktris.c:213      INC16 RP0
.org 0x10EA
    INC16 RP1 ; blocktris.c:214      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; blocktris.c:215      DEC16 RP2
.org 0x10EE
    BNE -12 ; blocktris.c:216      BNE L_5
.org 0x10F0
    POP16 RP3 ; blocktris.c:217      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x8302 ; blocktris.c:219      LDI16 RP0,c_62617373
.org 0x10F6
    LDI16 RP1,0x3D7D ; blocktris.c:220      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0080 ; blocktris.c:221      LDI16 RP2,128
.org 0x10FE
    PUSH16 RP3 ; blocktris.c:222      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; blocktris.c:224      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; blocktris.c:225      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; blocktris.c:226      INC16 RP0
.org 0x1106
    INC16 RP1 ; blocktris.c:227      INC16 RP1
.org 0x1108
    DEC16 RP2 ; blocktris.c:228      DEC16 RP2
.org 0x110A
    BNE -12 ; blocktris.c:229      BNE L_6
.org 0x110C
    POP16 RP3 ; blocktris.c:230      POP16 RP3
.org 0x110E
    LDI16 RP0,0x8382 ; blocktris.c:232      LDI16 RP0,c_617270
.org 0x1112
    LDI16 RP1,0x3DFD ; blocktris.c:233      LDI16 RP1,init_6
.org 0x1116
    LDI16 RP2,0x0080 ; blocktris.c:234      LDI16 RP2,128
.org 0x111A
    PUSH16 RP3 ; blocktris.c:235      PUSH16 RP3
.org 0x111C
    LDX R6,[RP1] ; blocktris.c:237      LDX R6,[RP1]
.org 0x111E
    STX [RP0],R6 ; blocktris.c:238      STX [RP0],R6
.org 0x1120
    INC16 RP0 ; blocktris.c:239      INC16 RP0
.org 0x1122
    INC16 RP1 ; blocktris.c:240      INC16 RP1
.org 0x1124
    DEC16 RP2 ; blocktris.c:241      DEC16 RP2
.org 0x1126
    BNE -12 ; blocktris.c:242      BNE L_7
.org 0x1128
    POP16 RP3 ; blocktris.c:243      POP16 RP3
.org 0x112A
    LDI16 RP0,0x005B ; blocktris.c:245      LDI16 RP0,0x005B
.org 0x112E
    LDI R1,0x00 ; blocktris.c:246      LDI R1,0
.org 0x1131
    ST [0x8511],R0 ; blocktris.c:247      ST [c_73656564+0],R0
.org 0x1135
    LDI16 RP0,0x851C ; blocktris.c:249      LDI16 RP0,c_636F6C6F7273
.org 0x1139
    LDI16 RP1,0x3E7D ; blocktris.c:250      LDI16 RP1,init_7
.org 0x113D
    LDI16 RP2,0x0020 ; blocktris.c:251      LDI16 RP2,32
.org 0x1141
    PUSH16 RP3 ; blocktris.c:252      PUSH16 RP3
.org 0x1143
    LDX R6,[RP1] ; blocktris.c:254      LDX R6,[RP1]
.org 0x1145
    STX [RP0],R6 ; blocktris.c:255      STX [RP0],R6
.org 0x1147
    INC16 RP0 ; blocktris.c:256      INC16 RP0
.org 0x1149
    INC16 RP1 ; blocktris.c:257      INC16 RP1
.org 0x114B
    DEC16 RP2 ; blocktris.c:258      DEC16 RP2
.org 0x114D
    BNE -12 ; blocktris.c:259      BNE L_8
.org 0x114F
    POP16 RP3 ; blocktris.c:260      POP16 RP3
.org 0x1151
    RET ; blocktris.c:261      RET
.org 0x1152
    LDI16 RP1,0x0008 ; blocktris.c:265      LDI16 RP1,8
.org 0x1156
    SUB16 RP3,RP1 ; blocktris.c:266      SUB16 RP3,RP1
.org 0x1158
    LDI16 RP1,0xA000 ; blocktris.c:267      LDI16 RP1,0xA000
.org 0x115C
    CMP16 RP3,RP1 ; blocktris.c:268      CMP16 RP3,RP1
.org 0x115E
    BHS +3 ; blocktris.c:269      BHS +3
.org 0x1160
    JMP 0x3948 ; blocktris.c:270      JMP __frame_fault
.org 0x1163
    LDS16 RP0,[SP+2] ; blocktris.c:271      LDS16 RP0,[SP+2]
.org 0x1166
    STXI16 [RP3+0],RP0 ; blocktris.c:272      STXI16 [RP3+0],RP0
.org 0x1169
    LDI16 RP0,0xF104 ; blocktris.c:274      LDI16 RP0,0xF104
.org 0x116D
    PUSH16 RP0 ; blocktris.c:275      PUSH16 RP0
.org 0x116F
    LDXI16 RP0,[RP3+0] ; blocktris.c:276      LDXI16 RP0,[RP3+0]
.org 0x1172
    LDI R1,0x00 ; blocktris.c:277      LDI R1,0
.org 0x1175
    LDI R1,0x00 ; blocktris.c:278      LDI R1,0
.org 0x1178
    POP16 RP1 ; blocktris.c:279      POP16 RP1
.org 0x117A
    STX [RP1],R0 ; blocktris.c:280      STX [RP1],R0
.org 0x117C
    LDI16 RP0,0xF105 ; blocktris.c:281      LDI16 RP0,0xF105
.org 0x1180
    PUSH16 RP0 ; blocktris.c:282      PUSH16 RP0
.org 0x1182
    LDXI16 RP0,[RP3+0] ; blocktris.c:283      LDXI16 RP0,[RP3+0]
.org 0x1185
    MOV R0,R1 ; blocktris.c:284      MOV R0,R1
.org 0x1187
    LDI R1,0x00 ; blocktris.c:285      LDI R1,0
.org 0x118A
    LDI R1,0x00 ; blocktris.c:286      LDI R1,0
.org 0x118D
    LDI R1,0x00 ; blocktris.c:287      LDI R1,0
.org 0x1190
    POP16 RP1 ; blocktris.c:288      POP16 RP1
.org 0x1192
    STX [RP1],R0 ; blocktris.c:289      STX [RP1],R0
.org 0x1194
    LDI16 RP0,0x0000 ; blocktris.c:291      LDI16 RP0,0
.org 0x1198
    LDI16 RP1,0x0008 ; blocktris.c:293      LDI16 RP1,8
.org 0x119C
    ADD16 RP3,RP1 ; blocktris.c:294      ADD16 RP3,RP1
.org 0x119E
    RET ; blocktris.c:295      RET
.org 0x119F
    LDI16 RP1,0x0008 ; blocktris.c:299      LDI16 RP1,8
.org 0x11A3
    SUB16 RP3,RP1 ; blocktris.c:300      SUB16 RP3,RP1
.org 0x11A5
    LDI16 RP1,0xA000 ; blocktris.c:301      LDI16 RP1,0xA000
.org 0x11A9
    CMP16 RP3,RP1 ; blocktris.c:302      CMP16 RP3,RP1
.org 0x11AB
    BHS +3 ; blocktris.c:303      BHS +3
.org 0x11AD
    JMP 0x3948 ; blocktris.c:304      JMP __frame_fault
.org 0x11B0
    LDS16 RP0,[SP+2] ; blocktris.c:305      LDS16 RP0,[SP+2]
.org 0x11B3
    STXI [RP3+0],R0 ; blocktris.c:306      STXI [RP3+0],R0
.org 0x11B6
    LDI16 RP0,0xF106 ; blocktris.c:308      LDI16 RP0,0xF106
.org 0x11BA
    PUSH16 RP0 ; blocktris.c:309      PUSH16 RP0
.org 0x11BC
    LDXI R0,[RP3+0] ; blocktris.c:310      LDXI R0,[RP3+0]
.org 0x11BF
    LDI R1,0x00 ; blocktris.c:311      LDI R1,0
.org 0x11C2
    LDI R1,0x00 ; blocktris.c:312      LDI R1,0
.org 0x11C5
    POP16 RP1 ; blocktris.c:313      POP16 RP1
.org 0x11C7
    STX [RP1],R0 ; blocktris.c:314      STX [RP1],R0
.org 0x11C9
    LDI16 RP0,0xF106 ; blocktris.c:315      LDI16 RP0,0xF106
.org 0x11CD
    PUSH16 RP0 ; blocktris.c:316      PUSH16 RP0
.org 0x11CF
    LDI16 RP0,0x0000 ; blocktris.c:317      LDI16 RP0,0x0000
.org 0x11D3
    LDI R1,0x00 ; blocktris.c:318      LDI R1,0
.org 0x11D6
    POP16 RP1 ; blocktris.c:319      POP16 RP1
.org 0x11D8
    STX [RP1],R0 ; blocktris.c:320      STX [RP1],R0
.org 0x11DA
    LDI16 RP0,0x0000 ; blocktris.c:322      LDI16 RP0,0
.org 0x11DE
    LDI16 RP1,0x0008 ; blocktris.c:324      LDI16 RP1,8
.org 0x11E2
    ADD16 RP3,RP1 ; blocktris.c:325      ADD16 RP3,RP1
.org 0x11E4
    RET ; blocktris.c:326      RET
.org 0x11E5
    LDI16 RP1,0x0008 ; blocktris.c:330      LDI16 RP1,8
.org 0x11E9
    SUB16 RP3,RP1 ; blocktris.c:331      SUB16 RP3,RP1
.org 0x11EB
    LDI16 RP1,0xA000 ; blocktris.c:332      LDI16 RP1,0xA000
.org 0x11EF
    CMP16 RP3,RP1 ; blocktris.c:333      CMP16 RP3,RP1
.org 0x11F1
    BHS +3 ; blocktris.c:334      BHS +3
.org 0x11F3
    JMP 0x3948 ; blocktris.c:335      JMP __frame_fault
.org 0x11F6
    LDS16 RP0,[SP+2] ; blocktris.c:336      LDS16 RP0,[SP+2]
.org 0x11F9
    STXI [RP3+0],R0 ; blocktris.c:337      STXI [RP3+0],R0
.org 0x11FC
    LDXI R0,[RP3+0] ; blocktris.c:339      LDXI R0,[RP3+0]
.org 0x11FF
    LDI R1,0x00 ; blocktris.c:340      LDI R1,0
.org 0x1202
    LDI16 RP1,0x0041 ; blocktris.c:341      LDI16 RP1,0x0041
.org 0x1206
    CMP16 RP0,RP1 ; blocktris.c:342      CMP16 RP0,RP1
.org 0x1208
    BLT +34 ; blocktris.c:343      BLT L_20
.org 0x120A
    LDXI R0,[RP3+0] ; blocktris.c:345      LDXI R0,[RP3+0]
.org 0x120D
    LDI R1,0x00 ; blocktris.c:346      LDI R1,0
.org 0x1210
    LDI16 RP1,0x005A ; blocktris.c:347      LDI16 RP1,0x005A
.org 0x1214
    CMP16 RP0,RP1 ; blocktris.c:348      CMP16 RP0,RP1
.org 0x1216
    LDI16 RP0,0x0001 ; blocktris.c:349      LDI16 RP0,1
.org 0x121A
    BLE +4 ; blocktris.c:350      BLE +4
.org 0x121C
    LDI16 RP0,0x0000 ; blocktris.c:351      LDI16 RP0,0
.org 0x1220
    OR R0,R1 ; blocktris.c:352      OR R0,R1
.org 0x1222
    LDI16 RP0,0x0000 ; blocktris.c:353      LDI16 RP0,0
.org 0x1226
    BEQ +2 ; blocktris.c:354      BEQ +2
.org 0x1228
    INC16 RP0 ; blocktris.c:355      INC16 RP0
.org 0x122A
    JR +4 ; blocktris.c:356      JR L_21
.org 0x122C
    LDI16 RP0,0x0000 ; blocktris.c:358      LDI16 RP0,0
.org 0x1230
    OR R0,R1 ; blocktris.c:360      OR R0,R1
.org 0x1232
    BEQ +26 ; blocktris.c:361      BEQ L_18
.org 0x1234
    LDI16 RP0,0x0020 ; blocktris.c:363      LDI16 RP0,0x0020
.org 0x1238
    LDXI R2,[RP3+0] ; blocktris.c:364      LDXI R2,[RP3+0]
.org 0x123B
    LDI R3,0x00 ; blocktris.c:365      LDI R3,0
.org 0x123E
    ADD16 RP0,RP1 ; blocktris.c:366      ADD16 RP0,RP1
.org 0x1240
    LDI16 RP1,0x0041 ; blocktris.c:367      LDI16 RP1,0x0041
.org 0x1244
    SUB16 RP0,RP1 ; blocktris.c:368      SUB16 RP0,RP1
.org 0x1246
    LDI R1,0x00 ; blocktris.c:369      LDI R1,0
.org 0x1249
    LDI R1,0x00 ; blocktris.c:370      LDI R1,0
.org 0x124C
    JR +95 ; blocktris.c:371      JR L_15
.org 0x124E
    LDXI R0,[RP3+0] ; blocktris.c:373      LDXI R0,[RP3+0]
.org 0x1251
    LDI R1,0x00 ; blocktris.c:374      LDI R1,0
.org 0x1254
    LDI16 RP1,0x0030 ; blocktris.c:375      LDI16 RP1,0x0030
.org 0x1258
    CMP16 RP0,RP1 ; blocktris.c:376      CMP16 RP0,RP1
.org 0x125A
    BLT +34 ; blocktris.c:377      BLT L_24
.org 0x125C
    LDXI R0,[RP3+0] ; blocktris.c:379      LDXI R0,[RP3+0]
.org 0x125F
    LDI R1,0x00 ; blocktris.c:380      LDI R1,0
.org 0x1262
    LDI16 RP1,0x0039 ; blocktris.c:381      LDI16 RP1,0x0039
.org 0x1266
    CMP16 RP0,RP1 ; blocktris.c:382      CMP16 RP0,RP1
.org 0x1268
    LDI16 RP0,0x0001 ; blocktris.c:383      LDI16 RP0,1
.org 0x126C
    BLE +4 ; blocktris.c:384      BLE +4
.org 0x126E
    LDI16 RP0,0x0000 ; blocktris.c:385      LDI16 RP0,0
.org 0x1272
    OR R0,R1 ; blocktris.c:386      OR R0,R1
.org 0x1274
    LDI16 RP0,0x0000 ; blocktris.c:387      LDI16 RP0,0
.org 0x1278
    BEQ +2 ; blocktris.c:388      BEQ +2
.org 0x127A
    INC16 RP0 ; blocktris.c:389      INC16 RP0
.org 0x127C
    JR +4 ; blocktris.c:390      JR L_25
.org 0x127E
    LDI16 RP0,0x0000 ; blocktris.c:392      LDI16 RP0,0
.org 0x1282
    OR R0,R1 ; blocktris.c:394      OR R0,R1
.org 0x1284
    BEQ +26 ; blocktris.c:395      BEQ L_22
.org 0x1286
    LDI16 RP0,0x003A ; blocktris.c:397      LDI16 RP0,0x003A
.org 0x128A
    LDXI R2,[RP3+0] ; blocktris.c:398      LDXI R2,[RP3+0]
.org 0x128D
    LDI R3,0x00 ; blocktris.c:399      LDI R3,0
.org 0x1290
    ADD16 RP0,RP1 ; blocktris.c:400      ADD16 RP0,RP1
.org 0x1292
    LDI16 RP1,0x0030 ; blocktris.c:401      LDI16 RP1,0x0030
.org 0x1296
    SUB16 RP0,RP1 ; blocktris.c:402      SUB16 RP0,RP1
.org 0x1298
    LDI R1,0x00 ; blocktris.c:403      LDI R1,0
.org 0x129B
    LDI R1,0x00 ; blocktris.c:404      LDI R1,0
.org 0x129E
    JR +13 ; blocktris.c:405      JR L_15
.org 0x12A0
    LDI16 RP0,0x0000 ; blocktris.c:407      LDI16 RP0,0x0000
.org 0x12A4
    LDI R1,0x00 ; blocktris.c:408      LDI R1,0
.org 0x12A7
    JR +4 ; blocktris.c:409      JR L_15
.org 0x12A9
    LDI16 RP0,0x0000 ; blocktris.c:411      LDI16 RP0,0
.org 0x12AD
    LDI16 RP1,0x0008 ; blocktris.c:413      LDI16 RP1,8
.org 0x12B1
    ADD16 RP3,RP1 ; blocktris.c:414      ADD16 RP3,RP1
.org 0x12B3
    RET ; blocktris.c:415      RET
.org 0x12B4
    LDI16 RP1,0x0008 ; blocktris.c:419      LDI16 RP1,8
.org 0x12B8
    SUB16 RP3,RP1 ; blocktris.c:420      SUB16 RP3,RP1
.org 0x12BA
    LDI16 RP1,0xA000 ; blocktris.c:421      LDI16 RP1,0xA000
.org 0x12BE
    CMP16 RP3,RP1 ; blocktris.c:422      CMP16 RP3,RP1
.org 0x12C0
    BHS +3 ; blocktris.c:423      BHS +3
.org 0x12C2
    JMP 0x3948 ; blocktris.c:424      JMP __frame_fault
.org 0x12C5
    LDS16 RP0,[SP+6] ; blocktris.c:425      LDS16 RP0,[SP+6]
.org 0x12C8
    STXI [RP3+0],R0 ; blocktris.c:426      STXI [RP3+0],R0
.org 0x12CB
    LDS16 RP0,[SP+4] ; blocktris.c:427      LDS16 RP0,[SP+4]
.org 0x12CE
    STXI [RP3+1],R0 ; blocktris.c:428      STXI [RP3+1],R0
.org 0x12D1
    LDS16 RP0,[SP+2] ; blocktris.c:429      LDS16 RP0,[SP+2]
.org 0x12D4
    STXI16 [RP3+2],RP0 ; blocktris.c:430      STXI16 [RP3+2],RP0
.org 0x12D7
    LDI16 RP0,0xD600 ; blocktris.c:432      LDI16 RP0,0xD600
.org 0x12DB
    PUSH16 RP0 ; blocktris.c:433      PUSH16 RP0
.org 0x12DD
    LDXI R0,[RP3+1] ; blocktris.c:434      LDXI R0,[RP3+1]
.org 0x12E0
    LDI R1,0x00 ; blocktris.c:435      LDI R1,0
.org 0x12E3
    SHL R0 ; blocktris.c:436      SHL R0
.org 0x12E5
    RCL R1 ; blocktris.c:437      RCL R1
.org 0x12E7
    SHL R0 ; blocktris.c:438      SHL R0
.org 0x12E9
    RCL R1 ; blocktris.c:439      RCL R1
.org 0x12EB
    SHL R0 ; blocktris.c:440      SHL R0
.org 0x12ED
    RCL R1 ; blocktris.c:441      RCL R1
.org 0x12EF
    SHL R0 ; blocktris.c:442      SHL R0
.org 0x12F1
    RCL R1 ; blocktris.c:443      RCL R1
.org 0x12F3
    SHL R0 ; blocktris.c:444      SHL R0
.org 0x12F5
    RCL R1 ; blocktris.c:445      RCL R1
.org 0x12F7
    SHL R0 ; blocktris.c:446      SHL R0
.org 0x12F9
    RCL R1 ; blocktris.c:447      RCL R1
.org 0x12FB
    SHL R0 ; blocktris.c:448      SHL R0
.org 0x12FD
    RCL R1 ; blocktris.c:449      RCL R1
.org 0x12FF
    MOV16 RP1,RP0 ; blocktris.c:450      MOV16 RP1,RP0
.org 0x1301
    POP16 RP0 ; blocktris.c:451      POP16 RP0
.org 0x1303
    ADD16 RP0,RP1 ; blocktris.c:452      ADD16 RP0,RP1
.org 0x1305
    PUSH16 RP0 ; blocktris.c:453      PUSH16 RP0
.org 0x1307
    LDXI R0,[RP3+0] ; blocktris.c:454      LDXI R0,[RP3+0]
.org 0x130A
    LDI R1,0x00 ; blocktris.c:455      LDI R1,0
.org 0x130D
    SHL R0 ; blocktris.c:456      SHL R0
.org 0x130F
    RCL R1 ; blocktris.c:457      RCL R1
.org 0x1311
    MOV16 RP1,RP0 ; blocktris.c:458      MOV16 RP1,RP0
.org 0x1313
    POP16 RP0 ; blocktris.c:459      POP16 RP0
.org 0x1315
    ADD16 RP0,RP1 ; blocktris.c:460      ADD16 RP0,RP1
.org 0x1317
    PUSH16 RP0 ; blocktris.c:461      PUSH16 RP0
.org 0x1319
    CALL 0x1152 ; blocktris.c:462      CALL c_61646472657373
.org 0x131C
    ADJSP +2 ; blocktris.c:463      ADJSP +2
.org 0x131E
    JR +39 ; blocktris.c:464      JR L_33
.org 0x1320
    LDXI16 RP0,[RP3+2] ; blocktris.c:466      LDXI16 RP0,[RP3+2]
.org 0x1323
    LDX R0,[RP0] ; blocktris.c:467      LDX R0,[RP0]
.org 0x1325
    LDI R1,0x00 ; blocktris.c:468      LDI R1,0
.org 0x1328
    LDI R1,0x00 ; blocktris.c:469      LDI R1,0
.org 0x132B
    LDI R1,0x00 ; blocktris.c:470      LDI R1,0
.org 0x132E
    PUSH16 RP0 ; blocktris.c:471      PUSH16 RP0
.org 0x1330
    CALL 0x11E5 ; blocktris.c:472      CALL c_676C797068
.org 0x1333
    ADJSP +2 ; blocktris.c:473      ADJSP +2
.org 0x1335
    LDI R1,0x00 ; blocktris.c:474      LDI R1,0
.org 0x1338
    PUSH16 RP0 ; blocktris.c:475      PUSH16 RP0
.org 0x133A
    CALL 0x119F ; blocktris.c:476      CALL c_74696C65
.org 0x133D
    ADJSP +2 ; blocktris.c:477      ADJSP +2
.org 0x133F
    LDXI16 RP0,[RP3+2] ; blocktris.c:478      LDXI16 RP0,[RP3+2]
.org 0x1342
    INC16 RP0 ; blocktris.c:479      INC16 RP0
.org 0x1344
    STXI16 [RP3+2],RP0 ; blocktris.c:480      STXI16 [RP3+2],RP0
.org 0x1347
    LDXI16 RP0,[RP3+2] ; blocktris.c:484      LDXI16 RP0,[RP3+2]
.org 0x134A
    LDX R0,[RP0] ; blocktris.c:485      LDX R0,[RP0]
.org 0x134C
    LDI R1,0x00 ; blocktris.c:486      LDI R1,0
.org 0x134F
    OR R0,R1 ; blocktris.c:487      OR R0,R1
.org 0x1351
    BNE -51 ; blocktris.c:488      BNE L_30
.org 0x1353
    LDI16 RP0,0x0000 ; blocktris.c:493      LDI16 RP0,0
.org 0x1357
    LDI16 RP1,0x0008 ; blocktris.c:495      LDI16 RP1,8
.org 0x135B
    ADD16 RP3,RP1 ; blocktris.c:496      ADD16 RP3,RP1
.org 0x135D
    RET ; blocktris.c:497      RET
.org 0x135E
    LDI16 RP1,0x0008 ; blocktris.c:501      LDI16 RP1,8
.org 0x1362
    SUB16 RP3,RP1 ; blocktris.c:502      SUB16 RP3,RP1
.org 0x1364
    LDI16 RP1,0xA000 ; blocktris.c:503      LDI16 RP1,0xA000
.org 0x1368
    CMP16 RP3,RP1 ; blocktris.c:504      CMP16 RP3,RP1
.org 0x136A
    BHS +3 ; blocktris.c:505      BHS +3
.org 0x136C
    JMP 0x3948 ; blocktris.c:506      JMP __frame_fault
.org 0x136F
    LDS16 RP0,[SP+10] ; blocktris.c:507      LDS16 RP0,[SP+10]
.org 0x1372
    STXI [RP3+0],R0 ; blocktris.c:508      STXI [RP3+0],R0
.org 0x1375
    LDS16 RP0,[SP+8] ; blocktris.c:509      LDS16 RP0,[SP+8]
.org 0x1378
    STXI [RP3+1],R0 ; blocktris.c:510      STXI [RP3+1],R0
.org 0x137B
    LDS16 RP0,[SP+6] ; blocktris.c:511      LDS16 RP0,[SP+6]
.org 0x137E
    STXI [RP3+2],R0 ; blocktris.c:512      STXI [RP3+2],R0
.org 0x1381
    LDS16 RP0,[SP+4] ; blocktris.c:513      LDS16 RP0,[SP+4]
.org 0x1384
    STXI [RP3+3],R0 ; blocktris.c:514      STXI [RP3+3],R0
.org 0x1387
    LDS16 RP0,[SP+2] ; blocktris.c:515      LDS16 RP0,[SP+2]
.org 0x138A
    STXI [RP3+4],R0 ; blocktris.c:516      STXI [RP3+4],R0
.org 0x138D
    LDI16 RP0,0xF202 ; blocktris.c:519      LDI16 RP0,0xF202
.org 0x1391
    PUSH16 RP0 ; blocktris.c:520      PUSH16 RP0
.org 0x1393
    LDXI R0,[RP3+0] ; blocktris.c:521      LDXI R0,[RP3+0]
.org 0x1396
    LDI R1,0x00 ; blocktris.c:522      LDI R1,0
.org 0x1399
    LDI R1,0x00 ; blocktris.c:523      LDI R1,0
.org 0x139C
    POP16 RP1 ; blocktris.c:524      POP16 RP1
.org 0x139E
    STX [RP1],R0 ; blocktris.c:525      STX [RP1],R0
.org 0x13A0
    LDI16 RP0,0xF214 ; blocktris.c:526      LDI16 RP0,0xF214
.org 0x13A4
    PUSH16 RP0 ; blocktris.c:527      PUSH16 RP0
.org 0x13A6
    LDI16 RP0,0x0000 ; blocktris.c:528      LDI16 RP0,0x0000
.org 0x13AA
    LDI R1,0x00 ; blocktris.c:529      LDI R1,0
.org 0x13AD
    POP16 RP1 ; blocktris.c:530      POP16 RP1
.org 0x13AF
    STX [RP1],R0 ; blocktris.c:531      STX [RP1],R0
.org 0x13B1
    LDI16 RP0,0xF215 ; blocktris.c:532      LDI16 RP0,0xF215
.org 0x13B5
    PUSH16 RP0 ; blocktris.c:533      PUSH16 RP0
.org 0x13B7
    LDXI R0,[RP3+1] ; blocktris.c:534      LDXI R0,[RP3+1]
.org 0x13BA
    LDI R1,0x00 ; blocktris.c:535      LDI R1,0
.org 0x13BD
    LDI R1,0x00 ; blocktris.c:536      LDI R1,0
.org 0x13C0
    POP16 RP1 ; blocktris.c:537      POP16 RP1
.org 0x13C2
    STX [RP1],R0 ; blocktris.c:538      STX [RP1],R0
.org 0x13C4
    LDI16 RP0,0xF216 ; blocktris.c:539      LDI16 RP0,0xF216
.org 0x13C8
    PUSH16 RP0 ; blocktris.c:540      PUSH16 RP0
.org 0x13CA
    LDXI R0,[RP3+2] ; blocktris.c:541      LDXI R0,[RP3+2]
.org 0x13CD
    LDI R1,0x00 ; blocktris.c:542      LDI R1,0
.org 0x13D0
    LDI R1,0x00 ; blocktris.c:543      LDI R1,0
.org 0x13D3
    POP16 RP1 ; blocktris.c:544      POP16 RP1
.org 0x13D5
    STX [RP1],R0 ; blocktris.c:545      STX [RP1],R0
.org 0x13D7
    LDI16 RP0,0xF217 ; blocktris.c:547      LDI16 RP0,0xF217
.org 0x13DB
    PUSH16 RP0 ; blocktris.c:548      PUSH16 RP0
.org 0x13DD
    LDXI R0,[RP3+3] ; blocktris.c:549      LDXI R0,[RP3+3]
.org 0x13E0
    LDI R1,0x00 ; blocktris.c:550      LDI R1,0
.org 0x13E3
    LDI R1,0x00 ; blocktris.c:551      LDI R1,0
.org 0x13E6
    POP16 RP1 ; blocktris.c:552      POP16 RP1
.org 0x13E8
    STX [RP1],R0 ; blocktris.c:553      STX [RP1],R0
.org 0x13EA
    LDI16 RP0,0xF218 ; blocktris.c:554      LDI16 RP0,0xF218
.org 0x13EE
    PUSH16 RP0 ; blocktris.c:555      PUSH16 RP0
.org 0x13F0
    LDXI R0,[RP3+4] ; blocktris.c:556      LDXI R0,[RP3+4]
.org 0x13F3
    LDI R1,0x00 ; blocktris.c:557      LDI R1,0
.org 0x13F6
    LDI R1,0x00 ; blocktris.c:558      LDI R1,0
.org 0x13F9
    POP16 RP1 ; blocktris.c:559      POP16 RP1
.org 0x13FB
    STX [RP1],R0 ; blocktris.c:560      STX [RP1],R0
.org 0x13FD
    LDI16 RP0,0xF219 ; blocktris.c:561      LDI16 RP0,0xF219
.org 0x1401
    PUSH16 RP0 ; blocktris.c:562      PUSH16 RP0
.org 0x1403
    LDI16 RP0,0x00A0 ; blocktris.c:563      LDI16 RP0,0x00A0
.org 0x1407
    LDI R1,0x00 ; blocktris.c:564      LDI R1,0
.org 0x140A
    POP16 RP1 ; blocktris.c:565      POP16 RP1
.org 0x140C
    STX [RP1],R0 ; blocktris.c:566      STX [RP1],R0
.org 0x140E
    LDI16 RP0,0xF21A ; blocktris.c:568      LDI16 RP0,0xF21A
.org 0x1412
    PUSH16 RP0 ; blocktris.c:569      PUSH16 RP0
.org 0x1414
    LDI16 RP0,0x0000 ; blocktris.c:570      LDI16 RP0,0x0000
.org 0x1418
    LDI R1,0x00 ; blocktris.c:571      LDI R1,0
.org 0x141B
    POP16 RP1 ; blocktris.c:572      POP16 RP1
.org 0x141D
    STX [RP1],R0 ; blocktris.c:573      STX [RP1],R0
.org 0x141F
    LDI16 RP0,0xF21B ; blocktris.c:574      LDI16 RP0,0xF21B
.org 0x1423
    PUSH16 RP0 ; blocktris.c:575      PUSH16 RP0
.org 0x1425
    LDI16 RP0,0x000C ; blocktris.c:576      LDI16 RP0,0x000C
.org 0x1429
    LDI R1,0x00 ; blocktris.c:577      LDI R1,0
.org 0x142C
    POP16 RP1 ; blocktris.c:578      POP16 RP1
.org 0x142E
    STX [RP1],R0 ; blocktris.c:579      STX [RP1],R0
.org 0x1430
    LDI16 RP0,0xF21C ; blocktris.c:580      LDI16 RP0,0xF21C
.org 0x1434
    PUSH16 RP0 ; blocktris.c:581      PUSH16 RP0
.org 0x1436
    LDI16 RP0,0x001E ; blocktris.c:582      LDI16 RP0,0x001E
.org 0x143A
    LDI R1,0x00 ; blocktris.c:583      LDI R1,0
.org 0x143D
    POP16 RP1 ; blocktris.c:584      POP16 RP1
.org 0x143F
    STX [RP1],R0 ; blocktris.c:585      STX [RP1],R0
.org 0x1441
    LDI16 RP0,0xF21D ; blocktris.c:586      LDI16 RP0,0xF21D
.org 0x1445
    PUSH16 RP0 ; blocktris.c:587      PUSH16 RP0
.org 0x1447
    LDI16 RP0,0x0004 ; blocktris.c:588      LDI16 RP0,0x0004
.org 0x144B
    LDI R1,0x00 ; blocktris.c:589      LDI R1,0
.org 0x144E
    POP16 RP1 ; blocktris.c:590      POP16 RP1
.org 0x1450
    STX [RP1],R0 ; blocktris.c:591      STX [RP1],R0
.org 0x1452
    LDI16 RP0,0xF21E ; blocktris.c:593      LDI16 RP0,0xF21E
.org 0x1456
    PUSH16 RP0 ; blocktris.c:594      PUSH16 RP0
.org 0x1458
    LDI16 RP0,0x00FF ; blocktris.c:595      LDI16 RP0,0x00FF
.org 0x145C
    LDI R1,0x00 ; blocktris.c:596      LDI R1,0
.org 0x145F
    POP16 RP1 ; blocktris.c:597      POP16 RP1
.org 0x1461
    STX [RP1],R0 ; blocktris.c:598      STX [RP1],R0
.org 0x1463
    LDI16 RP0,0xF21F ; blocktris.c:599      LDI16 RP0,0xF21F
.org 0x1467
    PUSH16 RP0 ; blocktris.c:600      PUSH16 RP0
.org 0x1469
    LDI16 RP0,0x0001 ; blocktris.c:601      LDI16 RP0,0x0001
.org 0x146D
    LDI R1,0x00 ; blocktris.c:602      LDI R1,0
.org 0x1470
    POP16 RP1 ; blocktris.c:603      POP16 RP1
.org 0x1472
    STX [RP1],R0 ; blocktris.c:604      STX [RP1],R0
.org 0x1474
    LDI16 RP0,0xF220 ; blocktris.c:605      LDI16 RP0,0xF220
.org 0x1478
    PUSH16 RP0 ; blocktris.c:606      PUSH16 RP0
.org 0x147A
    LDI16 RP0,0x0012 ; blocktris.c:607      LDI16 RP0,0x0012
.org 0x147E
    LDI R1,0x00 ; blocktris.c:608      LDI R1,0
.org 0x1481
    POP16 RP1 ; blocktris.c:609      POP16 RP1
.org 0x1483
    STX [RP1],R0 ; blocktris.c:610      STX [RP1],R0
.org 0x1485
    LDI16 RP0,0xF221 ; blocktris.c:611      LDI16 RP0,0xF221
.org 0x1489
    PUSH16 RP0 ; blocktris.c:612      PUSH16 RP0
.org 0x148B
    LDI16 RP0,0x0078 ; blocktris.c:613      LDI16 RP0,0x0078
.org 0x148F
    LDI R1,0x00 ; blocktris.c:614      LDI R1,0
.org 0x1492
    POP16 RP1 ; blocktris.c:615      POP16 RP1
.org 0x1494
    STX [RP1],R0 ; blocktris.c:616      STX [RP1],R0
.org 0x1496
    LDI16 RP0,0xF222 ; blocktris.c:617      LDI16 RP0,0xF222
.org 0x149A
    PUSH16 RP0 ; blocktris.c:618      PUSH16 RP0
.org 0x149C
    LDI16 RP0,0x0005 ; blocktris.c:619      LDI16 RP0,0x0005
.org 0x14A0
    LDI R1,0x00 ; blocktris.c:620      LDI R1,0
.org 0x14A3
    POP16 RP1 ; blocktris.c:621      POP16 RP1
.org 0x14A5
    STX [RP1],R0 ; blocktris.c:622      STX [RP1],R0
.org 0x14A7
    LDI16 RP0,0x0000 ; blocktris.c:624      LDI16 RP0,0
.org 0x14AB
    LDI16 RP1,0x0008 ; blocktris.c:626      LDI16 RP1,8
.org 0x14AF
    ADD16 RP3,RP1 ; blocktris.c:627      ADD16 RP3,RP1
.org 0x14B1
    RET ; blocktris.c:628      RET
.org 0x14B2
    LDI16 RP1,0x0008 ; blocktris.c:632      LDI16 RP1,8
.org 0x14B6
    SUB16 RP3,RP1 ; blocktris.c:633      SUB16 RP3,RP1
.org 0x14B8
    LDI16 RP1,0xA000 ; blocktris.c:634      LDI16 RP1,0xA000
.org 0x14BC
    CMP16 RP3,RP1 ; blocktris.c:635      CMP16 RP3,RP1
.org 0x14BE
    BHS +3 ; blocktris.c:636      BHS +3
.org 0x14C0
    JMP 0x3948 ; blocktris.c:637      JMP __frame_fault
.org 0x14C3
    LDS16 RP0,[SP+2] ; blocktris.c:638      LDS16 RP0,[SP+2]
.org 0x14C6
    STXI [RP3+0],R0 ; blocktris.c:639      STXI [RP3+0],R0
.org 0x14C9
    LDI16 RP0,0xF202 ; blocktris.c:641      LDI16 RP0,0xF202
.org 0x14CD
    PUSH16 RP0 ; blocktris.c:642      PUSH16 RP0
.org 0x14CF
    LDXI R0,[RP3+0] ; blocktris.c:643      LDXI R0,[RP3+0]
.org 0x14D2
    LDI R1,0x00 ; blocktris.c:644      LDI R1,0
.org 0x14D5
    LDI R1,0x00 ; blocktris.c:645      LDI R1,0
.org 0x14D8
    POP16 RP1 ; blocktris.c:646      POP16 RP1
.org 0x14DA
    STX [RP1],R0 ; blocktris.c:647      STX [RP1],R0
.org 0x14DC
    LDI16 RP0,0xF213 ; blocktris.c:648      LDI16 RP0,0xF213
.org 0x14E0
    PUSH16 RP0 ; blocktris.c:649      PUSH16 RP0
.org 0x14E2
    LDI16 RP0,0x0008 ; blocktris.c:650      LDI16 RP0,0x0008
.org 0x14E6
    LDI R1,0x00 ; blocktris.c:651      LDI R1,0
.org 0x14E9
    POP16 RP1 ; blocktris.c:652      POP16 RP1
.org 0x14EB
    STX [RP1],R0 ; blocktris.c:653      STX [RP1],R0
.org 0x14ED
    LDI16 RP0,0x0000 ; blocktris.c:655      LDI16 RP0,0
.org 0x14F1
    LDI16 RP1,0x0008 ; blocktris.c:657      LDI16 RP1,8
.org 0x14F5
    ADD16 RP3,RP1 ; blocktris.c:658      ADD16 RP3,RP1
.org 0x14F7
    RET ; blocktris.c:659      RET
.org 0x14F8
    LDI16 RP1,0x000A ; blocktris.c:663      LDI16 RP1,10
.org 0x14FC
    SUB16 RP3,RP1 ; blocktris.c:664      SUB16 RP3,RP1
.org 0x14FE
    LDI16 RP1,0xA000 ; blocktris.c:665      LDI16 RP1,0xA000
.org 0x1502
    CMP16 RP3,RP1 ; blocktris.c:666      CMP16 RP3,RP1
.org 0x1504
    BHS +3 ; blocktris.c:667      BHS +3
.org 0x1506
    JMP 0x3948 ; blocktris.c:668      JMP __frame_fault
.org 0x1509
    LDS16 RP0,[SP+4] ; blocktris.c:669      LDS16 RP0,[SP+4]
.org 0x150C
    STXI [RP3+0],R0 ; blocktris.c:670      STXI [RP3+0],R0
.org 0x150F
    LDS16 RP0,[SP+2] ; blocktris.c:671      LDS16 RP0,[SP+2]
.org 0x1512
    STXI [RP3+1],R0 ; blocktris.c:672      STXI [RP3+1],R0
.org 0x1515
    LDXI R0,[RP3+1] ; blocktris.c:675      LDXI R0,[RP3+1]
.org 0x1518
    LDI R1,0x00 ; blocktris.c:676      LDI R1,0
.org 0x151B
    OR R0,R1 ; blocktris.c:677      OR R0,R1
.org 0x151D
    LDI16 RP0,0x0000 ; blocktris.c:678      LDI16 RP0,0
.org 0x1521
    BNE +2 ; blocktris.c:679      BNE +2
.org 0x1523
    INC16 RP0 ; blocktris.c:680      INC16 RP0
.org 0x1525
    OR R0,R1 ; blocktris.c:681      OR R0,R1
.org 0x1527
    BEQ +23 ; blocktris.c:682      BEQ L_45
.org 0x1529
    LDXI R0,[RP3+0] ; blocktris.c:684      LDXI R0,[RP3+0]
.org 0x152C
    LDI R1,0x00 ; blocktris.c:685      LDI R1,0
.org 0x152F
    LDI R1,0x00 ; blocktris.c:686      LDI R1,0
.org 0x1532
    PUSH16 RP0 ; blocktris.c:687      PUSH16 RP0
.org 0x1534
    CALL 0x14B2 ; blocktris.c:688      CALL c_6B696C6C5F766F696365
.org 0x1537
    ADJSP +2 ; blocktris.c:689      ADJSP +2
.org 0x1539
    LDI16 RP0,0x0000 ; blocktris.c:690      LDI16 RP0,0
.org 0x153D
    JMP 0x15DA ; blocktris.c:691      JMP L_41
.org 0x1540
    LDXI R0,[RP3+1] ; blocktris.c:694      LDXI R0,[RP3+1]
.org 0x1543
    LDI R1,0x00 ; blocktris.c:695      LDI R1,0
.org 0x1546
    MOV16 RP1,RP0 ; blocktris.c:696      MOV16 RP1,RP0
.org 0x1548
    ADD16 RP0,RP0 ; blocktris.c:697      ADD16 RP0,RP0
.org 0x154A
    ADD16 RP0,RP1 ; blocktris.c:698      ADD16 RP0,RP1
.org 0x154C
    STXI16 [RP3+2],RP0 ; blocktris.c:699      STXI16 [RP3+2],RP0
.org 0x154F
    LDI16 RP0,0xF202 ; blocktris.c:700      LDI16 RP0,0xF202
.org 0x1553
    PUSH16 RP0 ; blocktris.c:701      PUSH16 RP0
.org 0x1555
    LDXI R0,[RP3+0] ; blocktris.c:702      LDXI R0,[RP3+0]
.org 0x1558
    LDI R1,0x00 ; blocktris.c:703      LDI R1,0
.org 0x155B
    LDI R1,0x00 ; blocktris.c:704      LDI R1,0
.org 0x155E
    POP16 RP1 ; blocktris.c:705      POP16 RP1
.org 0x1560
    STX [RP1],R0 ; blocktris.c:706      STX [RP1],R0
.org 0x1562
    LDI16 RP0,0xF210 ; blocktris.c:707      LDI16 RP0,0xF210
.org 0x1566
    PUSH16 RP0 ; blocktris.c:708      PUSH16 RP0
.org 0x1568
    LDI16 RP0,0x81EC ; blocktris.c:709      LDI16 RP0,c_7468656D655F7069746368
.org 0x156C
    LDXI16 RP1,[RP3+2] ; blocktris.c:710      LDXI16 RP1,[RP3+2]
.org 0x156F
    ADD16 RP0,RP1 ; blocktris.c:711      ADD16 RP0,RP1
.org 0x1571
    LDX R0,[RP0] ; blocktris.c:712      LDX R0,[RP0]
.org 0x1573
    LDI R1,0x00 ; blocktris.c:713      LDI R1,0
.org 0x1576
    LDI R1,0x00 ; blocktris.c:714      LDI R1,0
.org 0x1579
    POP16 RP1 ; blocktris.c:715      POP16 RP1
.org 0x157B
    STX [RP1],R0 ; blocktris.c:716      STX [RP1],R0
.org 0x157D
    LDI16 RP0,0xF211 ; blocktris.c:717      LDI16 RP0,0xF211
.org 0x1581
    PUSH16 RP0 ; blocktris.c:718      PUSH16 RP0
.org 0x1583
    LDI16 RP0,0x81EC ; blocktris.c:719      LDI16 RP0,c_7468656D655F7069746368
.org 0x1587
    PUSH16 RP0 ; blocktris.c:720      PUSH16 RP0
.org 0x1589
    LDXI16 RP0,[RP3+2] ; blocktris.c:721      LDXI16 RP0,[RP3+2]
.org 0x158C
    INC16 RP0 ; blocktris.c:722      INC16 RP0
.org 0x158E
    MOV16 RP1,RP0 ; blocktris.c:723      MOV16 RP1,RP0
.org 0x1590
    POP16 RP0 ; blocktris.c:724      POP16 RP0
.org 0x1592
    ADD16 RP0,RP1 ; blocktris.c:725      ADD16 RP0,RP1
.org 0x1594
    LDX R0,[RP0] ; blocktris.c:726      LDX R0,[RP0]
.org 0x1596
    LDI R1,0x00 ; blocktris.c:727      LDI R1,0
.org 0x1599
    LDI R1,0x00 ; blocktris.c:728      LDI R1,0
.org 0x159C
    POP16 RP1 ; blocktris.c:729      POP16 RP1
.org 0x159E
    STX [RP1],R0 ; blocktris.c:730      STX [RP1],R0
.org 0x15A0
    LDI16 RP0,0xF212 ; blocktris.c:731      LDI16 RP0,0xF212
.org 0x15A4
    PUSH16 RP0 ; blocktris.c:732      PUSH16 RP0
.org 0x15A6
    LDI16 RP0,0x81EC ; blocktris.c:733      LDI16 RP0,c_7468656D655F7069746368
.org 0x15AA
    PUSH16 RP0 ; blocktris.c:734      PUSH16 RP0
.org 0x15AC
    LDXI16 RP0,[RP3+2] ; blocktris.c:735      LDXI16 RP0,[RP3+2]
.org 0x15AF
    INC16 RP0 ; blocktris.c:736      INC16 RP0
.org 0x15B1
    INC16 RP0 ; blocktris.c:737      INC16 RP0
.org 0x15B3
    MOV16 RP1,RP0 ; blocktris.c:738      MOV16 RP1,RP0
.org 0x15B5
    POP16 RP0 ; blocktris.c:739      POP16 RP0
.org 0x15B7
    ADD16 RP0,RP1 ; blocktris.c:740      ADD16 RP0,RP1
.org 0x15B9
    LDX R0,[RP0] ; blocktris.c:741      LDX R0,[RP0]
.org 0x15BB
    LDI R1,0x00 ; blocktris.c:742      LDI R1,0
.org 0x15BE
    LDI R1,0x00 ; blocktris.c:743      LDI R1,0
.org 0x15C1
    POP16 RP1 ; blocktris.c:744      POP16 RP1
.org 0x15C3
    STX [RP1],R0 ; blocktris.c:745      STX [RP1],R0
.org 0x15C5
    LDI16 RP0,0xF213 ; blocktris.c:746      LDI16 RP0,0xF213
.org 0x15C9
    PUSH16 RP0 ; blocktris.c:747      PUSH16 RP0
.org 0x15CB
    LDI16 RP0,0x0003 ; blocktris.c:748      LDI16 RP0,0x0003
.org 0x15CF
    LDI R1,0x00 ; blocktris.c:749      LDI R1,0
.org 0x15D2
    POP16 RP1 ; blocktris.c:750      POP16 RP1
.org 0x15D4
    STX [RP1],R0 ; blocktris.c:751      STX [RP1],R0
.org 0x15D6
    LDI16 RP0,0x0000 ; blocktris.c:753      LDI16 RP0,0
.org 0x15DA
    LDI16 RP1,0x000A ; blocktris.c:755      LDI16 RP1,10
.org 0x15DE
    ADD16 RP3,RP1 ; blocktris.c:756      ADD16 RP3,RP1
.org 0x15E0
    RET ; blocktris.c:757      RET
.org 0x15E1
    LDI16 RP1,0x0008 ; blocktris.c:761      LDI16 RP1,8
.org 0x15E5
    SUB16 RP3,RP1 ; blocktris.c:762      SUB16 RP3,RP1
.org 0x15E7
    LDI16 RP1,0xA000 ; blocktris.c:763      LDI16 RP1,0xA000
.org 0x15EB
    CMP16 RP3,RP1 ; blocktris.c:764      CMP16 RP3,RP1
.org 0x15ED
    BHS +3 ; blocktris.c:765      BHS +3
.org 0x15EF
    JMP 0x3948 ; blocktris.c:766      JMP __frame_fault
.org 0x15F2
    LDS16 RP0,[SP+6] ; blocktris.c:767      LDS16 RP0,[SP+6]
.org 0x15F5
    STXI [RP3+0],R0 ; blocktris.c:768      STXI [RP3+0],R0
.org 0x15F8
    LDS16 RP0,[SP+4] ; blocktris.c:769      LDS16 RP0,[SP+4]
.org 0x15FB
    STXI [RP3+1],R0 ; blocktris.c:770      STXI [RP3+1],R0
.org 0x15FE
    LDS16 RP0,[SP+2] ; blocktris.c:771      LDS16 RP0,[SP+2]
.org 0x1601
    STXI [RP3+2],R0 ; blocktris.c:772      STXI [RP3+2],R0
.org 0x1604
    LDI16 RP0,0xD600 ; blocktris.c:774      LDI16 RP0,0xD600
.org 0x1608
    PUSH16 RP0 ; blocktris.c:775      PUSH16 RP0
.org 0x160A
    LDXI R0,[RP3+1] ; blocktris.c:776      LDXI R0,[RP3+1]
.org 0x160D
    LDI R1,0x00 ; blocktris.c:777      LDI R1,0
.org 0x1610
    SHL R0 ; blocktris.c:778      SHL R0
.org 0x1612
    RCL R1 ; blocktris.c:779      RCL R1
.org 0x1614
    SHL R0 ; blocktris.c:780      SHL R0
.org 0x1616
    RCL R1 ; blocktris.c:781      RCL R1
.org 0x1618
    SHL R0 ; blocktris.c:782      SHL R0
.org 0x161A
    RCL R1 ; blocktris.c:783      RCL R1
.org 0x161C
    SHL R0 ; blocktris.c:784      SHL R0
.org 0x161E
    RCL R1 ; blocktris.c:785      RCL R1
.org 0x1620
    SHL R0 ; blocktris.c:786      SHL R0
.org 0x1622
    RCL R1 ; blocktris.c:787      RCL R1
.org 0x1624
    SHL R0 ; blocktris.c:788      SHL R0
.org 0x1626
    RCL R1 ; blocktris.c:789      RCL R1
.org 0x1628
    SHL R0 ; blocktris.c:790      SHL R0
.org 0x162A
    RCL R1 ; blocktris.c:791      RCL R1
.org 0x162C
    MOV16 RP1,RP0 ; blocktris.c:792      MOV16 RP1,RP0
.org 0x162E
    POP16 RP0 ; blocktris.c:793      POP16 RP0
.org 0x1630
    ADD16 RP0,RP1 ; blocktris.c:794      ADD16 RP0,RP1
.org 0x1632
    PUSH16 RP0 ; blocktris.c:795      PUSH16 RP0
.org 0x1634
    LDXI R0,[RP3+0] ; blocktris.c:796      LDXI R0,[RP3+0]
.org 0x1637
    LDI R1,0x00 ; blocktris.c:797      LDI R1,0
.org 0x163A
    SHL R0 ; blocktris.c:798      SHL R0
.org 0x163C
    RCL R1 ; blocktris.c:799      RCL R1
.org 0x163E
    MOV16 RP1,RP0 ; blocktris.c:800      MOV16 RP1,RP0
.org 0x1640
    POP16 RP0 ; blocktris.c:801      POP16 RP0
.org 0x1642
    ADD16 RP0,RP1 ; blocktris.c:802      ADD16 RP0,RP1
.org 0x1644
    PUSH16 RP0 ; blocktris.c:803      PUSH16 RP0
.org 0x1646
    CALL 0x1152 ; blocktris.c:804      CALL c_61646472657373
.org 0x1649
    ADJSP +2 ; blocktris.c:805      ADJSP +2
.org 0x164B
    LDXI R0,[RP3+2] ; blocktris.c:806      LDXI R0,[RP3+2]
.org 0x164E
    LDI R1,0x00 ; blocktris.c:807      LDI R1,0
.org 0x1651
    LDI R1,0x00 ; blocktris.c:808      LDI R1,0
.org 0x1654
    PUSH16 RP0 ; blocktris.c:809      PUSH16 RP0
.org 0x1656
    CALL 0x119F ; blocktris.c:810      CALL c_74696C65
.org 0x1659
    ADJSP +2 ; blocktris.c:811      ADJSP +2
.org 0x165B
    LDI16 RP0,0x0000 ; blocktris.c:813      LDI16 RP0,0
.org 0x165F
    LDI16 RP1,0x0008 ; blocktris.c:815      LDI16 RP1,8
.org 0x1663
    ADD16 RP3,RP1 ; blocktris.c:816      ADD16 RP3,RP1
.org 0x1665
    RET ; blocktris.c:817      RET
.org 0x1666
    LDI16 RP1,0x0008 ; blocktris.c:821      LDI16 RP1,8
.org 0x166A
    SUB16 RP3,RP1 ; blocktris.c:822      SUB16 RP3,RP1
.org 0x166C
    LDI16 RP1,0xA000 ; blocktris.c:823      LDI16 RP1,0xA000
.org 0x1670
    CMP16 RP3,RP1 ; blocktris.c:824      CMP16 RP3,RP1
.org 0x1672
    BHS +3 ; blocktris.c:825      BHS +3
.org 0x1674
    JMP 0x3948 ; blocktris.c:826      JMP __frame_fault
.org 0x1677
    LDI16 RP0,0xF100 ; blocktris.c:829      LDI16 RP0,0xF100
.org 0x167B
    PUSH16 RP0 ; blocktris.c:830      PUSH16 RP0
.org 0x167D
    LDI16 RP0,0x0000 ; blocktris.c:831      LDI16 RP0,0x0000
.org 0x1681
    LDI R1,0x00 ; blocktris.c:832      LDI R1,0
.org 0x1684
    POP16 RP1 ; blocktris.c:833      POP16 RP1
.org 0x1686
    STX [RP1],R0 ; blocktris.c:834      STX [RP1],R0
.org 0x1688
    LDI16 RP0,0xD600 ; blocktris.c:835      LDI16 RP0,0xD600
.org 0x168C
    PUSH16 RP0 ; blocktris.c:836      PUSH16 RP0
.org 0x168E
    CALL 0x1152 ; blocktris.c:837      CALL c_61646472657373
.org 0x1691
    ADJSP +2 ; blocktris.c:838      ADJSP +2
.org 0x1693
    LDI16 RP0,0x0000 ; blocktris.c:839      LDI16 RP0,0x0000
.org 0x1697
    STXI16 [RP3+0],RP0 ; blocktris.c:840      STXI16 [RP3+0],RP0
.org 0x169A
    JR +22 ; blocktris.c:841      JR L_59
.org 0x169C
    LDI16 RP0,0x0000 ; blocktris.c:843      LDI16 RP0,0x0000
.org 0x16A0
    LDI R1,0x00 ; blocktris.c:844      LDI R1,0
.org 0x16A3
    PUSH16 RP0 ; blocktris.c:845      PUSH16 RP0
.org 0x16A5
    CALL 0x119F ; blocktris.c:846      CALL c_74696C65
.org 0x16A8
    ADJSP +2 ; blocktris.c:847      ADJSP +2
.org 0x16AA
    LDXI16 RP0,[RP3+0] ; blocktris.c:849      LDXI16 RP0,[RP3+0]
.org 0x16AD
    INC16 RP0 ; blocktris.c:850      INC16 RP0
.org 0x16AF
    STXI16 [RP3+0],RP0 ; blocktris.c:851      STXI16 [RP3+0],RP0
.org 0x16B2
    LDXI16 RP0,[RP3+0] ; blocktris.c:853      LDXI16 RP0,[RP3+0]
.org 0x16B5
    LDI16 RP1,0x0780 ; blocktris.c:854      LDI16 RP1,0x0780
.org 0x16B9
    CMP16 RP0,RP1 ; blocktris.c:855      CMP16 RP0,RP1
.org 0x16BB
    BLO -33 ; blocktris.c:856      BLO L_56
.org 0x16BD
    LDI16 RP0,0x0000 ; blocktris.c:861      LDI16 RP0,0
.org 0x16C1
    LDI16 RP1,0x0008 ; blocktris.c:863      LDI16 RP1,8
.org 0x16C5
    ADD16 RP3,RP1 ; blocktris.c:864      ADD16 RP3,RP1
.org 0x16C7
    RET ; blocktris.c:865      RET
.org 0x16C8
    LDI16 RP1,0x0009 ; blocktris.c:869      LDI16 RP1,9
.org 0x16CC
    SUB16 RP3,RP1 ; blocktris.c:870      SUB16 RP3,RP1
.org 0x16CE
    LDI16 RP1,0xA000 ; blocktris.c:871      LDI16 RP1,0xA000
.org 0x16D2
    CMP16 RP3,RP1 ; blocktris.c:872      CMP16 RP3,RP1
.org 0x16D4
    BHS +3 ; blocktris.c:873      BHS +3
.org 0x16D6
    JMP 0x3948 ; blocktris.c:874      JMP __frame_fault
.org 0x16D9
    LDI16 RP0,0x9600 ; blocktris.c:884      LDI16 RP0,0x9600
.org 0x16DD
    PUSH16 RP0 ; blocktris.c:885      PUSH16 RP0
.org 0x16DF
    CALL 0x1152 ; blocktris.c:886      CALL c_61646472657373
.org 0x16E2
    ADJSP +2 ; blocktris.c:887      ADJSP +2
.org 0x16E4
    LDI16 RP0,0x0000 ; blocktris.c:888      LDI16 RP0,0x0000
.org 0x16E8
    LDI R1,0x00 ; blocktris.c:889      LDI R1,0
.org 0x16EB
    STXI [RP3+0],R0 ; blocktris.c:890      STXI [RP3+0],R0
.org 0x16EE
    JMP 0x1830 ; blocktris.c:891      JMP L_75
.org 0x16F1
    LDI16 RP0,0x0000 ; blocktris.c:893      LDI16 RP0,0x0000
.org 0x16F5
    LDI R1,0x00 ; blocktris.c:894      LDI R1,0
.org 0x16F8
    STXI [RP3+2],R0 ; blocktris.c:895      STXI [RP3+2],R0
.org 0x16FB
    JMP 0x1811 ; blocktris.c:896      JMP L_80
.org 0x16FE
    LDI16 RP0,0x0000 ; blocktris.c:898      LDI16 RP0,0x0000
.org 0x1702
    LDI R1,0x00 ; blocktris.c:899      LDI R1,0
.org 0x1705
    STXI [RP3+1],R0 ; blocktris.c:900      STXI [RP3+1],R0
.org 0x1708
    JMP 0x17F2 ; blocktris.c:901      JMP L_85
.org 0x170B
    LDI16 RP0,0x0000 ; blocktris.c:903      LDI16 RP0,0x0000
.org 0x170F
    LDI R1,0x00 ; blocktris.c:904      LDI R1,0
.org 0x1712
    STXI [RP3+5],R0 ; blocktris.c:905      STXI [RP3+5],R0
.org 0x1715
    LDI16 RP0,0x0000 ; blocktris.c:906      LDI16 RP0,0x0000
.org 0x1719
    LDI R1,0x00 ; blocktris.c:907      LDI R1,0
.org 0x171C
    STXI [RP3+6],R0 ; blocktris.c:908      STXI [RP3+6],R0
.org 0x171F
    LDXI R0,[RP3+0] ; blocktris.c:909      LDXI R0,[RP3+0]
.org 0x1722
    LDI R1,0x00 ; blocktris.c:910      LDI R1,0
.org 0x1725
    OR R0,R1 ; blocktris.c:911      OR R0,R1
.org 0x1727
    BNE +3 ; blocktris.c:912      BNE +3
.org 0x1729
    JMP 0x17B4 ; blocktris.c:913      JMP L_87
.org 0x172C
    LDXI R0,[RP3+0] ; blocktris.c:914      LDXI R0,[RP3+0]
.org 0x172F
    LDI R1,0x00 ; blocktris.c:915      LDI R1,0
.org 0x1732
    LDI R1,0x00 ; blocktris.c:916      LDI R1,0
.org 0x1735
    STXI [RP3+5],R0 ; blocktris.c:917      STXI [RP3+5],R0
.org 0x1738
    LDXI R0,[RP3+0] ; blocktris.c:918      LDXI R0,[RP3+0]
.org 0x173B
    LDI R1,0x00 ; blocktris.c:919      LDI R1,0
.org 0x173E
    LDI R1,0x00 ; blocktris.c:920      LDI R1,0
.org 0x1741
    STXI [RP3+6],R0 ; blocktris.c:921      STXI [RP3+6],R0
.org 0x1744
    LDXI R0,[RP3+2] ; blocktris.c:922      LDXI R0,[RP3+2]
.org 0x1747
    LDI R1,0x00 ; blocktris.c:923      LDI R1,0
.org 0x174A
    OR R0,R1 ; blocktris.c:924      OR R0,R1
.org 0x174C
    BNE +22 ; blocktris.c:925      BNE L_90
.org 0x174E
    LDI16 RP0,0x000F ; blocktris.c:927      LDI16 RP0,0x000F
.org 0x1752
    LDI R1,0x00 ; blocktris.c:928      LDI R1,0
.org 0x1755
    STXI [RP3+5],R0 ; blocktris.c:929      STXI [RP3+5],R0
.org 0x1758
    LDI16 RP0,0x000F ; blocktris.c:930      LDI16 RP0,0x000F
.org 0x175C
    LDI R1,0x00 ; blocktris.c:931      LDI R1,0
.org 0x175F
    STXI [RP3+6],R0 ; blocktris.c:932      STXI [RP3+6],R0
.org 0x1762
    JR +80 ; blocktris.c:934      JR L_91
.org 0x1764
    LDXI R0,[RP3+2] ; blocktris.c:936      LDXI R0,[RP3+2]
.org 0x1767
    LDI R1,0x00 ; blocktris.c:937      LDI R1,0
.org 0x176A
    LDI16 RP1,0x0007 ; blocktris.c:938      LDI16 RP1,0x0007
.org 0x176E
    CMP16 RP0,RP1 ; blocktris.c:939      CMP16 RP0,RP1
.org 0x1770
    BNE +22 ; blocktris.c:940      BNE L_93
.org 0x1772
    LDI16 RP0,0x0001 ; blocktris.c:942      LDI16 RP0,0x0001
.org 0x1776
    LDI R1,0x00 ; blocktris.c:943      LDI R1,0
.org 0x1779
    STXI [RP3+5],R0 ; blocktris.c:944      STXI [RP3+5],R0
.org 0x177C
    LDI16 RP0,0x0001 ; blocktris.c:945      LDI16 RP0,0x0001
.org 0x1780
    LDI R1,0x00 ; blocktris.c:946      LDI R1,0
.org 0x1783
    STXI [RP3+6],R0 ; blocktris.c:947      STXI [RP3+6],R0
.org 0x1786
    JR +44 ; blocktris.c:949      JR L_94
.org 0x1788
    LDXI R0,[RP3+1] ; blocktris.c:951      LDXI R0,[RP3+1]
.org 0x178B
    LDI R1,0x00 ; blocktris.c:952      LDI R1,0
.org 0x178E
    OR R0,R1 ; blocktris.c:953      OR R0,R1
.org 0x1790
    BNE +10 ; blocktris.c:954      BNE L_97
.org 0x1792
    LDI16 RP0,0x000F ; blocktris.c:956      LDI16 RP0,0x000F
.org 0x1796
    LDI R1,0x00 ; blocktris.c:957      LDI R1,0
.org 0x1799
    STXI [RP3+5],R0 ; blocktris.c:958      STXI [RP3+5],R0
.org 0x179C
    LDXI R0,[RP3+1] ; blocktris.c:960      LDXI R0,[RP3+1]
.org 0x179F
    LDI R1,0x00 ; blocktris.c:961      LDI R1,0
.org 0x17A2
    LDI16 RP1,0x0003 ; blocktris.c:962      LDI16 RP1,0x0003
.org 0x17A6
    CMP16 RP0,RP1 ; blocktris.c:963      CMP16 RP0,RP1
.org 0x17A8
    BNE +10 ; blocktris.c:964      BNE L_99
.org 0x17AA
    LDI16 RP0,0x0001 ; blocktris.c:966      LDI16 RP0,0x0001
.org 0x17AE
    LDI R1,0x00 ; blocktris.c:967      LDI R1,0
.org 0x17B1
    STXI [RP3+6],R0 ; blocktris.c:968      STXI [RP3+6],R0
.org 0x17B4
    LDI16 RP0,0xF106 ; blocktris.c:975      LDI16 RP0,0xF106
.org 0x17B8
    PUSH16 RP0 ; blocktris.c:976      PUSH16 RP0
.org 0x17BA
    LDXI R0,[RP3+5] ; blocktris.c:977      LDXI R0,[RP3+5]
.org 0x17BD
    LDI R1,0x00 ; blocktris.c:978      LDI R1,0
.org 0x17C0
    SHL R0 ; blocktris.c:979      SHL R0
.org 0x17C2
    RCL R1 ; blocktris.c:980      RCL R1
.org 0x17C4
    SHL R0 ; blocktris.c:981      SHL R0
.org 0x17C6
    RCL R1 ; blocktris.c:982      RCL R1
.org 0x17C8
    SHL R0 ; blocktris.c:983      SHL R0
.org 0x17CA
    RCL R1 ; blocktris.c:984      RCL R1
.org 0x17CC
    SHL R0 ; blocktris.c:985      SHL R0
.org 0x17CE
    RCL R1 ; blocktris.c:986      RCL R1
.org 0x17D0
    LDXI R2,[RP3+6] ; blocktris.c:987      LDXI R2,[RP3+6]
.org 0x17D3
    LDI R3,0x00 ; blocktris.c:988      LDI R3,0
.org 0x17D6
    OR R0,R2 ; blocktris.c:989      OR R0,R2
.org 0x17D8
    OR R1,R3 ; blocktris.c:990      OR R1,R3
.org 0x17DA
    LDI R1,0x00 ; blocktris.c:991      LDI R1,0
.org 0x17DD
    LDI R1,0x00 ; blocktris.c:992      LDI R1,0
.org 0x17E0
    POP16 RP1 ; blocktris.c:993      POP16 RP1
.org 0x17E2
    STX [RP1],R0 ; blocktris.c:994      STX [RP1],R0
.org 0x17E4
    LDXI R0,[RP3+1] ; blocktris.c:997      LDXI R0,[RP3+1]
.org 0x17E7
    LDI R1,0x00 ; blocktris.c:998      LDI R1,0
.org 0x17EA
    INC16 RP0 ; blocktris.c:999      INC16 RP0
.org 0x17EC
    LDI R1,0x00 ; blocktris.c:1000      LDI R1,0
.org 0x17EF
    STXI [RP3+1],R0 ; blocktris.c:1001      STXI [RP3+1],R0
.org 0x17F2
    LDXI R0,[RP3+1] ; blocktris.c:1003      LDXI R0,[RP3+1]
.org 0x17F5
    LDI R1,0x00 ; blocktris.c:1004      LDI R1,0
.org 0x17F8
    LDI16 RP1,0x0004 ; blocktris.c:1005      LDI16 RP1,0x0004
.org 0x17FC
    CMP16 RP0,RP1 ; blocktris.c:1006      CMP16 RP0,RP1
.org 0x17FE
    BGE +3 ; blocktris.c:1007      BGE +3
.org 0x1800
    JMP 0x170B ; blocktris.c:1008      JMP L_82
.org 0x1803
    LDXI R0,[RP3+2] ; blocktris.c:1012      LDXI R0,[RP3+2]
.org 0x1806
    LDI R1,0x00 ; blocktris.c:1013      LDI R1,0
.org 0x1809
    INC16 RP0 ; blocktris.c:1014      INC16 RP0
.org 0x180B
    LDI R1,0x00 ; blocktris.c:1015      LDI R1,0
.org 0x180E
    STXI [RP3+2],R0 ; blocktris.c:1016      STXI [RP3+2],R0
.org 0x1811
    LDXI R0,[RP3+2] ; blocktris.c:1018      LDXI R0,[RP3+2]
.org 0x1814
    LDI R1,0x00 ; blocktris.c:1019      LDI R1,0
.org 0x1817
    LDI16 RP1,0x0008 ; blocktris.c:1020      LDI16 RP1,0x0008
.org 0x181B
    CMP16 RP0,RP1 ; blocktris.c:1021      CMP16 RP0,RP1
.org 0x181D
    BGE +3 ; blocktris.c:1022      BGE +3
.org 0x181F
    JMP 0x16FE ; blocktris.c:1023      JMP L_77
.org 0x1822
    LDXI R0,[RP3+0] ; blocktris.c:1027      LDXI R0,[RP3+0]
.org 0x1825
    LDI R1,0x00 ; blocktris.c:1028      LDI R1,0
.org 0x1828
    INC16 RP0 ; blocktris.c:1029      INC16 RP0
.org 0x182A
    LDI R1,0x00 ; blocktris.c:1030      LDI R1,0
.org 0x182D
    STXI [RP3+0],R0 ; blocktris.c:1031      STXI [RP3+0],R0
.org 0x1830
    LDXI R0,[RP3+0] ; blocktris.c:1033      LDXI R0,[RP3+0]
.org 0x1833
    LDI R1,0x00 ; blocktris.c:1034      LDI R1,0
.org 0x1836
    LDI16 RP1,0x000A ; blocktris.c:1035      LDI16 RP1,0x000A
.org 0x183A
    CMP16 RP0,RP1 ; blocktris.c:1036      CMP16 RP0,RP1
.org 0x183C
    BGE +3 ; blocktris.c:1037      BGE +3
.org 0x183E
    JMP 0x16F1 ; blocktris.c:1038      JMP L_72
.org 0x1841
    LDI16 RP0,0x9A00 ; blocktris.c:1041      LDI16 RP0,0x9A00
.org 0x1845
    PUSH16 RP0 ; blocktris.c:1042      PUSH16 RP0
.org 0x1847
    CALL 0x1152 ; blocktris.c:1043      CALL c_61646472657373
.org 0x184A
    ADJSP +2 ; blocktris.c:1044      ADJSP +2
.org 0x184C
    LDI16 RP0,0x0000 ; blocktris.c:1045      LDI16 RP0,0x0000
.org 0x1850
    STXI16 [RP3+7],RP0 ; blocktris.c:1046      STXI16 [RP3+7],RP0
.org 0x1853
    LDI16 RP0,0x0000 ; blocktris.c:1047      LDI16 RP0,0x0000
.org 0x1857
    LDI R1,0x00 ; blocktris.c:1048      LDI R1,0
.org 0x185A
    STXI [RP3+0],R0 ; blocktris.c:1049      STXI [RP3+0],R0
.org 0x185D
    JMP 0x1985 ; blocktris.c:1050      JMP L_105
.org 0x1860
    LDI16 RP0,0x0000 ; blocktris.c:1052      LDI16 RP0,0x0000
.org 0x1864
    LDI R1,0x00 ; blocktris.c:1053      LDI R1,0
.org 0x1867
    STXI [RP3+2],R0 ; blocktris.c:1054      STXI [RP3+2],R0
.org 0x186A
    JMP 0x1966 ; blocktris.c:1055      JMP L_110
.org 0x186D
    LDI16 RP0,0x0000 ; blocktris.c:1057      LDI16 RP0,0x0000
.org 0x1871
    LDI R1,0x00 ; blocktris.c:1058      LDI R1,0
.org 0x1874
    STXI [RP3+4],R0 ; blocktris.c:1059      STXI [RP3+4],R0
.org 0x1877
    LDXI R0,[RP3+2] ; blocktris.c:1060      LDXI R0,[RP3+2]
.org 0x187A
    LDI R1,0x00 ; blocktris.c:1061      LDI R1,0
.org 0x187D
    LDI16 RP1,0x0007 ; blocktris.c:1062      LDI16 RP1,0x0007
.org 0x1881
    CMP16 RP0,RP1 ; blocktris.c:1063      CMP16 RP0,RP1
.org 0x1883
    BGE +35 ; blocktris.c:1064      BGE L_112
.org 0x1885
    LDI16 RP0,0x80F0 ; blocktris.c:1066      LDI16 RP0,c_666F6E745F726F7773
.org 0x1889
    PUSH16 RP0 ; blocktris.c:1067      PUSH16 RP0
.org 0x188B
    LDXI16 RP0,[RP3+7] ; blocktris.c:1068      LDXI16 RP0,[RP3+7]
.org 0x188E
    MOV16 RP2,RP0 ; blocktris.c:1069      MOV16 RP2,RP0
.org 0x1890
    INC16 RP0 ; blocktris.c:1070      INC16 RP0
.org 0x1892
    STXI16 [RP3+7],RP0 ; blocktris.c:1071      STXI16 [RP3+7],RP0
.org 0x1895
    MOV16 RP0,RP2 ; blocktris.c:1072      MOV16 RP0,RP2
.org 0x1897
    MOV16 RP1,RP0 ; blocktris.c:1073      MOV16 RP1,RP0
.org 0x1899
    POP16 RP0 ; blocktris.c:1074      POP16 RP0
.org 0x189B
    ADD16 RP0,RP1 ; blocktris.c:1075      ADD16 RP0,RP1
.org 0x189D
    LDX R0,[RP0] ; blocktris.c:1076      LDX R0,[RP0]
.org 0x189F
    LDI R1,0x00 ; blocktris.c:1077      LDI R1,0
.org 0x18A2
    LDI R1,0x00 ; blocktris.c:1078      LDI R1,0
.org 0x18A5
    STXI [RP3+4],R0 ; blocktris.c:1079      STXI [RP3+4],R0
.org 0x18A8
    LDXI R0,[RP3+4] ; blocktris.c:1081      LDXI R0,[RP3+4]
.org 0x18AB
    LDI R1,0x00 ; blocktris.c:1082      LDI R1,0
.org 0x18AE
    SHL R0 ; blocktris.c:1083      SHL R0
.org 0x18B0
    RCL R1 ; blocktris.c:1084      RCL R1
.org 0x18B2
    SHL R0 ; blocktris.c:1085      SHL R0
.org 0x18B4
    RCL R1 ; blocktris.c:1086      RCL R1
.org 0x18B6
    LDI R1,0x00 ; blocktris.c:1087      LDI R1,0
.org 0x18B9
    LDI R1,0x00 ; blocktris.c:1088      LDI R1,0
.org 0x18BC
    STXI [RP3+4],R0 ; blocktris.c:1089      STXI [RP3+4],R0
.org 0x18BF
    LDI16 RP0,0x0000 ; blocktris.c:1090      LDI16 RP0,0x0000
.org 0x18C3
    LDI R1,0x00 ; blocktris.c:1091      LDI R1,0
.org 0x18C6
    STXI [RP3+3],R0 ; blocktris.c:1092      STXI [RP3+3],R0
.org 0x18C9
    JMP 0x1947 ; blocktris.c:1093      JMP L_118
.org 0x18CC
    LDI16 RP0,0x0000 ; blocktris.c:1095      LDI16 RP0,0x0000
.org 0x18D0
    LDI R1,0x00 ; blocktris.c:1096      LDI R1,0
.org 0x18D3
    STXI [RP3+5],R0 ; blocktris.c:1097      STXI [RP3+5],R0
.org 0x18D6
    LDXI R0,[RP3+4] ; blocktris.c:1098      LDXI R0,[RP3+4]
.org 0x18D9
    LDI R1,0x00 ; blocktris.c:1099      LDI R1,0
.org 0x18DC
    ANDI R0,0x80 ; blocktris.c:1100      ANDI R0,128
.org 0x18DF
    LDI R1,0x00 ; blocktris.c:1101      LDI R1,0
.org 0x18E2
    OR R0,R1 ; blocktris.c:1102      OR R0,R1
.org 0x18E4
    BEQ +10 ; blocktris.c:1103      BEQ L_120
.org 0x18E6
    LDI16 RP0,0x00F0 ; blocktris.c:1105      LDI16 RP0,0x00F0
.org 0x18EA
    LDI R1,0x00 ; blocktris.c:1106      LDI R1,0
.org 0x18ED
    STXI [RP3+5],R0 ; blocktris.c:1107      STXI [RP3+5],R0
.org 0x18F0
    LDXI R0,[RP3+4] ; blocktris.c:1109      LDXI R0,[RP3+4]
.org 0x18F3
    LDI R1,0x00 ; blocktris.c:1110      LDI R1,0
.org 0x18F6
    ANDI R0,0x40 ; blocktris.c:1111      ANDI R0,64
.org 0x18F9
    LDI R1,0x00 ; blocktris.c:1112      LDI R1,0
.org 0x18FC
    OR R0,R1 ; blocktris.c:1113      OR R0,R1
.org 0x18FE
    BEQ +15 ; blocktris.c:1114      BEQ L_122
.org 0x1900
    LDXI R0,[RP3+5] ; blocktris.c:1116      LDXI R0,[RP3+5]
.org 0x1903
    LDI R1,0x00 ; blocktris.c:1117      LDI R1,0
.org 0x1906
    ORI R0,0x0F ; blocktris.c:1118      ORI R0,15
.org 0x1909
    LDI R1,0x00 ; blocktris.c:1119      LDI R1,0
.org 0x190C
    STXI [RP3+5],R0 ; blocktris.c:1120      STXI [RP3+5],R0
.org 0x190F
    LDI16 RP0,0xF106 ; blocktris.c:1122      LDI16 RP0,0xF106
.org 0x1913
    PUSH16 RP0 ; blocktris.c:1123      PUSH16 RP0
.org 0x1915
    LDXI R0,[RP3+5] ; blocktris.c:1124      LDXI R0,[RP3+5]
.org 0x1918
    LDI R1,0x00 ; blocktris.c:1125      LDI R1,0
.org 0x191B
    LDI R1,0x00 ; blocktris.c:1126      LDI R1,0
.org 0x191E
    POP16 RP1 ; blocktris.c:1127      POP16 RP1
.org 0x1920
    STX [RP1],R0 ; blocktris.c:1128      STX [RP1],R0
.org 0x1922
    LDXI R0,[RP3+4] ; blocktris.c:1129      LDXI R0,[RP3+4]
.org 0x1925
    LDI R1,0x00 ; blocktris.c:1130      LDI R1,0
.org 0x1928
    SHL R0 ; blocktris.c:1131      SHL R0
.org 0x192A
    RCL R1 ; blocktris.c:1132      RCL R1
.org 0x192C
    SHL R0 ; blocktris.c:1133      SHL R0
.org 0x192E
    RCL R1 ; blocktris.c:1134      RCL R1
.org 0x1930
    LDI R1,0x00 ; blocktris.c:1135      LDI R1,0
.org 0x1933
    LDI R1,0x00 ; blocktris.c:1136      LDI R1,0
.org 0x1936
    STXI [RP3+4],R0 ; blocktris.c:1137      STXI [RP3+4],R0
.org 0x1939
    LDXI R0,[RP3+3] ; blocktris.c:1140      LDXI R0,[RP3+3]
.org 0x193C
    LDI R1,0x00 ; blocktris.c:1141      LDI R1,0
.org 0x193F
    INC16 RP0 ; blocktris.c:1142      INC16 RP0
.org 0x1941
    LDI R1,0x00 ; blocktris.c:1143      LDI R1,0
.org 0x1944
    STXI [RP3+3],R0 ; blocktris.c:1144      STXI [RP3+3],R0
.org 0x1947
    LDXI R0,[RP3+3] ; blocktris.c:1146      LDXI R0,[RP3+3]
.org 0x194A
    LDI R1,0x00 ; blocktris.c:1147      LDI R1,0
.org 0x194D
    LDI16 RP1,0x0004 ; blocktris.c:1148      LDI16 RP1,0x0004
.org 0x1951
    CMP16 RP0,RP1 ; blocktris.c:1149      CMP16 RP0,RP1
.org 0x1953
    BGE +3 ; blocktris.c:1150      BGE +3
.org 0x1955
    JMP 0x18CC ; blocktris.c:1151      JMP L_115
.org 0x1958
    LDXI R0,[RP3+2] ; blocktris.c:1156      LDXI R0,[RP3+2]
.org 0x195B
    LDI R1,0x00 ; blocktris.c:1157      LDI R1,0
.org 0x195E
    INC16 RP0 ; blocktris.c:1158      INC16 RP0
.org 0x1960
    LDI R1,0x00 ; blocktris.c:1159      LDI R1,0
.org 0x1963
    STXI [RP3+2],R0 ; blocktris.c:1160      STXI [RP3+2],R0
.org 0x1966
    LDXI R0,[RP3+2] ; blocktris.c:1162      LDXI R0,[RP3+2]
.org 0x1969
    LDI R1,0x00 ; blocktris.c:1163      LDI R1,0
.org 0x196C
    LDI16 RP1,0x0008 ; blocktris.c:1164      LDI16 RP1,0x0008
.org 0x1970
    CMP16 RP0,RP1 ; blocktris.c:1165      CMP16 RP0,RP1
.org 0x1972
    BGE +3 ; blocktris.c:1166      BGE +3
.org 0x1974
    JMP 0x186D ; blocktris.c:1167      JMP L_107
.org 0x1977
    LDXI R0,[RP3+0] ; blocktris.c:1171      LDXI R0,[RP3+0]
.org 0x197A
    LDI R1,0x00 ; blocktris.c:1172      LDI R1,0
.org 0x197D
    INC16 RP0 ; blocktris.c:1173      INC16 RP0
.org 0x197F
    LDI R1,0x00 ; blocktris.c:1174      LDI R1,0
.org 0x1982
    STXI [RP3+0],R0 ; blocktris.c:1175      STXI [RP3+0],R0
.org 0x1985
    LDXI R0,[RP3+0] ; blocktris.c:1177      LDXI R0,[RP3+0]
.org 0x1988
    LDI R1,0x00 ; blocktris.c:1178      LDI R1,0
.org 0x198B
    LDI16 RP1,0x0024 ; blocktris.c:1179      LDI16 RP1,0x0024
.org 0x198F
    CMP16 RP0,RP1 ; blocktris.c:1180      CMP16 RP0,RP1
.org 0x1991
    BGE +3 ; blocktris.c:1181      BGE +3
.org 0x1993
    JMP 0x1860 ; blocktris.c:1182      JMP L_102
.org 0x1996
    LDI16 RP0,0x0000 ; blocktris.c:1186      LDI16 RP0,0
.org 0x199A
    LDI16 RP1,0x0009 ; blocktris.c:1188      LDI16 RP1,9
.org 0x199E
    ADD16 RP3,RP1 ; blocktris.c:1189      ADD16 RP3,RP1
.org 0x19A0
    RET ; blocktris.c:1190      RET
.org 0x19A1
    LDI16 RP1,0x000C ; blocktris.c:1194      LDI16 RP1,12
.org 0x19A5
    SUB16 RP3,RP1 ; blocktris.c:1195      SUB16 RP3,RP1
.org 0x19A7
    LDI16 RP1,0xA000 ; blocktris.c:1196      LDI16 RP1,0xA000
.org 0x19AB
    CMP16 RP3,RP1 ; blocktris.c:1197      CMP16 RP3,RP1
.org 0x19AD
    BHS +3 ; blocktris.c:1198      BHS +3
.org 0x19AF
    JMP 0x3948 ; blocktris.c:1199      JMP __frame_fault
.org 0x19B2
    LDS16 RP0,[SP+6] ; blocktris.c:1200      LDS16 RP0,[SP+6]
.org 0x19B5
    STXI [RP3+0],R0 ; blocktris.c:1201      STXI [RP3+0],R0
.org 0x19B8
    LDS16 RP0,[SP+4] ; blocktris.c:1202      LDS16 RP0,[SP+4]
.org 0x19BB
    STXI [RP3+1],R0 ; blocktris.c:1203      STXI [RP3+1],R0
.org 0x19BE
    LDS16 RP0,[SP+2] ; blocktris.c:1204      LDS16 RP0,[SP+2]
.org 0x19C1
    STXI16 [RP3+2],RP0 ; blocktris.c:1205      STXI16 [RP3+2],RP0
.org 0x19C4
    LDI16 RP0,0x0000 ; blocktris.c:1208      LDI16 RP0,0x0000
.org 0x19C8
    LDI R1,0x00 ; blocktris.c:1209      LDI R1,0
.org 0x19CB
    STXI [RP3+4],R0 ; blocktris.c:1210      STXI [RP3+4],R0
.org 0x19CE
    JR +103 ; blocktris.c:1211      JR L_132
.org 0x19D0
    LDXI R0,[RP3+0] ; blocktris.c:1213      LDXI R0,[RP3+0]
.org 0x19D3
    LDI R1,0x00 ; blocktris.c:1214      LDI R1,0
.org 0x19D6
    LDI16 RP1,0x0004 ; blocktris.c:1215      LDI16 RP1,0x0004
.org 0x19DA
    ADD16 RP0,RP1 ; blocktris.c:1216      ADD16 RP0,RP1
.org 0x19DC
    LDXI R2,[RP3+4] ; blocktris.c:1217      LDXI R2,[RP3+4]
.org 0x19DF
    LDI R3,0x00 ; blocktris.c:1218      LDI R3,0
.org 0x19E2
    SUB16 RP0,RP1 ; blocktris.c:1219      SUB16 RP0,RP1
.org 0x19E4
    LDI R1,0x00 ; blocktris.c:1220      LDI R1,0
.org 0x19E7
    LDI R1,0x00 ; blocktris.c:1221      LDI R1,0
.org 0x19EA
    PUSH16 RP0 ; blocktris.c:1222      PUSH16 RP0
.org 0x19EC
    LDXI R0,[RP3+1] ; blocktris.c:1223      LDXI R0,[RP3+1]
.org 0x19EF
    LDI R1,0x00 ; blocktris.c:1224      LDI R1,0
.org 0x19F2
    LDI R1,0x00 ; blocktris.c:1225      LDI R1,0
.org 0x19F5
    PUSH16 RP0 ; blocktris.c:1226      PUSH16 RP0
.org 0x19F7
    LDI16 RP0,0x003A ; blocktris.c:1227      LDI16 RP0,0x003A
.org 0x19FB
    PUSH16 RP0 ; blocktris.c:1228      PUSH16 RP0
.org 0x19FD
    LDXI16 RP0,[RP3+2] ; blocktris.c:1229      LDXI16 RP0,[RP3+2]
.org 0x1A00
    LDI16 RP1,0x000A ; blocktris.c:1230      LDI16 RP1,0x000A
.org 0x1A04
    CALL 0x3985 ; blocktris.c:1231      CALL __udiv
.org 0x1A07
    MOV16 RP0,RP2 ; blocktris.c:1232      MOV16 RP0,RP2
.org 0x1A09
    MOV16 RP1,RP0 ; blocktris.c:1233      MOV16 RP1,RP0
.org 0x1A0B
    POP16 RP0 ; blocktris.c:1234      POP16 RP0
.org 0x1A0D
    ADD16 RP0,RP1 ; blocktris.c:1235      ADD16 RP0,RP1
.org 0x1A0F
    LDI R1,0x00 ; blocktris.c:1236      LDI R1,0
.org 0x1A12
    LDI R1,0x00 ; blocktris.c:1237      LDI R1,0
.org 0x1A15
    PUSH16 RP0 ; blocktris.c:1238      PUSH16 RP0
.org 0x1A17
    CALL 0x15E1 ; blocktris.c:1239      CALL c_707574
.org 0x1A1A
    ADJSP +6 ; blocktris.c:1240      ADJSP +6
.org 0x1A1C
    LDXI16 RP0,[RP3+2] ; blocktris.c:1241      LDXI16 RP0,[RP3+2]
.org 0x1A1F
    LDI16 RP1,0x000A ; blocktris.c:1242      LDI16 RP1,0x000A
.org 0x1A23
    CALL 0x3985 ; blocktris.c:1243      CALL __udiv
.org 0x1A26
    STXI16 [RP3+2],RP0 ; blocktris.c:1244      STXI16 [RP3+2],RP0
.org 0x1A29
    LDXI R0,[RP3+4] ; blocktris.c:1247      LDXI R0,[RP3+4]
.org 0x1A2C
    LDI R1,0x00 ; blocktris.c:1248      LDI R1,0
.org 0x1A2F
    INC16 RP0 ; blocktris.c:1249      INC16 RP0
.org 0x1A31
    LDI R1,0x00 ; blocktris.c:1250      LDI R1,0
.org 0x1A34
    STXI [RP3+4],R0 ; blocktris.c:1251      STXI [RP3+4],R0
.org 0x1A37
    LDXI R0,[RP3+4] ; blocktris.c:1253      LDXI R0,[RP3+4]
.org 0x1A3A
    LDI R1,0x00 ; blocktris.c:1254      LDI R1,0
.org 0x1A3D
    LDI16 RP1,0x0005 ; blocktris.c:1255      LDI16 RP1,0x0005
.org 0x1A41
    CMP16 RP0,RP1 ; blocktris.c:1256      CMP16 RP0,RP1
.org 0x1A43
    BLT -117 ; blocktris.c:1257      BLT L_129
.org 0x1A45
    LDI16 RP0,0x0000 ; blocktris.c:1262      LDI16 RP0,0
.org 0x1A49
    LDI16 RP1,0x000C ; blocktris.c:1264      LDI16 RP1,12
.org 0x1A4D
    ADD16 RP3,RP1 ; blocktris.c:1265      ADD16 RP3,RP1
.org 0x1A4F
    RET ; blocktris.c:1266      RET
.org 0x1A50
    LDI16 RP1,0x0008 ; blocktris.c:1270      LDI16 RP1,8
.org 0x1A54
    SUB16 RP3,RP1 ; blocktris.c:1271      SUB16 RP3,RP1
.org 0x1A56
    LDI16 RP1,0xA000 ; blocktris.c:1272      LDI16 RP1,0xA000
.org 0x1A5A
    CMP16 RP3,RP1 ; blocktris.c:1273      CMP16 RP3,RP1
.org 0x1A5C
    BHS +3 ; blocktris.c:1274      BHS +3
.org 0x1A5E
    JMP 0x3948 ; blocktris.c:1275      JMP __frame_fault
.org 0x1A61
    LDI16 RP0,0x0000 ; blocktris.c:1278      LDI16 RP0,0x0000
.org 0x1A65
    LDI R1,0x00 ; blocktris.c:1279      LDI R1,0
.org 0x1A68
    STXI [RP3+0],R0 ; blocktris.c:1280      STXI [RP3+0],R0
.org 0x1A6B
    JR +30 ; blocktris.c:1281      JR L_142
.org 0x1A6D
    LDXI R0,[RP3+0] ; blocktris.c:1283      LDXI R0,[RP3+0]
.org 0x1A70
    LDI R1,0x00 ; blocktris.c:1284      LDI R1,0
.org 0x1A73
    LDI R1,0x00 ; blocktris.c:1285      LDI R1,0
.org 0x1A76
    PUSH16 RP0 ; blocktris.c:1286      PUSH16 RP0
.org 0x1A78
    CALL 0x14B2 ; blocktris.c:1287      CALL c_6B696C6C5F766F696365
.org 0x1A7B
    ADJSP +2 ; blocktris.c:1288      ADJSP +2
.org 0x1A7D
    LDXI R0,[RP3+0] ; blocktris.c:1290      LDXI R0,[RP3+0]
.org 0x1A80
    LDI R1,0x00 ; blocktris.c:1291      LDI R1,0
.org 0x1A83
    INC16 RP0 ; blocktris.c:1292      INC16 RP0
.org 0x1A85
    LDI R1,0x00 ; blocktris.c:1293      LDI R1,0
.org 0x1A88
    STXI [RP3+0],R0 ; blocktris.c:1294      STXI [RP3+0],R0
.org 0x1A8B
    LDXI R0,[RP3+0] ; blocktris.c:1296      LDXI R0,[RP3+0]
.org 0x1A8E
    LDI R1,0x00 ; blocktris.c:1297      LDI R1,0
.org 0x1A91
    LDI16 RP1,0x0008 ; blocktris.c:1298      LDI16 RP1,0x0008
.org 0x1A95
    CMP16 RP0,RP1 ; blocktris.c:1299      CMP16 RP0,RP1
.org 0x1A97
    BLT -44 ; blocktris.c:1300      BLT L_139
.org 0x1A99
    LDI16 RP0,0x0000 ; blocktris.c:1304      LDI16 RP0,0x0000
.org 0x1A9D
    LDI R1,0x00 ; blocktris.c:1305      LDI R1,0
.org 0x1AA0
    ST [0x850D],R0 ; blocktris.c:1306      ST [c_6678+0],R0
.org 0x1AA4
    LDI16 RP0,0x0000 ; blocktris.c:1308      LDI16 RP0,0
.org 0x1AA8
    LDI16 RP1,0x0008 ; blocktris.c:1310      LDI16 RP1,8
.org 0x1AAC
    ADD16 RP3,RP1 ; blocktris.c:1311      ADD16 RP3,RP1
.org 0x1AAE
    RET ; blocktris.c:1312      RET
.org 0x1AAF
    LDI16 RP1,0x000A ; blocktris.c:1316      LDI16 RP1,10
.org 0x1AB3
    SUB16 RP3,RP1 ; blocktris.c:1317      SUB16 RP3,RP1
.org 0x1AB5
    LDI16 RP1,0xA000 ; blocktris.c:1318      LDI16 RP1,0xA000
.org 0x1AB9
    CMP16 RP3,RP1 ; blocktris.c:1319      CMP16 RP3,RP1
.org 0x1ABB
    BHS +3 ; blocktris.c:1320      BHS +3
.org 0x1ABD
    JMP 0x3948 ; blocktris.c:1321      JMP __frame_fault
.org 0x1AC0
    LDS16 RP0,[SP+2] ; blocktris.c:1322      LDS16 RP0,[SP+2]
.org 0x1AC3
    STXI [RP3+0],R0 ; blocktris.c:1323      STXI [RP3+0],R0
.org 0x1AC6
    LDXI R0,[RP3+0] ; blocktris.c:1325      LDXI R0,[RP3+0]
.org 0x1AC9
    LDI R1,0x00 ; blocktris.c:1326      LDI R1,0
.org 0x1ACC
    LDI R1,0x00 ; blocktris.c:1327      LDI R1,0
.org 0x1ACF
    ST [0x850E],R0 ; blocktris.c:1328      ST [c_66785F6B696E64+0],R0
.org 0x1AD3
    LDI16 RP0,0x0005 ; blocktris.c:1329      LDI16 RP0,0x0005
.org 0x1AD7
    LDI R1,0x00 ; blocktris.c:1330      LDI R1,0
.org 0x1ADA
    ST [0x850D],R0 ; blocktris.c:1331      ST [c_6678+0],R0
.org 0x1ADE
    LDI16 RP0,0x0003 ; blocktris.c:1332      LDI16 RP0,0x0003
.org 0x1AE2
    LDI R1,0x00 ; blocktris.c:1333      LDI R1,0
.org 0x1AE5
    PUSH16 RP0 ; blocktris.c:1334      PUSH16 RP0
.org 0x1AE7
    CALL 0x14B2 ; blocktris.c:1335      CALL c_6B696C6C5F766F696365
.org 0x1AEA
    ADJSP +2 ; blocktris.c:1336      ADJSP +2
.org 0x1AEC
    LDI16 RP0,0x0003 ; blocktris.c:1337      LDI16 RP0,0x0003
.org 0x1AF0
    LDI R1,0x00 ; blocktris.c:1338      LDI R1,0
.org 0x1AF3
    PUSH16 RP0 ; blocktris.c:1339      PUSH16 RP0
.org 0x1AF5
    LDXI R0,[RP3+0] ; blocktris.c:1340      LDXI R0,[RP3+0]
.org 0x1AF8
    LDI R1,0x00 ; blocktris.c:1341      LDI R1,0
.org 0x1AFB
    LDI16 RP1,0x0003 ; blocktris.c:1342      LDI16 RP1,0x0003
.org 0x1AFF
    CMP16 RP0,RP1 ; blocktris.c:1343      CMP16 RP0,RP1
.org 0x1B01
    BNE +6 ; blocktris.c:1344      BNE L_146
.org 0x1B03
    LDI16 RP0,0x002B ; blocktris.c:1346      LDI16 RP0,0x002B
.org 0x1B07
    JR +44 ; blocktris.c:1347      JR L_147
.org 0x1B09
    LDXI R0,[RP3+0] ; blocktris.c:1349      LDXI R0,[RP3+0]
.org 0x1B0C
    LDI R1,0x00 ; blocktris.c:1350      LDI R1,0
.org 0x1B0F
    LDI16 RP1,0x0002 ; blocktris.c:1351      LDI16 RP1,0x0002
.org 0x1B13
    CMP16 RP0,RP1 ; blocktris.c:1352      CMP16 RP0,RP1
.org 0x1B15
    BNE +6 ; blocktris.c:1353      BNE L_148
.org 0x1B17
    LDI16 RP0,0x0019 ; blocktris.c:1355      LDI16 RP0,0x0019
.org 0x1B1B
    JR +24 ; blocktris.c:1356      JR L_149
.org 0x1B1D
    LDXI R0,[RP3+0] ; blocktris.c:1358      LDXI R0,[RP3+0]
.org 0x1B20
    LDI R1,0x00 ; blocktris.c:1359      LDI R1,0
.org 0x1B23
    LDI16 RP1,0x0001 ; blocktris.c:1360      LDI16 RP1,0x0001
.org 0x1B27
    CMP16 RP0,RP1 ; blocktris.c:1361      CMP16 RP0,RP1
.org 0x1B29
    BNE +6 ; blocktris.c:1362      BNE L_150
.org 0x1B2B
    LDI16 RP0,0x0023 ; blocktris.c:1364      LDI16 RP0,0x0023
.org 0x1B2F
    JR +4 ; blocktris.c:1365      JR L_151
.org 0x1B31
    LDI16 RP0,0x0012 ; blocktris.c:1367      LDI16 RP0,0x0012
.org 0x1B35
    LDI R1,0x00 ; blocktris.c:1371      LDI R1,0
.org 0x1B38
    LDI R1,0x00 ; blocktris.c:1372      LDI R1,0
.org 0x1B3B
    PUSH16 RP0 ; blocktris.c:1373      PUSH16 RP0
.org 0x1B3D
    CALL 0x14F8 ; blocktris.c:1374      CALL c_7468656D655F6E6F7465
.org 0x1B40
    ADJSP +4 ; blocktris.c:1375      ADJSP +4
.org 0x1B42
    LDI16 RP0,0x0000 ; blocktris.c:1377      LDI16 RP0,0
.org 0x1B46
    LDI16 RP1,0x000A ; blocktris.c:1379      LDI16 RP1,10
.org 0x1B4A
    ADD16 RP3,RP1 ; blocktris.c:1380      ADD16 RP3,RP1
.org 0x1B4C
    RET ; blocktris.c:1381      RET
.org 0x1B4D
    LDI16 RP1,0x000A ; blocktris.c:1385      LDI16 RP1,10
.org 0x1B51
    SUB16 RP3,RP1 ; blocktris.c:1386      SUB16 RP3,RP1
.org 0x1B53
    LDI16 RP1,0xA000 ; blocktris.c:1387      LDI16 RP1,0xA000
.org 0x1B57
    CMP16 RP3,RP1 ; blocktris.c:1388      CMP16 RP3,RP1
.org 0x1B59
    BHS +3 ; blocktris.c:1389      BHS +3
.org 0x1B5B
    JMP 0x3948 ; blocktris.c:1390      JMP __frame_fault
.org 0x1B5E
    LD R0,[0x850D] ; blocktris.c:1392      LD R0,[c_6678]
.org 0x1B62
    LDI R1,0x00 ; blocktris.c:1393      LDI R1,0
.org 0x1B65
    OR R0,R1 ; blocktris.c:1394      OR R0,R1
.org 0x1B67
    BEQ +103 ; blocktris.c:1395      BEQ L_155
.org 0x1B69
    LD R0,[0x850D] ; blocktris.c:1397      LD R0,[c_6678]
.org 0x1B6D
    LDI R1,0x00 ; blocktris.c:1398      LDI R1,0
.org 0x1B70
    DEC16 RP0 ; blocktris.c:1399      DEC16 RP0
.org 0x1B72
    LDI R1,0x00 ; blocktris.c:1400      LDI R1,0
.org 0x1B75
    ST [0x850D],R0 ; blocktris.c:1401      ST [c_6678+0],R0
.org 0x1B79
    LD R0,[0x850D] ; blocktris.c:1402      LD R0,[c_6678]
.org 0x1B7D
    LDI R1,0x00 ; blocktris.c:1403      LDI R1,0
.org 0x1B80
    OR R0,R1 ; blocktris.c:1404      OR R0,R1
.org 0x1B82
    LDI16 RP0,0x0000 ; blocktris.c:1405      LDI16 RP0,0
.org 0x1B86
    BNE +2 ; blocktris.c:1406      BNE +2
.org 0x1B88
    INC16 RP0 ; blocktris.c:1407      INC16 RP0
.org 0x1B8A
    OR R0,R1 ; blocktris.c:1408      OR R0,R1
.org 0x1B8C
    BEQ +16 ; blocktris.c:1409      BEQ L_158
.org 0x1B8E
    LDI16 RP0,0x0003 ; blocktris.c:1411      LDI16 RP0,0x0003
.org 0x1B92
    LDI R1,0x00 ; blocktris.c:1412      LDI R1,0
.org 0x1B95
    PUSH16 RP0 ; blocktris.c:1413      PUSH16 RP0
.org 0x1B97
    CALL 0x14B2 ; blocktris.c:1414      CALL c_6B696C6C5F766F696365
.org 0x1B9A
    ADJSP +2 ; blocktris.c:1415      ADJSP +2
.org 0x1B9C
    JR +50 ; blocktris.c:1416      JR L_159
.org 0x1B9E
    LD R0,[0x850E] ; blocktris.c:1418      LD R0,[c_66785F6B696E64]
.org 0x1BA2
    LDI R1,0x00 ; blocktris.c:1419      LDI R1,0
.org 0x1BA5
    LDI16 RP1,0x0003 ; blocktris.c:1420      LDI16 RP1,0x0003
.org 0x1BA9
    CMP16 RP0,RP1 ; blocktris.c:1421      CMP16 RP0,RP1
.org 0x1BAB
    BNE +35 ; blocktris.c:1422      BNE L_160
.org 0x1BAD
    LDI16 RP0,0x0003 ; blocktris.c:1424      LDI16 RP0,0x0003
.org 0x1BB1
    LDI R1,0x00 ; blocktris.c:1425      LDI R1,0
.org 0x1BB4
    PUSH16 RP0 ; blocktris.c:1426      PUSH16 RP0
.org 0x1BB6
    LDI16 RP0,0x002B ; blocktris.c:1427      LDI16 RP0,0x002B
.org 0x1BBA
    LD R2,[0x850D] ; blocktris.c:1428      LD R2,[c_6678]
.org 0x1BBE
    LDI R3,0x00 ; blocktris.c:1429      LDI R3,0
.org 0x1BC1
    SUB16 RP0,RP1 ; blocktris.c:1430      SUB16 RP0,RP1
.org 0x1BC3
    LDI R1,0x00 ; blocktris.c:1431      LDI R1,0
.org 0x1BC6
    LDI R1,0x00 ; blocktris.c:1432      LDI R1,0
.org 0x1BC9
    PUSH16 RP0 ; blocktris.c:1433      PUSH16 RP0
.org 0x1BCB
    CALL 0x14F8 ; blocktris.c:1434      CALL c_7468656D655F6E6F7465
.org 0x1BCE
    ADJSP +4 ; blocktris.c:1435      ADJSP +4
.org 0x1BD0
    LD R0,[0x8508] ; blocktris.c:1440      LD R0,[c_7374617465]
.org 0x1BD4
    LDI R1,0x00 ; blocktris.c:1441      LDI R1,0
.org 0x1BD7
    LDI16 RP1,0x0002 ; blocktris.c:1442      LDI16 RP1,0x0002
.org 0x1BDB
    CMP16 RP0,RP1 ; blocktris.c:1443      CMP16 RP0,RP1
.org 0x1BDD
    BEQ +35 ; blocktris.c:1444      BEQ L_164
.org 0x1BDF
    LD R0,[0x8508] ; blocktris.c:1446      LD R0,[c_7374617465]
.org 0x1BE3
    LDI R1,0x00 ; blocktris.c:1447      LDI R1,0
.org 0x1BE6
    LDI16 RP1,0x0003 ; blocktris.c:1448      LDI16 RP1,0x0003
.org 0x1BEA
    CMP16 RP0,RP1 ; blocktris.c:1449      CMP16 RP0,RP1
.org 0x1BEC
    LDI16 RP0,0x0001 ; blocktris.c:1450      LDI16 RP0,1
.org 0x1BF0
    BEQ +4 ; blocktris.c:1451      BEQ +4
.org 0x1BF2
    LDI16 RP0,0x0000 ; blocktris.c:1452      LDI16 RP0,0
.org 0x1BF6
    OR R0,R1 ; blocktris.c:1453      OR R0,R1
.org 0x1BF8
    LDI16 RP0,0x0000 ; blocktris.c:1454      LDI16 RP0,0
.org 0x1BFC
    BEQ +2 ; blocktris.c:1455      BEQ +2
.org 0x1BFE
    INC16 RP0 ; blocktris.c:1456      INC16 RP0
.org 0x1C00
    JR +4 ; blocktris.c:1457      JR L_165
.org 0x1C02
    LDI16 RP0,0x0001 ; blocktris.c:1459      LDI16 RP0,1
.org 0x1C06
    OR R0,R1 ; blocktris.c:1461      OR R0,R1
.org 0x1C08
    BEQ +7 ; blocktris.c:1462      BEQ L_162
.org 0x1C0A
    LDI16 RP0,0x0000 ; blocktris.c:1464      LDI16 RP0,0
.org 0x1C0E
    JMP 0x1CCA ; blocktris.c:1465      JMP L_152
.org 0x1C11
    LD R0,[0x8510] ; blocktris.c:1467      LD R0,[c_6D636C6F636B]
.org 0x1C15
    LDI R1,0x00 ; blocktris.c:1468      LDI R1,0
.org 0x1C18
    OR R0,R1 ; blocktris.c:1469      OR R0,R1
.org 0x1C1A
    BEQ +23 ; blocktris.c:1470      BEQ L_166
.org 0x1C1C
    LD R0,[0x8510] ; blocktris.c:1472      LD R0,[c_6D636C6F636B]
.org 0x1C20
    LDI R1,0x00 ; blocktris.c:1473      LDI R1,0
.org 0x1C23
    DEC16 RP0 ; blocktris.c:1474      DEC16 RP0
.org 0x1C25
    LDI R1,0x00 ; blocktris.c:1475      LDI R1,0
.org 0x1C28
    ST [0x8510],R0 ; blocktris.c:1476      ST [c_6D636C6F636B+0],R0
.org 0x1C2C
    LDI16 RP0,0x0000 ; blocktris.c:1477      LDI16 RP0,0
.org 0x1C30
    JMP 0x1CCA ; blocktris.c:1478      JMP L_152
.org 0x1C33
    LDI16 RP0,0x0006 ; blocktris.c:1481      LDI16 RP0,0x0006
.org 0x1C37
    LDI R1,0x00 ; blocktris.c:1482      LDI R1,0
.org 0x1C3A
    ST [0x8510],R0 ; blocktris.c:1483      ST [c_6D636C6F636B+0],R0
.org 0x1C3E
    LDI16 RP0,0x0000 ; blocktris.c:1484      LDI16 RP0,0x0000
.org 0x1C42
    LDI R1,0x00 ; blocktris.c:1485      LDI R1,0
.org 0x1C45
    PUSH16 RP0 ; blocktris.c:1486      PUSH16 RP0
.org 0x1C47
    LDI16 RP0,0x8282 ; blocktris.c:1487      LDI16 RP0,c_6C656164
.org 0x1C4B
    LD R2,[0x850F] ; blocktris.c:1488      LD R2,[c_73746570]
.org 0x1C4F
    LDI R3,0x00 ; blocktris.c:1489      LDI R3,0
.org 0x1C52
    ADD16 RP0,RP1 ; blocktris.c:1490      ADD16 RP0,RP1
.org 0x1C54
    LDX R0,[RP0] ; blocktris.c:1491      LDX R0,[RP0]
.org 0x1C56
    LDI R1,0x00 ; blocktris.c:1492      LDI R1,0
.org 0x1C59
    LDI R1,0x00 ; blocktris.c:1493      LDI R1,0
.org 0x1C5C
    PUSH16 RP0 ; blocktris.c:1494      PUSH16 RP0
.org 0x1C5E
    CALL 0x14F8 ; blocktris.c:1495      CALL c_7468656D655F6E6F7465
.org 0x1C61
    ADJSP +4 ; blocktris.c:1496      ADJSP +4
.org 0x1C63
    LDI16 RP0,0x0001 ; blocktris.c:1497      LDI16 RP0,0x0001
.org 0x1C67
    LDI R1,0x00 ; blocktris.c:1498      LDI R1,0
.org 0x1C6A
    PUSH16 RP0 ; blocktris.c:1499      PUSH16 RP0
.org 0x1C6C
    LDI16 RP0,0x8302 ; blocktris.c:1500      LDI16 RP0,c_62617373
.org 0x1C70
    LD R2,[0x850F] ; blocktris.c:1501      LD R2,[c_73746570]
.org 0x1C74
    LDI R3,0x00 ; blocktris.c:1502      LDI R3,0
.org 0x1C77
    ADD16 RP0,RP1 ; blocktris.c:1503      ADD16 RP0,RP1
.org 0x1C79
    LDX R0,[RP0] ; blocktris.c:1504      LDX R0,[RP0]
.org 0x1C7B
    LDI R1,0x00 ; blocktris.c:1505      LDI R1,0
.org 0x1C7E
    LDI R1,0x00 ; blocktris.c:1506      LDI R1,0
.org 0x1C81
    PUSH16 RP0 ; blocktris.c:1507      PUSH16 RP0
.org 0x1C83
    CALL 0x14F8 ; blocktris.c:1508      CALL c_7468656D655F6E6F7465
.org 0x1C86
    ADJSP +4 ; blocktris.c:1509      ADJSP +4
.org 0x1C88
    LDI16 RP0,0x0002 ; blocktris.c:1510      LDI16 RP0,0x0002
.org 0x1C8C
    LDI R1,0x00 ; blocktris.c:1511      LDI R1,0
.org 0x1C8F
    PUSH16 RP0 ; blocktris.c:1512      PUSH16 RP0
.org 0x1C91
    LDI16 RP0,0x8382 ; blocktris.c:1513      LDI16 RP0,c_617270
.org 0x1C95
    LD R2,[0x850F] ; blocktris.c:1514      LD R2,[c_73746570]
.org 0x1C99
    LDI R3,0x00 ; blocktris.c:1515      LDI R3,0
.org 0x1C9C
    ADD16 RP0,RP1 ; blocktris.c:1516      ADD16 RP0,RP1
.org 0x1C9E
    LDX R0,[RP0] ; blocktris.c:1517      LDX R0,[RP0]
.org 0x1CA0
    LDI R1,0x00 ; blocktris.c:1518      LDI R1,0
.org 0x1CA3
    LDI R1,0x00 ; blocktris.c:1519      LDI R1,0
.org 0x1CA6
    PUSH16 RP0 ; blocktris.c:1520      PUSH16 RP0
.org 0x1CA8
    CALL 0x14F8 ; blocktris.c:1521      CALL c_7468656D655F6E6F7465
.org 0x1CAB
    ADJSP +4 ; blocktris.c:1522      ADJSP +4
.org 0x1CAD
    LD R0,[0x850F] ; blocktris.c:1523      LD R0,[c_73746570]
.org 0x1CB1
    LDI R1,0x00 ; blocktris.c:1524      LDI R1,0
.org 0x1CB4
    INC16 RP0 ; blocktris.c:1525      INC16 RP0
.org 0x1CB6
    ANDI R0,0x7F ; blocktris.c:1526      ANDI R0,127
.org 0x1CB9
    LDI R1,0x00 ; blocktris.c:1527      LDI R1,0
.org 0x1CBC
    LDI R1,0x00 ; blocktris.c:1528      LDI R1,0
.org 0x1CBF
    LDI R1,0x00 ; blocktris.c:1529      LDI R1,0
.org 0x1CC2
    ST [0x850F],R0 ; blocktris.c:1530      ST [c_73746570+0],R0
.org 0x1CC6
    LDI16 RP0,0x0000 ; blocktris.c:1532      LDI16 RP0,0
.org 0x1CCA
    LDI16 RP1,0x000A ; blocktris.c:1534      LDI16 RP1,10
.org 0x1CCE
    ADD16 RP3,RP1 ; blocktris.c:1535      ADD16 RP3,RP1
.org 0x1CD0
    RET ; blocktris.c:1536      RET
.org 0x1CD1
    LDI16 RP1,0x0008 ; blocktris.c:1540      LDI16 RP1,8
.org 0x1CD5
    SUB16 RP3,RP1 ; blocktris.c:1541      SUB16 RP3,RP1
.org 0x1CD7
    LDI16 RP1,0xA000 ; blocktris.c:1542      LDI16 RP1,0xA000
.org 0x1CDB
    CMP16 RP3,RP1 ; blocktris.c:1543      CMP16 RP3,RP1
.org 0x1CDD
    BHS +3 ; blocktris.c:1544      BHS +3
.org 0x1CDF
    JMP 0x3948 ; blocktris.c:1545      JMP __frame_fault
.org 0x1CE2
    LD R0,[0x8511] ; blocktris.c:1547      LD R0,[c_73656564]
.org 0x1CE6
    LDI R1,0x00 ; blocktris.c:1548      LDI R1,0
.org 0x1CE9
    SAR R1 ; blocktris.c:1549      SAR R1
.org 0x1CEB
    RCR R0 ; blocktris.c:1550      RCR R0
.org 0x1CED
    PUSH16 RP0 ; blocktris.c:1551      PUSH16 RP0
.org 0x1CEF
    LD R0,[0x8511] ; blocktris.c:1552      LD R0,[c_73656564]
.org 0x1CF3
    LDI R1,0x00 ; blocktris.c:1553      LDI R1,0
.org 0x1CF6
    ANDI R0,0x01 ; blocktris.c:1554      ANDI R0,1
.org 0x1CF9
    LDI R1,0x00 ; blocktris.c:1555      LDI R1,0
.org 0x1CFC
    OR R0,R1 ; blocktris.c:1556      OR R0,R1
.org 0x1CFE
    BEQ +6 ; blocktris.c:1557      BEQ L_172
.org 0x1D00
    LDI16 RP0,0x00B8 ; blocktris.c:1559      LDI16 RP0,0x00B8
.org 0x1D04
    JR +4 ; blocktris.c:1560      JR L_173
.org 0x1D06
    LDI16 RP0,0x0000 ; blocktris.c:1562      LDI16 RP0,0x0000
.org 0x1D0A
    MOV16 RP1,RP0 ; blocktris.c:1564      MOV16 RP1,RP0
.org 0x1D0C
    POP16 RP0 ; blocktris.c:1565      POP16 RP0
.org 0x1D0E
    XOR R0,R2 ; blocktris.c:1566      XOR R0,R2
.org 0x1D10
    XOR R1,R3 ; blocktris.c:1567      XOR R1,R3
.org 0x1D12
    LDI R1,0x00 ; blocktris.c:1568      LDI R1,0
.org 0x1D15
    LDI R1,0x00 ; blocktris.c:1569      LDI R1,0
.org 0x1D18
    ST [0x8511],R0 ; blocktris.c:1570      ST [c_73656564+0],R0
.org 0x1D1C
    LD R0,[0x8511] ; blocktris.c:1571      LD R0,[c_73656564]
.org 0x1D20
    LDI R1,0x00 ; blocktris.c:1572      LDI R1,0
.org 0x1D23
    LDI R1,0x00 ; blocktris.c:1573      LDI R1,0
.org 0x1D26
    JR +4 ; blocktris.c:1574      JR L_169
.org 0x1D28
    LDI16 RP0,0x0000 ; blocktris.c:1576      LDI16 RP0,0
.org 0x1D2C
    LDI16 RP1,0x0008 ; blocktris.c:1578      LDI16 RP1,8
.org 0x1D30
    ADD16 RP3,RP1 ; blocktris.c:1579      ADD16 RP3,RP1
.org 0x1D32
    RET ; blocktris.c:1580      RET
.org 0x1D33
    LDI16 RP1,0x0008 ; blocktris.c:1584      LDI16 RP1,8
.org 0x1D37
    SUB16 RP3,RP1 ; blocktris.c:1585      SUB16 RP3,RP1
.org 0x1D39
    LDI16 RP1,0xA000 ; blocktris.c:1586      LDI16 RP1,0xA000
.org 0x1D3D
    CMP16 RP3,RP1 ; blocktris.c:1587      CMP16 RP3,RP1
.org 0x1D3F
    BHS +3 ; blocktris.c:1588      BHS +3
.org 0x1D41
    JMP 0x3948 ; blocktris.c:1589      JMP __frame_fault
.org 0x1D44
    LD R0,[0x8507] ; blocktris.c:1594      LD R0,[c_6261675F706F73]
.org 0x1D48
    LDI R1,0x00 ; blocktris.c:1595      LDI R1,0
.org 0x1D4B
    LDI16 RP1,0x0007 ; blocktris.c:1596      LDI16 RP1,0x0007
.org 0x1D4F
    CMP16 RP0,RP1 ; blocktris.c:1597      CMP16 RP0,RP1
.org 0x1D51
    BGE +3 ; blocktris.c:1598      BGE +3
.org 0x1D53
    JMP 0x1E47 ; blocktris.c:1599      JMP L_180
.org 0x1D56
    LDI16 RP0,0x0000 ; blocktris.c:1600      LDI16 RP0,0x0000
.org 0x1D5A
    LDI R1,0x00 ; blocktris.c:1601      LDI R1,0
.org 0x1D5D
    STXI [RP3+0],R0 ; blocktris.c:1602      STXI [RP3+0],R0
.org 0x1D60
    JR +41 ; blocktris.c:1603      JR L_187
.org 0x1D62
    LDI16 RP0,0x84CA ; blocktris.c:1605      LDI16 RP0,c_626167
.org 0x1D66
    LDXI R2,[RP3+0] ; blocktris.c:1606      LDXI R2,[RP3+0]
.org 0x1D69
    LDI R3,0x00 ; blocktris.c:1607      LDI R3,0
.org 0x1D6C
    ADD16 RP0,RP1 ; blocktris.c:1608      ADD16 RP0,RP1
.org 0x1D6E
    PUSH16 RP0 ; blocktris.c:1609      PUSH16 RP0
.org 0x1D70
    LDXI R0,[RP3+0] ; blocktris.c:1610      LDXI R0,[RP3+0]
.org 0x1D73
    LDI R1,0x00 ; blocktris.c:1611      LDI R1,0
.org 0x1D76
    LDI R1,0x00 ; blocktris.c:1612      LDI R1,0
.org 0x1D79
    POP16 RP1 ; blocktris.c:1613      POP16 RP1
.org 0x1D7B
    STX [RP1],R0 ; blocktris.c:1614      STX [RP1],R0
.org 0x1D7D
    LDXI R0,[RP3+0] ; blocktris.c:1616      LDXI R0,[RP3+0]
.org 0x1D80
    LDI R1,0x00 ; blocktris.c:1617      LDI R1,0
.org 0x1D83
    INC16 RP0 ; blocktris.c:1618      INC16 RP0
.org 0x1D85
    LDI R1,0x00 ; blocktris.c:1619      LDI R1,0
.org 0x1D88
    STXI [RP3+0],R0 ; blocktris.c:1620      STXI [RP3+0],R0
.org 0x1D8B
    LDXI R0,[RP3+0] ; blocktris.c:1622      LDXI R0,[RP3+0]
.org 0x1D8E
    LDI R1,0x00 ; blocktris.c:1623      LDI R1,0
.org 0x1D91
    LDI16 RP1,0x0007 ; blocktris.c:1624      LDI16 RP1,0x0007
.org 0x1D95
    CMP16 RP0,RP1 ; blocktris.c:1625      CMP16 RP0,RP1
.org 0x1D97
    BLT -55 ; blocktris.c:1626      BLT L_184
.org 0x1D99
    LDI16 RP0,0x0006 ; blocktris.c:1630      LDI16 RP0,0x0006
.org 0x1D9D
    LDI R1,0x00 ; blocktris.c:1631      LDI R1,0
.org 0x1DA0
    STXI [RP3+0],R0 ; blocktris.c:1632      STXI [RP3+0],R0
.org 0x1DA3
    JMP 0x1E2B ; blocktris.c:1633      JMP L_192
.org 0x1DA6
    CALL 0x1CD1 ; blocktris.c:1635      CALL c_72616E646F6D5F62797465
.org 0x1DA9
    PUSH16 RP0 ; blocktris.c:1636      PUSH16 RP0
.org 0x1DAB
    LDXI R0,[RP3+0] ; blocktris.c:1637      LDXI R0,[RP3+0]
.org 0x1DAE
    LDI R1,0x00 ; blocktris.c:1638      LDI R1,0
.org 0x1DB1
    INC16 RP0 ; blocktris.c:1639      INC16 RP0
.org 0x1DB3
    MOV16 RP1,RP0 ; blocktris.c:1640      MOV16 RP1,RP0
.org 0x1DB5
    POP16 RP0 ; blocktris.c:1641      POP16 RP0
.org 0x1DB7
    CALL 0x3964 ; blocktris.c:1642      CALL __sdiv
.org 0x1DBA
    MOV16 RP0,RP2 ; blocktris.c:1643      MOV16 RP0,RP2
.org 0x1DBC
    LDI R1,0x00 ; blocktris.c:1644      LDI R1,0
.org 0x1DBF
    LDI R1,0x00 ; blocktris.c:1645      LDI R1,0
.org 0x1DC2
    STXI [RP3+1],R0 ; blocktris.c:1646      STXI [RP3+1],R0
.org 0x1DC5
    LDI16 RP0,0x84CA ; blocktris.c:1647      LDI16 RP0,c_626167
.org 0x1DC9
    LDXI R2,[RP3+0] ; blocktris.c:1648      LDXI R2,[RP3+0]
.org 0x1DCC
    LDI R3,0x00 ; blocktris.c:1649      LDI R3,0
.org 0x1DCF
    ADD16 RP0,RP1 ; blocktris.c:1650      ADD16 RP0,RP1
.org 0x1DD1
    LDX R0,[RP0] ; blocktris.c:1651      LDX R0,[RP0]
.org 0x1DD3
    LDI R1,0x00 ; blocktris.c:1652      LDI R1,0
.org 0x1DD6
    LDI R1,0x00 ; blocktris.c:1653      LDI R1,0
.org 0x1DD9
    STXI [RP3+2],R0 ; blocktris.c:1654      STXI [RP3+2],R0
.org 0x1DDC
    LDI16 RP0,0x84CA ; blocktris.c:1655      LDI16 RP0,c_626167
.org 0x1DE0
    LDXI R2,[RP3+0] ; blocktris.c:1656      LDXI R2,[RP3+0]
.org 0x1DE3
    LDI R3,0x00 ; blocktris.c:1657      LDI R3,0
.org 0x1DE6
    ADD16 RP0,RP1 ; blocktris.c:1658      ADD16 RP0,RP1
.org 0x1DE8
    PUSH16 RP0 ; blocktris.c:1659      PUSH16 RP0
.org 0x1DEA
    LDI16 RP0,0x84CA ; blocktris.c:1660      LDI16 RP0,c_626167
.org 0x1DEE
    LDXI R2,[RP3+1] ; blocktris.c:1661      LDXI R2,[RP3+1]
.org 0x1DF1
    LDI R3,0x00 ; blocktris.c:1662      LDI R3,0
.org 0x1DF4
    ADD16 RP0,RP1 ; blocktris.c:1663      ADD16 RP0,RP1
.org 0x1DF6
    LDX R0,[RP0] ; blocktris.c:1664      LDX R0,[RP0]
.org 0x1DF8
    LDI R1,0x00 ; blocktris.c:1665      LDI R1,0
.org 0x1DFB
    LDI R1,0x00 ; blocktris.c:1666      LDI R1,0
.org 0x1DFE
    POP16 RP1 ; blocktris.c:1667      POP16 RP1
.org 0x1E00
    STX [RP1],R0 ; blocktris.c:1668      STX [RP1],R0
.org 0x1E02
    LDI16 RP0,0x84CA ; blocktris.c:1669      LDI16 RP0,c_626167
.org 0x1E06
    LDXI R2,[RP3+1] ; blocktris.c:1670      LDXI R2,[RP3+1]
.org 0x1E09
    LDI R3,0x00 ; blocktris.c:1671      LDI R3,0
.org 0x1E0C
    ADD16 RP0,RP1 ; blocktris.c:1672      ADD16 RP0,RP1
.org 0x1E0E
    PUSH16 RP0 ; blocktris.c:1673      PUSH16 RP0
.org 0x1E10
    LDXI R0,[RP3+2] ; blocktris.c:1674      LDXI R0,[RP3+2]
.org 0x1E13
    LDI R1,0x00 ; blocktris.c:1675      LDI R1,0
.org 0x1E16
    LDI R1,0x00 ; blocktris.c:1676      LDI R1,0
.org 0x1E19
    POP16 RP1 ; blocktris.c:1677      POP16 RP1
.org 0x1E1B
    STX [RP1],R0 ; blocktris.c:1678      STX [RP1],R0
.org 0x1E1D
    LDXI R0,[RP3+0] ; blocktris.c:1681      LDXI R0,[RP3+0]
.org 0x1E20
    LDI R1,0x00 ; blocktris.c:1682      LDI R1,0
.org 0x1E23
    DEC16 RP0 ; blocktris.c:1683      DEC16 RP0
.org 0x1E25
    LDI R1,0x00 ; blocktris.c:1684      LDI R1,0
.org 0x1E28
    STXI [RP3+0],R0 ; blocktris.c:1685      STXI [RP3+0],R0
.org 0x1E2B
    LDXI R0,[RP3+0] ; blocktris.c:1687      LDXI R0,[RP3+0]
.org 0x1E2E
    LDI R1,0x00 ; blocktris.c:1688      LDI R1,0
.org 0x1E31
    LDI16 RP1,0x0000 ; blocktris.c:1689      LDI16 RP1,0x0000
.org 0x1E35
    CMP16 RP0,RP1 ; blocktris.c:1690      CMP16 RP0,RP1
.org 0x1E37
    BLE +3 ; blocktris.c:1691      BLE +3
.org 0x1E39
    JMP 0x1DA6 ; blocktris.c:1692      JMP L_189
.org 0x1E3C
    LDI16 RP0,0x0000 ; blocktris.c:1695      LDI16 RP0,0x0000
.org 0x1E40
    LDI R1,0x00 ; blocktris.c:1696      LDI R1,0
.org 0x1E43
    ST [0x8507],R0 ; blocktris.c:1697      ST [c_6261675F706F73+0],R0
.org 0x1E47
    LDI16 RP0,0x84CA ; blocktris.c:1700      LDI16 RP0,c_626167
.org 0x1E4B
    PUSH16 RP0 ; blocktris.c:1701      PUSH16 RP0
.org 0x1E4D
    LD R0,[0x8507] ; blocktris.c:1702      LD R0,[c_6261675F706F73]
.org 0x1E51
    LDI R1,0x00 ; blocktris.c:1703      LDI R1,0
.org 0x1E54
    MOV16 RP2,RP0 ; blocktris.c:1704      MOV16 RP2,RP0
.org 0x1E56
    INC16 RP0 ; blocktris.c:1705      INC16 RP0
.org 0x1E58
    LDI R1,0x00 ; blocktris.c:1706      LDI R1,0
.org 0x1E5B
    ST [0x8507],R0 ; blocktris.c:1707      ST [c_6261675F706F73+0],R0
.org 0x1E5F
    MOV16 RP0,RP2 ; blocktris.c:1708      MOV16 RP0,RP2
.org 0x1E61
    MOV16 RP1,RP0 ; blocktris.c:1709      MOV16 RP1,RP0
.org 0x1E63
    POP16 RP0 ; blocktris.c:1710      POP16 RP0
.org 0x1E65
    ADD16 RP0,RP1 ; blocktris.c:1711      ADD16 RP0,RP1
.org 0x1E67
    LDX R0,[RP0] ; blocktris.c:1712      LDX R0,[RP0]
.org 0x1E69
    LDI R1,0x00 ; blocktris.c:1713      LDI R1,0
.org 0x1E6C
    LDI R1,0x00 ; blocktris.c:1714      LDI R1,0
.org 0x1E6F
    JR +4 ; blocktris.c:1715      JR L_174
.org 0x1E71
    LDI16 RP0,0x0000 ; blocktris.c:1717      LDI16 RP0,0
.org 0x1E75
    LDI16 RP1,0x0008 ; blocktris.c:1719      LDI16 RP1,8
.org 0x1E79
    ADD16 RP3,RP1 ; blocktris.c:1720      ADD16 RP3,RP1
.org 0x1E7B
    RET ; blocktris.c:1721      RET
.org 0x1E7C
    LDI16 RP1,0x0008 ; blocktris.c:1725      LDI16 RP1,8
.org 0x1E80
    SUB16 RP3,RP1 ; blocktris.c:1726      SUB16 RP3,RP1
.org 0x1E82
    LDI16 RP1,0xA000 ; blocktris.c:1727      LDI16 RP1,0xA000
.org 0x1E86
    CMP16 RP3,RP1 ; blocktris.c:1728      CMP16 RP3,RP1
.org 0x1E88
    BHS +3 ; blocktris.c:1729      BHS +3
.org 0x1E8A
    JMP 0x3948 ; blocktris.c:1730      JMP __frame_fault
.org 0x1E8D
    LDS16 RP0,[SP+4] ; blocktris.c:1731      LDS16 RP0,[SP+4]
.org 0x1E90
    STXI [RP3+0],R0 ; blocktris.c:1732      STXI [RP3+0],R0
.org 0x1E93
    LDS16 RP0,[SP+2] ; blocktris.c:1733      LDS16 RP0,[SP+2]
.org 0x1E96
    STXI [RP3+1],R0 ; blocktris.c:1734      STXI [RP3+1],R0
.org 0x1E99
    LDXI R0,[RP3+0] ; blocktris.c:1736      LDXI R0,[RP3+0]
.org 0x1E9C
    LDI R1,0x00 ; blocktris.c:1737      LDI R1,0
.org 0x1E9F
    SHL R0 ; blocktris.c:1738      SHL R0
.org 0x1EA1
    RCL R1 ; blocktris.c:1739      RCL R1
.org 0x1EA3
    SHL R0 ; blocktris.c:1740      SHL R0
.org 0x1EA5
    RCL R1 ; blocktris.c:1741      RCL R1
.org 0x1EA7
    SHL R0 ; blocktris.c:1742      SHL R0
.org 0x1EA9
    RCL R1 ; blocktris.c:1743      RCL R1
.org 0x1EAB
    SHL R0 ; blocktris.c:1744      SHL R0
.org 0x1EAD
    RCL R1 ; blocktris.c:1745      RCL R1
.org 0x1EAF
    PUSH16 RP0 ; blocktris.c:1746      PUSH16 RP0
.org 0x1EB1
    LDXI R0,[RP3+1] ; blocktris.c:1747      LDXI R0,[RP3+1]
.org 0x1EB4
    LDI R1,0x00 ; blocktris.c:1748      LDI R1,0
.org 0x1EB7
    SHL R0 ; blocktris.c:1749      SHL R0
.org 0x1EB9
    RCL R1 ; blocktris.c:1750      RCL R1
.org 0x1EBB
    SHL R0 ; blocktris.c:1751      SHL R0
.org 0x1EBD
    RCL R1 ; blocktris.c:1752      RCL R1
.org 0x1EBF
    MOV16 RP1,RP0 ; blocktris.c:1753      MOV16 RP1,RP0
.org 0x1EC1
    POP16 RP0 ; blocktris.c:1754      POP16 RP0
.org 0x1EC3
    ADD16 RP0,RP1 ; blocktris.c:1755      ADD16 RP0,RP1
.org 0x1EC5
    LDI R1,0x00 ; blocktris.c:1756      LDI R1,0
.org 0x1EC8
    LDI R1,0x00 ; blocktris.c:1757      LDI R1,0
.org 0x1ECB
    JR +4 ; blocktris.c:1758      JR L_194
.org 0x1ECD
    LDI16 RP0,0x0000 ; blocktris.c:1760      LDI16 RP0,0
.org 0x1ED1
    LDI16 RP1,0x0008 ; blocktris.c:1762      LDI16 RP1,8
.org 0x1ED5
    ADD16 RP3,RP1 ; blocktris.c:1763      ADD16 RP3,RP1
.org 0x1ED7
    RET ; blocktris.c:1764      RET
.org 0x1ED8
    LDI16 RP1,0x000B ; blocktris.c:1768      LDI16 RP1,11
.org 0x1EDC
    SUB16 RP3,RP1 ; blocktris.c:1769      SUB16 RP3,RP1
.org 0x1EDE
    LDI16 RP1,0xA000 ; blocktris.c:1770      LDI16 RP1,0xA000
.org 0x1EE2
    CMP16 RP3,RP1 ; blocktris.c:1771      CMP16 RP3,RP1
.org 0x1EE4
    BHS +3 ; blocktris.c:1772      BHS +3
.org 0x1EE6
    JMP 0x3948 ; blocktris.c:1773      JMP __frame_fault
.org 0x1EE9
    LDS16 RP0,[SP+6] ; blocktris.c:1774      LDS16 RP0,[SP+6]
.org 0x1EEC
    STXI16 [RP3+0],RP0 ; blocktris.c:1775      STXI16 [RP3+0],RP0
.org 0x1EEF
    LDS16 RP0,[SP+4] ; blocktris.c:1776      LDS16 RP0,[SP+4]
.org 0x1EF2
    STXI16 [RP3+2],RP0 ; blocktris.c:1777      STXI16 [RP3+2],RP0
.org 0x1EF5
    LDS16 RP0,[SP+2] ; blocktris.c:1778      LDS16 RP0,[SP+2]
.org 0x1EF8
    STXI [RP3+4],R0 ; blocktris.c:1779      STXI [RP3+4],R0
.org 0x1EFB
    LD R0,[0x8504] ; blocktris.c:1785      LD R0,[c_6B696E64]
.org 0x1EFF
    LDI R1,0x00 ; blocktris.c:1786      LDI R1,0
.org 0x1F02
    LDI R1,0x00 ; blocktris.c:1787      LDI R1,0
.org 0x1F05
    PUSH16 RP0 ; blocktris.c:1788      PUSH16 RP0
.org 0x1F07
    LDXI R0,[RP3+4] ; blocktris.c:1789      LDXI R0,[RP3+4]
.org 0x1F0A
    LDI R1,0x00 ; blocktris.c:1790      LDI R1,0
.org 0x1F0D
    LDI R1,0x00 ; blocktris.c:1791      LDI R1,0
.org 0x1F10
    PUSH16 RP0 ; blocktris.c:1792      PUSH16 RP0
.org 0x1F12
    CALL 0x1E7C ; blocktris.c:1793      CALL c_73686170655F62617365
.org 0x1F15
    ADJSP +4 ; blocktris.c:1794      ADJSP +4
.org 0x1F17
    LDI R1,0x00 ; blocktris.c:1795      LDI R1,0
.org 0x1F1A
    STXI [RP3+6],R0 ; blocktris.c:1796      STXI [RP3+6],R0
.org 0x1F1D
    LDI16 RP0,0x0000 ; blocktris.c:1797      LDI16 RP0,0x0000
.org 0x1F21
    LDI R1,0x00 ; blocktris.c:1798      LDI R1,0
.org 0x1F24
    STXI [RP3+5],R0 ; blocktris.c:1799      STXI [RP3+5],R0
.org 0x1F27
    JMP 0x2033 ; blocktris.c:1800      JMP L_208
.org 0x1F2A
    LDXI16 RP0,[RP3+0] ; blocktris.c:1802      LDXI16 RP0,[RP3+0]
.org 0x1F2D
    PUSH16 RP0 ; blocktris.c:1803      PUSH16 RP0
.org 0x1F2F
    LDI16 RP0,0x8010 ; blocktris.c:1804      LDI16 RP0,c_73686170655F78
.org 0x1F33
    LDXI R2,[RP3+6] ; blocktris.c:1805      LDXI R2,[RP3+6]
.org 0x1F36
    LDI R3,0x00 ; blocktris.c:1806      LDI R3,0
.org 0x1F39
    ADD16 RP0,RP1 ; blocktris.c:1807      ADD16 RP0,RP1
.org 0x1F3B
    LDX R0,[RP0] ; blocktris.c:1808      LDX R0,[RP0]
.org 0x1F3D
    LDI R1,0x00 ; blocktris.c:1809      LDI R1,0
.org 0x1F40
    MOV16 RP1,RP0 ; blocktris.c:1810      MOV16 RP1,RP0
.org 0x1F42
    POP16 RP0 ; blocktris.c:1811      POP16 RP0
.org 0x1F44
    ADD16 RP0,RP1 ; blocktris.c:1812      ADD16 RP0,RP1
.org 0x1F46
    STXI16 [RP3+7],RP0 ; blocktris.c:1813      STXI16 [RP3+7],RP0
.org 0x1F49
    LDXI16 RP0,[RP3+2] ; blocktris.c:1814      LDXI16 RP0,[RP3+2]
.org 0x1F4C
    PUSH16 RP0 ; blocktris.c:1815      PUSH16 RP0
.org 0x1F4E
    LDI16 RP0,0x8080 ; blocktris.c:1816      LDI16 RP0,c_73686170655F79
.org 0x1F52
    LDXI R2,[RP3+6] ; blocktris.c:1817      LDXI R2,[RP3+6]
.org 0x1F55
    LDI R3,0x00 ; blocktris.c:1818      LDI R3,0
.org 0x1F58
    ADD16 RP0,RP1 ; blocktris.c:1819      ADD16 RP0,RP1
.org 0x1F5A
    LDX R0,[RP0] ; blocktris.c:1820      LDX R0,[RP0]
.org 0x1F5C
    LDI R1,0x00 ; blocktris.c:1821      LDI R1,0
.org 0x1F5F
    MOV16 RP1,RP0 ; blocktris.c:1822      MOV16 RP1,RP0
.org 0x1F61
    POP16 RP0 ; blocktris.c:1823      POP16 RP0
.org 0x1F63
    ADD16 RP0,RP1 ; blocktris.c:1824      ADD16 RP0,RP1
.org 0x1F65
    STXI16 [RP3+9],RP0 ; blocktris.c:1825      STXI16 [RP3+9],RP0
.org 0x1F68
    LDXI R0,[RP3+6] ; blocktris.c:1826      LDXI R0,[RP3+6]
.org 0x1F6B
    LDI R1,0x00 ; blocktris.c:1827      LDI R1,0
.org 0x1F6E
    INC16 RP0 ; blocktris.c:1828      INC16 RP0
.org 0x1F70
    LDI R1,0x00 ; blocktris.c:1829      LDI R1,0
.org 0x1F73
    STXI [RP3+6],R0 ; blocktris.c:1830      STXI [RP3+6],R0
.org 0x1F76
    LDXI16 RP0,[RP3+7] ; blocktris.c:1831      LDXI16 RP0,[RP3+7]
.org 0x1F79
    LDI16 RP1,0x0000 ; blocktris.c:1832      LDI16 RP1,0x0000
.org 0x1F7D
    CMP16 RP0,RP1 ; blocktris.c:1833      CMP16 RP0,RP1
.org 0x1F7F
    BLT +31 ; blocktris.c:1834      BLT L_214
.org 0x1F81
    LDXI16 RP0,[RP3+7] ; blocktris.c:1836      LDXI16 RP0,[RP3+7]
.org 0x1F84
    LDI16 RP1,0x000A ; blocktris.c:1837      LDI16 RP1,0x000A
.org 0x1F88
    CMP16 RP0,RP1 ; blocktris.c:1838      CMP16 RP0,RP1
.org 0x1F8A
    LDI16 RP0,0x0001 ; blocktris.c:1839      LDI16 RP0,1
.org 0x1F8E
    BGE +4 ; blocktris.c:1840      BGE +4
.org 0x1F90
    LDI16 RP0,0x0000 ; blocktris.c:1841      LDI16 RP0,0
.org 0x1F94
    OR R0,R1 ; blocktris.c:1842      OR R0,R1
.org 0x1F96
    LDI16 RP0,0x0000 ; blocktris.c:1843      LDI16 RP0,0
.org 0x1F9A
    BEQ +2 ; blocktris.c:1844      BEQ +2
.org 0x1F9C
    INC16 RP0 ; blocktris.c:1845      INC16 RP0
.org 0x1F9E
    JR +4 ; blocktris.c:1846      JR L_215
.org 0x1FA0
    LDI16 RP0,0x0001 ; blocktris.c:1848      LDI16 RP0,1
.org 0x1FA4
    OR R0,R1 ; blocktris.c:1850      OR R0,R1
.org 0x1FA6
    BNE +31 ; blocktris.c:1851      BNE L_212
.org 0x1FA8
    LDXI16 RP0,[RP3+9] ; blocktris.c:1853      LDXI16 RP0,[RP3+9]
.org 0x1FAB
    LDI16 RP1,0x0014 ; blocktris.c:1854      LDI16 RP1,0x0014
.org 0x1FAF
    CMP16 RP0,RP1 ; blocktris.c:1855      CMP16 RP0,RP1
.org 0x1FB1
    LDI16 RP0,0x0001 ; blocktris.c:1856      LDI16 RP0,1
.org 0x1FB5
    BGE +4 ; blocktris.c:1857      BGE +4
.org 0x1FB7
    LDI16 RP0,0x0000 ; blocktris.c:1858      LDI16 RP0,0
.org 0x1FBB
    OR R0,R1 ; blocktris.c:1859      OR R0,R1
.org 0x1FBD
    LDI16 RP0,0x0000 ; blocktris.c:1860      LDI16 RP0,0
.org 0x1FC1
    BEQ +2 ; blocktris.c:1861      BEQ +2
.org 0x1FC3
    INC16 RP0 ; blocktris.c:1862      INC16 RP0
.org 0x1FC5
    JR +4 ; blocktris.c:1863      JR L_213
.org 0x1FC7
    LDI16 RP0,0x0001 ; blocktris.c:1865      LDI16 RP0,1
.org 0x1FCB
    OR R0,R1 ; blocktris.c:1867      OR R0,R1
.org 0x1FCD
    BEQ +10 ; blocktris.c:1868      BEQ L_210
.org 0x1FCF
    LDI16 RP0,0x0000 ; blocktris.c:1870      LDI16 RP0,0x0000
.org 0x1FD3
    LDI R1,0x00 ; blocktris.c:1871      LDI R1,0
.org 0x1FD6
    JMP 0x2051 ; blocktris.c:1872      JMP L_197
.org 0x1FD9
    LDXI16 RP0,[RP3+9] ; blocktris.c:1874      LDXI16 RP0,[RP3+9]
.org 0x1FDC
    LDI16 RP1,0x0000 ; blocktris.c:1875      LDI16 RP1,0x0000
.org 0x1FE0
    CMP16 RP0,RP1 ; blocktris.c:1876      CMP16 RP0,RP1
.org 0x1FE2
    BLT +48 ; blocktris.c:1877      BLT L_218
.org 0x1FE4
    LDI16 RP0,0x8402 ; blocktris.c:1879      LDI16 RP0,c_626F617264
.org 0x1FE8
    PUSH16 RP0 ; blocktris.c:1880      PUSH16 RP0
.org 0x1FEA
    LDI16 RP0,0x84E5 ; blocktris.c:1881      LDI16 RP0,c_726F775F62617365
.org 0x1FEE
    LDXI16 RP1,[RP3+9] ; blocktris.c:1882      LDXI16 RP1,[RP3+9]
.org 0x1FF1
    ADD16 RP0,RP1 ; blocktris.c:1883      ADD16 RP0,RP1
.org 0x1FF3
    LDX R0,[RP0] ; blocktris.c:1884      LDX R0,[RP0]
.org 0x1FF5
    LDI R1,0x00 ; blocktris.c:1885      LDI R1,0
.org 0x1FF8
    LDXI16 RP1,[RP3+7] ; blocktris.c:1886      LDXI16 RP1,[RP3+7]
.org 0x1FFB
    ADD16 RP0,RP1 ; blocktris.c:1887      ADD16 RP0,RP1
.org 0x1FFD
    MOV16 RP1,RP0 ; blocktris.c:1888      MOV16 RP1,RP0
.org 0x1FFF
    POP16 RP0 ; blocktris.c:1889      POP16 RP0
.org 0x2001
    ADD16 RP0,RP1 ; blocktris.c:1890      ADD16 RP0,RP1
.org 0x2003
    LDX R0,[RP0] ; blocktris.c:1891      LDX R0,[RP0]
.org 0x2005
    LDI R1,0x00 ; blocktris.c:1892      LDI R1,0
.org 0x2008
    OR R0,R1 ; blocktris.c:1893      OR R0,R1
.org 0x200A
    LDI16 RP0,0x0000 ; blocktris.c:1894      LDI16 RP0,0
.org 0x200E
    BEQ +2 ; blocktris.c:1895      BEQ +2
.org 0x2010
    INC16 RP0 ; blocktris.c:1896      INC16 RP0
.org 0x2012
    JR +4 ; blocktris.c:1897      JR L_219
.org 0x2014
    LDI16 RP0,0x0000 ; blocktris.c:1899      LDI16 RP0,0
.org 0x2018
    OR R0,R1 ; blocktris.c:1901      OR R0,R1
.org 0x201A
    BEQ +9 ; blocktris.c:1902      BEQ L_216
.org 0x201C
    LDI16 RP0,0x0000 ; blocktris.c:1904      LDI16 RP0,0x0000
.org 0x2020
    LDI R1,0x00 ; blocktris.c:1905      LDI R1,0
.org 0x2023
    JR +44 ; blocktris.c:1906      JR L_197
.org 0x2025
    LDXI R0,[RP3+5] ; blocktris.c:1910      LDXI R0,[RP3+5]
.org 0x2028
    LDI R1,0x00 ; blocktris.c:1911      LDI R1,0
.org 0x202B
    INC16 RP0 ; blocktris.c:1912      INC16 RP0
.org 0x202D
    LDI R1,0x00 ; blocktris.c:1913      LDI R1,0
.org 0x2030
    STXI [RP3+5],R0 ; blocktris.c:1914      STXI [RP3+5],R0
.org 0x2033
    LDXI R0,[RP3+5] ; blocktris.c:1916      LDXI R0,[RP3+5]
.org 0x2036
    LDI R1,0x00 ; blocktris.c:1917      LDI R1,0
.org 0x2039
    LDI16 RP1,0x0004 ; blocktris.c:1918      LDI16 RP1,0x0004
.org 0x203D
    CMP16 RP0,RP1 ; blocktris.c:1919      CMP16 RP0,RP1
.org 0x203F
    BGE +3 ; blocktris.c:1920      BGE +3
.org 0x2041
    JMP 0x1F2A ; blocktris.c:1921      JMP L_205
.org 0x2044
    LDI16 RP0,0x0001 ; blocktris.c:1924      LDI16 RP0,0x0001
.org 0x2048
    LDI R1,0x00 ; blocktris.c:1925      LDI R1,0
.org 0x204B
    JR +4 ; blocktris.c:1926      JR L_197
.org 0x204D
    LDI16 RP0,0x0000 ; blocktris.c:1928      LDI16 RP0,0
.org 0x2051
    LDI16 RP1,0x000B ; blocktris.c:1930      LDI16 RP1,11
.org 0x2055
    ADD16 RP3,RP1 ; blocktris.c:1931      ADD16 RP3,RP1
.org 0x2057
    RET ; blocktris.c:1932      RET
.org 0x2058
    LDI16 RP1,0x000C ; blocktris.c:1936      LDI16 RP1,12
.org 0x205C
    SUB16 RP3,RP1 ; blocktris.c:1937      SUB16 RP3,RP1
.org 0x205E
    LDI16 RP1,0xA000 ; blocktris.c:1938      LDI16 RP1,0xA000
.org 0x2062
    CMP16 RP3,RP1 ; blocktris.c:1939      CMP16 RP3,RP1
.org 0x2064
    BHS +3 ; blocktris.c:1940      BHS +3
.org 0x2066
    JMP 0x3948 ; blocktris.c:1941      JMP __frame_fault
.org 0x2069
    LDI16 RP0,0x0017 ; blocktris.c:1943      LDI16 RP0,0x0017
.org 0x206D
    LDI R1,0x00 ; blocktris.c:1944      LDI R1,0
.org 0x2070
    PUSH16 RP0 ; blocktris.c:1945      PUSH16 RP0
.org 0x2072
    LDI16 RP0,0x0005 ; blocktris.c:1946      LDI16 RP0,0x0005
.org 0x2076
    LDI R1,0x00 ; blocktris.c:1947      LDI R1,0
.org 0x2079
    PUSH16 RP0 ; blocktris.c:1948      PUSH16 RP0
.org 0x207B
    LD16 RP0,[0x8512] ; blocktris.c:1949      LD16 RP0,[c_73636F7265]
.org 0x207F
    PUSH16 RP0 ; blocktris.c:1950      PUSH16 RP0
.org 0x2081
    CALL 0x19A1 ; blocktris.c:1951      CALL c_6E756D626572
.org 0x2084
    ADJSP +6 ; blocktris.c:1952      ADJSP +6
.org 0x2086
    LDI16 RP0,0x0017 ; blocktris.c:1953      LDI16 RP0,0x0017
.org 0x208A
    LDI R1,0x00 ; blocktris.c:1954      LDI R1,0
.org 0x208D
    PUSH16 RP0 ; blocktris.c:1955      PUSH16 RP0
.org 0x208F
    LDI16 RP0,0x0009 ; blocktris.c:1956      LDI16 RP0,0x0009
.org 0x2093
    LDI R1,0x00 ; blocktris.c:1957      LDI R1,0
.org 0x2096
    PUSH16 RP0 ; blocktris.c:1958      PUSH16 RP0
.org 0x2098
    LD16 RP0,[0x8514] ; blocktris.c:1959      LD16 RP0,[c_6C696E6573]
.org 0x209C
    PUSH16 RP0 ; blocktris.c:1960      PUSH16 RP0
.org 0x209E
    CALL 0x19A1 ; blocktris.c:1961      CALL c_6E756D626572
.org 0x20A1
    ADJSP +6 ; blocktris.c:1962      ADJSP +6
.org 0x20A3
    LDI16 RP0,0x0017 ; blocktris.c:1963      LDI16 RP0,0x0017
.org 0x20A7
    LDI R1,0x00 ; blocktris.c:1964      LDI R1,0
.org 0x20AA
    PUSH16 RP0 ; blocktris.c:1965      PUSH16 RP0
.org 0x20AC
    LDI16 RP0,0x000D ; blocktris.c:1966      LDI16 RP0,0x000D
.org 0x20B0
    LDI R1,0x00 ; blocktris.c:1967      LDI R1,0
.org 0x20B3
    PUSH16 RP0 ; blocktris.c:1968      PUSH16 RP0
.org 0x20B5
    LD R0,[0x8509] ; blocktris.c:1969      LD R0,[c_6C6576656C]
.org 0x20B9
    LDI R1,0x00 ; blocktris.c:1970      LDI R1,0
.org 0x20BC
    PUSH16 RP0 ; blocktris.c:1971      PUSH16 RP0
.org 0x20BE
    CALL 0x19A1 ; blocktris.c:1972      CALL c_6E756D626572
.org 0x20C1
    ADJSP +6 ; blocktris.c:1973      ADJSP +6
.org 0x20C3
    LDI16 RP0,0x0017 ; blocktris.c:1974      LDI16 RP0,0x0017
.org 0x20C7
    LDI R1,0x00 ; blocktris.c:1975      LDI R1,0
.org 0x20CA
    PUSH16 RP0 ; blocktris.c:1976      PUSH16 RP0
.org 0x20CC
    LDI16 RP0,0x0011 ; blocktris.c:1977      LDI16 RP0,0x0011
.org 0x20D0
    LDI R1,0x00 ; blocktris.c:1978      LDI R1,0
.org 0x20D3
    PUSH16 RP0 ; blocktris.c:1979      PUSH16 RP0
.org 0x20D5
    LD16 RP0,[0x8516] ; blocktris.c:1980      LD16 RP0,[c_62657374]
.org 0x20D9
    PUSH16 RP0 ; blocktris.c:1981      PUSH16 RP0
.org 0x20DB
    CALL 0x19A1 ; blocktris.c:1982      CALL c_6E756D626572
.org 0x20DE
    ADJSP +6 ; blocktris.c:1983      ADJSP +6
.org 0x20E0
    LDI16 RP0,0x0000 ; blocktris.c:1985      LDI16 RP0,0
.org 0x20E4
    LDI16 RP1,0x000C ; blocktris.c:1987      LDI16 RP1,12
.org 0x20E8
    ADD16 RP3,RP1 ; blocktris.c:1988      ADD16 RP3,RP1
.org 0x20EA
    RET ; blocktris.c:1989      RET
.org 0x20EB
    LDI16 RP1,0x000C ; blocktris.c:1993      LDI16 RP1,12
.org 0x20EF
    SUB16 RP3,RP1 ; blocktris.c:1994      SUB16 RP3,RP1
.org 0x20F1
    LDI16 RP1,0xA000 ; blocktris.c:1995      LDI16 RP1,0xA000
.org 0x20F5
    CMP16 RP3,RP1 ; blocktris.c:1996      CMP16 RP3,RP1
.org 0x20F7
    BHS +3 ; blocktris.c:1997      BHS +3
.org 0x20F9
    JMP 0x3948 ; blocktris.c:1998      JMP __frame_fault
.org 0x20FC
    LDI16 RP0,0x0000 ; blocktris.c:2003      LDI16 RP0,0x0000
.org 0x2100
    LDI R1,0x00 ; blocktris.c:2004      LDI R1,0
.org 0x2103
    STXI [RP3+1],R0 ; blocktris.c:2005      STXI [RP3+1],R0
.org 0x2106
    JMP 0x218E ; blocktris.c:2006      JMP L_233
.org 0x2109
    LDI16 RP0,0xD600 ; blocktris.c:2008      LDI16 RP0,0xD600
.org 0x210D
    PUSH16 RP0 ; blocktris.c:2009      PUSH16 RP0
.org 0x210F
    LDI16 RP0,0x0016 ; blocktris.c:2010      LDI16 RP0,0x0016
.org 0x2113
    LDXI R2,[RP3+1] ; blocktris.c:2011      LDXI R2,[RP3+1]
.org 0x2116
    LDI R3,0x00 ; blocktris.c:2012      LDI R3,0
.org 0x2119
    ADD16 RP0,RP1 ; blocktris.c:2013      ADD16 RP0,RP1
.org 0x211B
    SHL R0 ; blocktris.c:2014      SHL R0
.org 0x211D
    RCL R1 ; blocktris.c:2015      RCL R1
.org 0x211F
    SHL R0 ; blocktris.c:2016      SHL R0
.org 0x2121
    RCL R1 ; blocktris.c:2017      RCL R1
.org 0x2123
    SHL R0 ; blocktris.c:2018      SHL R0
.org 0x2125
    RCL R1 ; blocktris.c:2019      RCL R1
.org 0x2127
    SHL R0 ; blocktris.c:2020      SHL R0
.org 0x2129
    RCL R1 ; blocktris.c:2021      RCL R1
.org 0x212B
    SHL R0 ; blocktris.c:2022      SHL R0
.org 0x212D
    RCL R1 ; blocktris.c:2023      RCL R1
.org 0x212F
    SHL R0 ; blocktris.c:2024      SHL R0
.org 0x2131
    RCL R1 ; blocktris.c:2025      RCL R1
.org 0x2133
    SHL R0 ; blocktris.c:2026      SHL R0
.org 0x2135
    RCL R1 ; blocktris.c:2027      RCL R1
.org 0x2137
    MOV16 RP1,RP0 ; blocktris.c:2028      MOV16 RP1,RP0
.org 0x2139
    POP16 RP0 ; blocktris.c:2029      POP16 RP0
.org 0x213B
    ADD16 RP0,RP1 ; blocktris.c:2030      ADD16 RP0,RP1
.org 0x213D
    LDI16 RP1,0x0032 ; blocktris.c:2031      LDI16 RP1,0x0032
.org 0x2141
    ADD16 RP0,RP1 ; blocktris.c:2032      ADD16 RP0,RP1
.org 0x2143
    PUSH16 RP0 ; blocktris.c:2033      PUSH16 RP0
.org 0x2145
    CALL 0x1152 ; blocktris.c:2034      CALL c_61646472657373
.org 0x2148
    ADJSP +2 ; blocktris.c:2035      ADJSP +2
.org 0x214A
    LDI16 RP0,0x0000 ; blocktris.c:2036      LDI16 RP0,0x0000
.org 0x214E
    LDI R1,0x00 ; blocktris.c:2037      LDI R1,0
.org 0x2151
    STXI [RP3+0],R0 ; blocktris.c:2038      STXI [RP3+0],R0
.org 0x2154
    JR +28 ; blocktris.c:2039      JR L_239
.org 0x2156
    LDI16 RP0,0x0000 ; blocktris.c:2041      LDI16 RP0,0x0000
.org 0x215A
    LDI R1,0x00 ; blocktris.c:2042      LDI R1,0
.org 0x215D
    PUSH16 RP0 ; blocktris.c:2043      PUSH16 RP0
.org 0x215F
    CALL 0x119F ; blocktris.c:2044      CALL c_74696C65
.org 0x2162
    ADJSP +2 ; blocktris.c:2045      ADJSP +2
.org 0x2164
    LDXI R0,[RP3+0] ; blocktris.c:2047      LDXI R0,[RP3+0]
.org 0x2167
    LDI R1,0x00 ; blocktris.c:2048      LDI R1,0
.org 0x216A
    INC16 RP0 ; blocktris.c:2049      INC16 RP0
.org 0x216C
    LDI R1,0x00 ; blocktris.c:2050      LDI R1,0
.org 0x216F
    STXI [RP3+0],R0 ; blocktris.c:2051      STXI [RP3+0],R0
.org 0x2172
    LDXI R0,[RP3+0] ; blocktris.c:2053      LDXI R0,[RP3+0]
.org 0x2175
    LDI R1,0x00 ; blocktris.c:2054      LDI R1,0
.org 0x2178
    LDI16 RP1,0x0004 ; blocktris.c:2055      LDI16 RP1,0x0004
.org 0x217C
    CMP16 RP0,RP1 ; blocktris.c:2056      CMP16 RP0,RP1
.org 0x217E
    BLT -42 ; blocktris.c:2057      BLT L_236
.org 0x2180
    LDXI R0,[RP3+1] ; blocktris.c:2063      LDXI R0,[RP3+1]
.org 0x2183
    LDI R1,0x00 ; blocktris.c:2064      LDI R1,0
.org 0x2186
    INC16 RP0 ; blocktris.c:2065      INC16 RP0
.org 0x2188
    LDI R1,0x00 ; blocktris.c:2066      LDI R1,0
.org 0x218B
    STXI [RP3+1],R0 ; blocktris.c:2067      STXI [RP3+1],R0
.org 0x218E
    LDXI R0,[RP3+1] ; blocktris.c:2069      LDXI R0,[RP3+1]
.org 0x2191
    LDI R1,0x00 ; blocktris.c:2070      LDI R1,0
.org 0x2194
    LDI16 RP1,0x0004 ; blocktris.c:2071      LDI16 RP1,0x0004
.org 0x2198
    CMP16 RP0,RP1 ; blocktris.c:2072      CMP16 RP0,RP1
.org 0x219A
    BGE +3 ; blocktris.c:2073      BGE +3
.org 0x219C
    JMP 0x2109 ; blocktris.c:2074      JMP L_230
.org 0x219F
    LD R0,[0x8506] ; blocktris.c:2077      LD R0,[c_6E6578745F7069656365]
.org 0x21A3
    LDI R1,0x00 ; blocktris.c:2078      LDI R1,0
.org 0x21A6
    LDI R1,0x00 ; blocktris.c:2079      LDI R1,0
.org 0x21A9
    PUSH16 RP0 ; blocktris.c:2080      PUSH16 RP0
.org 0x21AB
    LDI16 RP0,0x0000 ; blocktris.c:2081      LDI16 RP0,0x0000
.org 0x21AF
    LDI R1,0x00 ; blocktris.c:2082      LDI R1,0
.org 0x21B2
    PUSH16 RP0 ; blocktris.c:2083      PUSH16 RP0
.org 0x21B4
    CALL 0x1E7C ; blocktris.c:2084      CALL c_73686170655F62617365
.org 0x21B7
    ADJSP +4 ; blocktris.c:2085      ADJSP +4
.org 0x21B9
    LDI R1,0x00 ; blocktris.c:2086      LDI R1,0
.org 0x21BC
    STXI [RP3+2],R0 ; blocktris.c:2087      STXI [RP3+2],R0
.org 0x21BF
    LDI16 RP0,0x0000 ; blocktris.c:2088      LDI16 RP0,0x0000
.org 0x21C3
    LDI R1,0x00 ; blocktris.c:2089      LDI R1,0
.org 0x21C6
    STXI [RP3+0],R0 ; blocktris.c:2090      STXI [RP3+0],R0
.org 0x21C9
    JR +126 ; blocktris.c:2091      JR L_244
.org 0x21CB
    LDI16 RP0,0x0019 ; blocktris.c:2093      LDI16 RP0,0x0019
.org 0x21CF
    PUSH16 RP0 ; blocktris.c:2094      PUSH16 RP0
.org 0x21D1
    LDI16 RP0,0x8010 ; blocktris.c:2095      LDI16 RP0,c_73686170655F78
.org 0x21D5
    LDXI R2,[RP3+2] ; blocktris.c:2096      LDXI R2,[RP3+2]
.org 0x21D8
    LDI R3,0x00 ; blocktris.c:2097      LDI R3,0
.org 0x21DB
    ADD16 RP0,RP1 ; blocktris.c:2098      ADD16 RP0,RP1
.org 0x21DD
    LDX R0,[RP0] ; blocktris.c:2099      LDX R0,[RP0]
.org 0x21DF
    LDI R1,0x00 ; blocktris.c:2100      LDI R1,0
.org 0x21E2
    MOV16 RP1,RP0 ; blocktris.c:2101      MOV16 RP1,RP0
.org 0x21E4
    POP16 RP0 ; blocktris.c:2102      POP16 RP0
.org 0x21E6
    ADD16 RP0,RP1 ; blocktris.c:2103      ADD16 RP0,RP1
.org 0x21E8
    LDI R1,0x00 ; blocktris.c:2104      LDI R1,0
.org 0x21EB
    LDI R1,0x00 ; blocktris.c:2105      LDI R1,0
.org 0x21EE
    PUSH16 RP0 ; blocktris.c:2106      PUSH16 RP0
.org 0x21F0
    LDI16 RP0,0x0016 ; blocktris.c:2107      LDI16 RP0,0x0016
.org 0x21F4
    PUSH16 RP0 ; blocktris.c:2108      PUSH16 RP0
.org 0x21F6
    LDI16 RP0,0x8080 ; blocktris.c:2109      LDI16 RP0,c_73686170655F79
.org 0x21FA
    LDXI R2,[RP3+2] ; blocktris.c:2110      LDXI R2,[RP3+2]
.org 0x21FD
    LDI R3,0x00 ; blocktris.c:2111      LDI R3,0
.org 0x2200
    ADD16 RP0,RP1 ; blocktris.c:2112      ADD16 RP0,RP1
.org 0x2202
    LDX R0,[RP0] ; blocktris.c:2113      LDX R0,[RP0]
.org 0x2204
    LDI R1,0x00 ; blocktris.c:2114      LDI R1,0
.org 0x2207
    MOV16 RP1,RP0 ; blocktris.c:2115      MOV16 RP1,RP0
.org 0x2209
    POP16 RP0 ; blocktris.c:2116      POP16 RP0
.org 0x220B
    ADD16 RP0,RP1 ; blocktris.c:2117      ADD16 RP0,RP1
.org 0x220D
    LDI R1,0x00 ; blocktris.c:2118      LDI R1,0
.org 0x2210
    LDI R1,0x00 ; blocktris.c:2119      LDI R1,0
.org 0x2213
    PUSH16 RP0 ; blocktris.c:2120      PUSH16 RP0
.org 0x2215
    LD R0,[0x8506] ; blocktris.c:2121      LD R0,[c_6E6578745F7069656365]
.org 0x2219
    LDI R1,0x00 ; blocktris.c:2122      LDI R1,0
.org 0x221C
    INC16 RP0 ; blocktris.c:2123      INC16 RP0
.org 0x221E
    INC16 RP0 ; blocktris.c:2124      INC16 RP0
.org 0x2220
    LDI R1,0x00 ; blocktris.c:2125      LDI R1,0
.org 0x2223
    LDI R1,0x00 ; blocktris.c:2126      LDI R1,0
.org 0x2226
    PUSH16 RP0 ; blocktris.c:2127      PUSH16 RP0
.org 0x2228
    CALL 0x15E1 ; blocktris.c:2128      CALL c_707574
.org 0x222B
    ADJSP +6 ; blocktris.c:2129      ADJSP +6
.org 0x222D
    LDXI R0,[RP3+2] ; blocktris.c:2130      LDXI R0,[RP3+2]
.org 0x2230
    LDI R1,0x00 ; blocktris.c:2131      LDI R1,0
.org 0x2233
    INC16 RP0 ; blocktris.c:2132      INC16 RP0
.org 0x2235
    LDI R1,0x00 ; blocktris.c:2133      LDI R1,0
.org 0x2238
    STXI [RP3+2],R0 ; blocktris.c:2134      STXI [RP3+2],R0
.org 0x223B
    LDXI R0,[RP3+0] ; blocktris.c:2137      LDXI R0,[RP3+0]
.org 0x223E
    LDI R1,0x00 ; blocktris.c:2138      LDI R1,0
.org 0x2241
    INC16 RP0 ; blocktris.c:2139      INC16 RP0
.org 0x2243
    LDI R1,0x00 ; blocktris.c:2140      LDI R1,0
.org 0x2246
    STXI [RP3+0],R0 ; blocktris.c:2141      STXI [RP3+0],R0
.org 0x2249
    LDXI R0,[RP3+0] ; blocktris.c:2143      LDXI R0,[RP3+0]
.org 0x224C
    LDI R1,0x00 ; blocktris.c:2144      LDI R1,0
.org 0x224F
    LDI16 RP1,0x0004 ; blocktris.c:2145      LDI16 RP1,0x0004
.org 0x2253
    CMP16 RP0,RP1 ; blocktris.c:2146      CMP16 RP0,RP1
.org 0x2255
    BGE +3 ; blocktris.c:2147      BGE +3
.org 0x2257
    JMP 0x21CB ; blocktris.c:2148      JMP L_241
.org 0x225A
    LDI16 RP0,0x0000 ; blocktris.c:2152      LDI16 RP0,0
.org 0x225E
    LDI16 RP1,0x000C ; blocktris.c:2154      LDI16 RP1,12
.org 0x2262
    ADD16 RP3,RP1 ; blocktris.c:2155      ADD16 RP3,RP1
.org 0x2264
    RET ; blocktris.c:2156      RET
.org 0x2265
    LDI16 RP1,0x000C ; blocktris.c:2160      LDI16 RP1,12
.org 0x2269
    SUB16 RP3,RP1 ; blocktris.c:2161      SUB16 RP3,RP1
.org 0x226B
    LDI16 RP1,0xA000 ; blocktris.c:2162      LDI16 RP1,0xA000
.org 0x226F
    CMP16 RP3,RP1 ; blocktris.c:2163      CMP16 RP3,RP1
.org 0x2271
    BHS +3 ; blocktris.c:2164      BHS +3
.org 0x2273
    JMP 0x3948 ; blocktris.c:2165      JMP __frame_fault
.org 0x2276
    LD R0,[0x8502] ; blocktris.c:2173      LD R0,[c_64697274795F626F617264]
.org 0x227A
    LDI R1,0x00 ; blocktris.c:2174      LDI R1,0
.org 0x227D
    OR R0,R1 ; blocktris.c:2175      OR R0,R1
.org 0x227F
    BNE +3 ; blocktris.c:2176      BNE +3
.org 0x2281
    JMP 0x2373 ; blocktris.c:2177      JMP L_255
.org 0x2284
    LDI16 RP0,0x0000 ; blocktris.c:2178      LDI16 RP0,0x0000
.org 0x2288
    LDI R1,0x00 ; blocktris.c:2179      LDI R1,0
.org 0x228B
    STXI [RP3+3],R0 ; blocktris.c:2180      STXI [RP3+3],R0
.org 0x228E
    JMP 0x234C ; blocktris.c:2181      JMP L_262
.org 0x2291
    LDI16 RP0,0xD600 ; blocktris.c:2183      LDI16 RP0,0xD600
.org 0x2295
    PUSH16 RP0 ; blocktris.c:2184      PUSH16 RP0
.org 0x2297
    LDI16 RP0,0x0005 ; blocktris.c:2185      LDI16 RP0,0x0005
.org 0x229B
    LDXI R2,[RP3+3] ; blocktris.c:2186      LDXI R2,[RP3+3]
.org 0x229E
    LDI R3,0x00 ; blocktris.c:2187      LDI R3,0
.org 0x22A1
    ADD16 RP0,RP1 ; blocktris.c:2188      ADD16 RP0,RP1
.org 0x22A3
    SHL R0 ; blocktris.c:2189      SHL R0
.org 0x22A5
    RCL R1 ; blocktris.c:2190      RCL R1
.org 0x22A7
    SHL R0 ; blocktris.c:2191      SHL R0
.org 0x22A9
    RCL R1 ; blocktris.c:2192      RCL R1
.org 0x22AB
    SHL R0 ; blocktris.c:2193      SHL R0
.org 0x22AD
    RCL R1 ; blocktris.c:2194      RCL R1
.org 0x22AF
    SHL R0 ; blocktris.c:2195      SHL R0
.org 0x22B1
    RCL R1 ; blocktris.c:2196      RCL R1
.org 0x22B3
    SHL R0 ; blocktris.c:2197      SHL R0
.org 0x22B5
    RCL R1 ; blocktris.c:2198      RCL R1
.org 0x22B7
    SHL R0 ; blocktris.c:2199      SHL R0
.org 0x22B9
    RCL R1 ; blocktris.c:2200      RCL R1
.org 0x22BB
    SHL R0 ; blocktris.c:2201      SHL R0
.org 0x22BD
    RCL R1 ; blocktris.c:2202      RCL R1
.org 0x22BF
    MOV16 RP1,RP0 ; blocktris.c:2203      MOV16 RP1,RP0
.org 0x22C1
    POP16 RP0 ; blocktris.c:2204      POP16 RP0
.org 0x22C3
    ADD16 RP0,RP1 ; blocktris.c:2205      ADD16 RP0,RP1
.org 0x22C5
    LDI16 RP1,0x0014 ; blocktris.c:2206      LDI16 RP1,0x0014
.org 0x22C9
    ADD16 RP0,RP1 ; blocktris.c:2207      ADD16 RP0,RP1
.org 0x22CB
    PUSH16 RP0 ; blocktris.c:2208      PUSH16 RP0
.org 0x22CD
    CALL 0x1152 ; blocktris.c:2209      CALL c_61646472657373
.org 0x22D0
    ADJSP +2 ; blocktris.c:2210      ADJSP +2
.org 0x22D2
    LDI16 RP0,0x84E5 ; blocktris.c:2211      LDI16 RP0,c_726F775F62617365
.org 0x22D6
    LDXI R2,[RP3+3] ; blocktris.c:2212      LDXI R2,[RP3+3]
.org 0x22D9
    LDI R3,0x00 ; blocktris.c:2213      LDI R3,0
.org 0x22DC
    ADD16 RP0,RP1 ; blocktris.c:2214      ADD16 RP0,RP1
.org 0x22DE
    LDX R0,[RP0] ; blocktris.c:2215      LDX R0,[RP0]
.org 0x22E0
    LDI R1,0x00 ; blocktris.c:2216      LDI R1,0
.org 0x22E3
    LDI R1,0x00 ; blocktris.c:2217      LDI R1,0
.org 0x22E6
    STXI [RP3+1],R0 ; blocktris.c:2218      STXI [RP3+1],R0
.org 0x22E9
    LDI16 RP0,0x0000 ; blocktris.c:2219      LDI16 RP0,0x0000
.org 0x22ED
    LDI R1,0x00 ; blocktris.c:2220      LDI R1,0
.org 0x22F0
    STXI [RP3+2],R0 ; blocktris.c:2221      STXI [RP3+2],R0
.org 0x22F3
    JR +59 ; blocktris.c:2222      JR L_268
.org 0x22F5
    LDI16 RP0,0x8402 ; blocktris.c:2224      LDI16 RP0,c_626F617264
.org 0x22F9
    PUSH16 RP0 ; blocktris.c:2225      PUSH16 RP0
.org 0x22FB
    LDXI R0,[RP3+1] ; blocktris.c:2226      LDXI R0,[RP3+1]
.org 0x22FE
    LDI R1,0x00 ; blocktris.c:2227      LDI R1,0
.org 0x2301
    MOV16 RP2,RP0 ; blocktris.c:2228      MOV16 RP2,RP0
.org 0x2303
    INC16 RP0 ; blocktris.c:2229      INC16 RP0
.org 0x2305
    LDI R1,0x00 ; blocktris.c:2230      LDI R1,0
.org 0x2308
    STXI [RP3+1],R0 ; blocktris.c:2231      STXI [RP3+1],R0
.org 0x230B
    MOV16 RP0,RP2 ; blocktris.c:2232      MOV16 RP0,RP2
.org 0x230D
    MOV16 RP1,RP0 ; blocktris.c:2233      MOV16 RP1,RP0
.org 0x230F
    POP16 RP0 ; blocktris.c:2234      POP16 RP0
.org 0x2311
    ADD16 RP0,RP1 ; blocktris.c:2235      ADD16 RP0,RP1
.org 0x2313
    LDX R0,[RP0] ; blocktris.c:2236      LDX R0,[RP0]
.org 0x2315
    LDI R1,0x00 ; blocktris.c:2237      LDI R1,0
.org 0x2318
    LDI R1,0x00 ; blocktris.c:2238      LDI R1,0
.org 0x231B
    PUSH16 RP0 ; blocktris.c:2239      PUSH16 RP0
.org 0x231D
    CALL 0x119F ; blocktris.c:2240      CALL c_74696C65
.org 0x2320
    ADJSP +2 ; blocktris.c:2241      ADJSP +2
.org 0x2322
    LDXI R0,[RP3+2] ; blocktris.c:2243      LDXI R0,[RP3+2]
.org 0x2325
    LDI R1,0x00 ; blocktris.c:2244      LDI R1,0
.org 0x2328
    INC16 RP0 ; blocktris.c:2245      INC16 RP0
.org 0x232A
    LDI R1,0x00 ; blocktris.c:2246      LDI R1,0
.org 0x232D
    STXI [RP3+2],R0 ; blocktris.c:2247      STXI [RP3+2],R0
.org 0x2330
    LDXI R0,[RP3+2] ; blocktris.c:2249      LDXI R0,[RP3+2]
.org 0x2333
    LDI R1,0x00 ; blocktris.c:2250      LDI R1,0
.org 0x2336
    LDI16 RP1,0x000A ; blocktris.c:2251      LDI16 RP1,0x000A
.org 0x233A
    CMP16 RP0,RP1 ; blocktris.c:2252      CMP16 RP0,RP1
.org 0x233C
    BLT -73 ; blocktris.c:2253      BLT L_265
.org 0x233E
    LDXI R0,[RP3+3] ; blocktris.c:2259      LDXI R0,[RP3+3]
.org 0x2341
    LDI R1,0x00 ; blocktris.c:2260      LDI R1,0
.org 0x2344
    INC16 RP0 ; blocktris.c:2261      INC16 RP0
.org 0x2346
    LDI R1,0x00 ; blocktris.c:2262      LDI R1,0
.org 0x2349
    STXI [RP3+3],R0 ; blocktris.c:2263      STXI [RP3+3],R0
.org 0x234C
    LDXI R0,[RP3+3] ; blocktris.c:2265      LDXI R0,[RP3+3]
.org 0x234F
    LDI R1,0x00 ; blocktris.c:2266      LDI R1,0
.org 0x2352
    LDI16 RP1,0x0014 ; blocktris.c:2267      LDI16 RP1,0x0014
.org 0x2356
    CMP16 RP0,RP1 ; blocktris.c:2268      CMP16 RP0,RP1
.org 0x2358
    BGE +3 ; blocktris.c:2269      BGE +3
.org 0x235A
    JMP 0x2291 ; blocktris.c:2270      JMP L_259
.org 0x235D
    LDI16 RP0,0x0000 ; blocktris.c:2273      LDI16 RP0,0x0000
.org 0x2361
    LDI R1,0x00 ; blocktris.c:2274      LDI R1,0
.org 0x2364
    ST [0x8502],R0 ; blocktris.c:2275      ST [c_64697274795F626F617264+0],R0
.org 0x2368
    LDI16 RP0,0x0000 ; blocktris.c:2276      LDI16 RP0,0x0000
.org 0x236C
    LDI R1,0x00 ; blocktris.c:2277      LDI R1,0
.org 0x236F
    ST [0x8501],R0 ; blocktris.c:2278      ST [c_6F6C645F76616C6964+0],R0
.org 0x2373
    LD R0,[0x8501] ; blocktris.c:2281      LD R0,[c_6F6C645F76616C6964]
.org 0x2377
    LDI R1,0x00 ; blocktris.c:2282      LDI R1,0
.org 0x237A
    OR R0,R1 ; blocktris.c:2283      OR R0,R1
.org 0x237C
    BNE +3 ; blocktris.c:2284      BNE +3
.org 0x237E
    JMP 0x2445 ; blocktris.c:2285      JMP L_269
.org 0x2381
    LDI16 RP0,0x0000 ; blocktris.c:2286      LDI16 RP0,0x0000
.org 0x2385
    LDI R1,0x00 ; blocktris.c:2287      LDI R1,0
.org 0x2388
    STXI [RP3+0],R0 ; blocktris.c:2288      STXI [RP3+0],R0
.org 0x238B
    JMP 0x2434 ; blocktris.c:2289      JMP L_276
.org 0x238E
    LDI16 RP0,0x84F9 ; blocktris.c:2291      LDI16 RP0,c_6F6C645F78
.org 0x2392
    LDXI R2,[RP3+0] ; blocktris.c:2292      LDXI R2,[RP3+0]
.org 0x2395
    LDI R3,0x00 ; blocktris.c:2293      LDI R3,0
.org 0x2398
    ADD16 RP0,RP1 ; blocktris.c:2294      ADD16 RP0,RP1
.org 0x239A
    LDX R0,[RP0] ; blocktris.c:2295      LDX R0,[RP0]
.org 0x239C
    LDI R1,0x00 ; blocktris.c:2296      LDI R1,0
.org 0x239F
    LDI R1,0x00 ; blocktris.c:2297      LDI R1,0
.org 0x23A2
    STXI [RP3+2],R0 ; blocktris.c:2298      STXI [RP3+2],R0
.org 0x23A5
    LDI16 RP0,0x84FD ; blocktris.c:2299      LDI16 RP0,c_6F6C645F79
.org 0x23A9
    LDXI R2,[RP3+0] ; blocktris.c:2300      LDXI R2,[RP3+0]
.org 0x23AC
    LDI R3,0x00 ; blocktris.c:2301      LDI R3,0
.org 0x23AF
    ADD16 RP0,RP1 ; blocktris.c:2302      ADD16 RP0,RP1
.org 0x23B1
    LDX R0,[RP0] ; blocktris.c:2303      LDX R0,[RP0]
.org 0x23B3
    LDI R1,0x00 ; blocktris.c:2304      LDI R1,0
.org 0x23B6
    LDI R1,0x00 ; blocktris.c:2305      LDI R1,0
.org 0x23B9
    STXI [RP3+3],R0 ; blocktris.c:2306      STXI [RP3+3],R0
.org 0x23BC
    LDXI R0,[RP3+3] ; blocktris.c:2307      LDXI R0,[RP3+3]
.org 0x23BF
    LDI R1,0x00 ; blocktris.c:2308      LDI R1,0
.org 0x23C2
    LDI16 RP1,0x0014 ; blocktris.c:2309      LDI16 RP1,0x0014
.org 0x23C6
    CMP16 RP0,RP1 ; blocktris.c:2310      CMP16 RP0,RP1
.org 0x23C8
    BGE +92 ; blocktris.c:2311      BGE L_278
.org 0x23CA
    LDI16 RP0,0x000A ; blocktris.c:2313      LDI16 RP0,0x000A
.org 0x23CE
    LDXI R2,[RP3+2] ; blocktris.c:2314      LDXI R2,[RP3+2]
.org 0x23D1
    LDI R3,0x00 ; blocktris.c:2315      LDI R3,0
.org 0x23D4
    ADD16 RP0,RP1 ; blocktris.c:2316      ADD16 RP0,RP1
.org 0x23D6
    LDI R1,0x00 ; blocktris.c:2317      LDI R1,0
.org 0x23D9
    LDI R1,0x00 ; blocktris.c:2318      LDI R1,0
.org 0x23DC
    PUSH16 RP0 ; blocktris.c:2319      PUSH16 RP0
.org 0x23DE
    LDI16 RP0,0x0005 ; blocktris.c:2320      LDI16 RP0,0x0005
.org 0x23E2
    LDXI R2,[RP3+3] ; blocktris.c:2321      LDXI R2,[RP3+3]
.org 0x23E5
    LDI R3,0x00 ; blocktris.c:2322      LDI R3,0
.org 0x23E8
    ADD16 RP0,RP1 ; blocktris.c:2323      ADD16 RP0,RP1
.org 0x23EA
    LDI R1,0x00 ; blocktris.c:2324      LDI R1,0
.org 0x23ED
    LDI R1,0x00 ; blocktris.c:2325      LDI R1,0
.org 0x23F0
    PUSH16 RP0 ; blocktris.c:2326      PUSH16 RP0
.org 0x23F2
    LDI16 RP0,0x8402 ; blocktris.c:2327      LDI16 RP0,c_626F617264
.org 0x23F6
    PUSH16 RP0 ; blocktris.c:2328      PUSH16 RP0
.org 0x23F8
    LDI16 RP0,0x84E5 ; blocktris.c:2329      LDI16 RP0,c_726F775F62617365
.org 0x23FC
    LDXI R2,[RP3+3] ; blocktris.c:2330      LDXI R2,[RP3+3]
.org 0x23FF
    LDI R3,0x00 ; blocktris.c:2331      LDI R3,0
.org 0x2402
    ADD16 RP0,RP1 ; blocktris.c:2332      ADD16 RP0,RP1
.org 0x2404
    LDX R0,[RP0] ; blocktris.c:2333      LDX R0,[RP0]
.org 0x2406
    LDI R1,0x00 ; blocktris.c:2334      LDI R1,0
.org 0x2409
    LDXI R2,[RP3+2] ; blocktris.c:2335      LDXI R2,[RP3+2]
.org 0x240C
    LDI R3,0x00 ; blocktris.c:2336      LDI R3,0
.org 0x240F
    ADD16 RP0,RP1 ; blocktris.c:2337      ADD16 RP0,RP1
.org 0x2411
    MOV16 RP1,RP0 ; blocktris.c:2338      MOV16 RP1,RP0
.org 0x2413
    POP16 RP0 ; blocktris.c:2339      POP16 RP0
.org 0x2415
    ADD16 RP0,RP1 ; blocktris.c:2340      ADD16 RP0,RP1
.org 0x2417
    LDX R0,[RP0] ; blocktris.c:2341      LDX R0,[RP0]
.org 0x2419
    LDI R1,0x00 ; blocktris.c:2342      LDI R1,0
.org 0x241C
    LDI R1,0x00 ; blocktris.c:2343      LDI R1,0
.org 0x241F
    PUSH16 RP0 ; blocktris.c:2344      PUSH16 RP0
.org 0x2421
    CALL 0x15E1 ; blocktris.c:2345      CALL c_707574
.org 0x2424
    ADJSP +6 ; blocktris.c:2346      ADJSP +6
.org 0x2426
    LDXI R0,[RP3+0] ; blocktris.c:2350      LDXI R0,[RP3+0]
.org 0x2429
    LDI R1,0x00 ; blocktris.c:2351      LDI R1,0
.org 0x242C
    INC16 RP0 ; blocktris.c:2352      INC16 RP0
.org 0x242E
    LDI R1,0x00 ; blocktris.c:2353      LDI R1,0
.org 0x2431
    STXI [RP3+0],R0 ; blocktris.c:2354      STXI [RP3+0],R0
.org 0x2434
    LDXI R0,[RP3+0] ; blocktris.c:2356      LDXI R0,[RP3+0]
.org 0x2437
    LDI R1,0x00 ; blocktris.c:2357      LDI R1,0
.org 0x243A
    LDI16 RP1,0x0004 ; blocktris.c:2358      LDI16 RP1,0x0004
.org 0x243E
    CMP16 RP0,RP1 ; blocktris.c:2359      CMP16 RP0,RP1
.org 0x2440
    BGE +3 ; blocktris.c:2360      BGE +3
.org 0x2442
    JMP 0x238E ; blocktris.c:2361      JMP L_273
.org 0x2445
    LD R0,[0x8504] ; blocktris.c:2366      LD R0,[c_6B696E64]
.org 0x2449
    LDI R1,0x00 ; blocktris.c:2367      LDI R1,0
.org 0x244C
    LDI R1,0x00 ; blocktris.c:2368      LDI R1,0
.org 0x244F
    PUSH16 RP0 ; blocktris.c:2369      PUSH16 RP0
.org 0x2451
    LD R0,[0x8505] ; blocktris.c:2370      LD R0,[c_726F74]
.org 0x2455
    LDI R1,0x00 ; blocktris.c:2371      LDI R1,0
.org 0x2458
    LDI R1,0x00 ; blocktris.c:2372      LDI R1,0
.org 0x245B
    PUSH16 RP0 ; blocktris.c:2373      PUSH16 RP0
.org 0x245D
    CALL 0x1E7C ; blocktris.c:2374      CALL c_73686170655F62617365
.org 0x2460
    ADJSP +4 ; blocktris.c:2375      ADJSP +4
.org 0x2462
    LDI R1,0x00 ; blocktris.c:2376      LDI R1,0
.org 0x2465
    STXI [RP3+1],R0 ; blocktris.c:2377      STXI [RP3+1],R0
.org 0x2468
    LDI16 RP0,0x0000 ; blocktris.c:2378      LDI16 RP0,0x0000
.org 0x246C
    LDI R1,0x00 ; blocktris.c:2379      LDI R1,0
.org 0x246F
    STXI [RP3+0],R0 ; blocktris.c:2380      STXI [RP3+0],R0
.org 0x2472
    JMP 0x258C ; blocktris.c:2381      JMP L_284
.org 0x2475
    LD16 RP0,[0x8518] ; blocktris.c:2383      LD16 RP0,[c_7078]
.org 0x2479
    PUSH16 RP0 ; blocktris.c:2384      PUSH16 RP0
.org 0x247B
    LDI16 RP0,0x8010 ; blocktris.c:2385      LDI16 RP0,c_73686170655F78
.org 0x247F
    LDXI R2,[RP3+1] ; blocktris.c:2386      LDXI R2,[RP3+1]
.org 0x2482
    LDI R3,0x00 ; blocktris.c:2387      LDI R3,0
.org 0x2485
    ADD16 RP0,RP1 ; blocktris.c:2388      ADD16 RP0,RP1
.org 0x2487
    LDX R0,[RP0] ; blocktris.c:2389      LDX R0,[RP0]
.org 0x2489
    LDI R1,0x00 ; blocktris.c:2390      LDI R1,0
.org 0x248C
    MOV16 RP1,RP0 ; blocktris.c:2391      MOV16 RP1,RP0
.org 0x248E
    POP16 RP0 ; blocktris.c:2392      POP16 RP0
.org 0x2490
    ADD16 RP0,RP1 ; blocktris.c:2393      ADD16 RP0,RP1
.org 0x2492
    STXI16 [RP3+4],RP0 ; blocktris.c:2394      STXI16 [RP3+4],RP0
.org 0x2495
    LD16 RP0,[0x851A] ; blocktris.c:2395      LD16 RP0,[c_7079]
.org 0x2499
    PUSH16 RP0 ; blocktris.c:2396      PUSH16 RP0
.org 0x249B
    LDI16 RP0,0x8080 ; blocktris.c:2397      LDI16 RP0,c_73686170655F79
.org 0x249F
    LDXI R2,[RP3+1] ; blocktris.c:2398      LDXI R2,[RP3+1]
.org 0x24A2
    LDI R3,0x00 ; blocktris.c:2399      LDI R3,0
.org 0x24A5
    ADD16 RP0,RP1 ; blocktris.c:2400      ADD16 RP0,RP1
.org 0x24A7
    LDX R0,[RP0] ; blocktris.c:2401      LDX R0,[RP0]
.org 0x24A9
    LDI R1,0x00 ; blocktris.c:2402      LDI R1,0
.org 0x24AC
    MOV16 RP1,RP0 ; blocktris.c:2403      MOV16 RP1,RP0
.org 0x24AE
    POP16 RP0 ; blocktris.c:2404      POP16 RP0
.org 0x24B0
    ADD16 RP0,RP1 ; blocktris.c:2405      ADD16 RP0,RP1
.org 0x24B2
    STXI16 [RP3+6],RP0 ; blocktris.c:2406      STXI16 [RP3+6],RP0
.org 0x24B5
    LDXI R0,[RP3+1] ; blocktris.c:2407      LDXI R0,[RP3+1]
.org 0x24B8
    LDI R1,0x00 ; blocktris.c:2408      LDI R1,0
.org 0x24BB
    INC16 RP0 ; blocktris.c:2409      INC16 RP0
.org 0x24BD
    LDI R1,0x00 ; blocktris.c:2410      LDI R1,0
.org 0x24C0
    STXI [RP3+1],R0 ; blocktris.c:2411      STXI [RP3+1],R0
.org 0x24C3
    LDI16 RP0,0x84F9 ; blocktris.c:2412      LDI16 RP0,c_6F6C645F78
.org 0x24C7
    LDXI R2,[RP3+0] ; blocktris.c:2413      LDXI R2,[RP3+0]
.org 0x24CA
    LDI R3,0x00 ; blocktris.c:2414      LDI R3,0
.org 0x24CD
    ADD16 RP0,RP1 ; blocktris.c:2415      ADD16 RP0,RP1
.org 0x24CF
    PUSH16 RP0 ; blocktris.c:2416      PUSH16 RP0
.org 0x24D1
    LDXI16 RP0,[RP3+4] ; blocktris.c:2417      LDXI16 RP0,[RP3+4]
.org 0x24D4
    LDI R1,0x00 ; blocktris.c:2418      LDI R1,0
.org 0x24D7
    LDI R1,0x00 ; blocktris.c:2419      LDI R1,0
.org 0x24DA
    POP16 RP1 ; blocktris.c:2420      POP16 RP1
.org 0x24DC
    STX [RP1],R0 ; blocktris.c:2421      STX [RP1],R0
.org 0x24DE
    LDI16 RP0,0x84FD ; blocktris.c:2422      LDI16 RP0,c_6F6C645F79
.org 0x24E2
    LDXI R2,[RP3+0] ; blocktris.c:2423      LDXI R2,[RP3+0]
.org 0x24E5
    LDI R3,0x00 ; blocktris.c:2424      LDI R3,0
.org 0x24E8
    ADD16 RP0,RP1 ; blocktris.c:2425      ADD16 RP0,RP1
.org 0x24EA
    PUSH16 RP0 ; blocktris.c:2426      PUSH16 RP0
.org 0x24EC
    LDI16 RP0,0x00FF ; blocktris.c:2427      LDI16 RP0,0x00FF
.org 0x24F0
    LDI R1,0x00 ; blocktris.c:2428      LDI R1,0
.org 0x24F3
    POP16 RP1 ; blocktris.c:2429      POP16 RP1
.org 0x24F5
    STX [RP1],R0 ; blocktris.c:2430      STX [RP1],R0
.org 0x24F7
    LDXI16 RP0,[RP3+6] ; blocktris.c:2431      LDXI16 RP0,[RP3+6]
.org 0x24FA
    LDI16 RP1,0x0000 ; blocktris.c:2432      LDI16 RP1,0x0000
.org 0x24FE
    CMP16 RP0,RP1 ; blocktris.c:2433      CMP16 RP0,RP1
.org 0x2500
    BLT +31 ; blocktris.c:2434      BLT L_288
.org 0x2502
    LDXI16 RP0,[RP3+6] ; blocktris.c:2436      LDXI16 RP0,[RP3+6]
.org 0x2505
    LDI16 RP1,0x0014 ; blocktris.c:2437      LDI16 RP1,0x0014
.org 0x2509
    CMP16 RP0,RP1 ; blocktris.c:2438      CMP16 RP0,RP1
.org 0x250B
    LDI16 RP0,0x0001 ; blocktris.c:2439      LDI16 RP0,1
.org 0x250F
    BLT +4 ; blocktris.c:2440      BLT +4
.org 0x2511
    LDI16 RP0,0x0000 ; blocktris.c:2441      LDI16 RP0,0
.org 0x2515
    OR R0,R1 ; blocktris.c:2442      OR R0,R1
.org 0x2517
    LDI16 RP0,0x0000 ; blocktris.c:2443      LDI16 RP0,0
.org 0x251B
    BEQ +2 ; blocktris.c:2444      BEQ +2
.org 0x251D
    INC16 RP0 ; blocktris.c:2445      INC16 RP0
.org 0x251F
    JR +4 ; blocktris.c:2446      JR L_289
.org 0x2521
    LDI16 RP0,0x0000 ; blocktris.c:2448      LDI16 RP0,0
.org 0x2525
    OR R0,R1 ; blocktris.c:2450      OR R0,R1
.org 0x2527
    BEQ +85 ; blocktris.c:2451      BEQ L_286
.org 0x2529
    LDI16 RP0,0x84FD ; blocktris.c:2453      LDI16 RP0,c_6F6C645F79
.org 0x252D
    LDXI R2,[RP3+0] ; blocktris.c:2454      LDXI R2,[RP3+0]
.org 0x2530
    LDI R3,0x00 ; blocktris.c:2455      LDI R3,0
.org 0x2533
    ADD16 RP0,RP1 ; blocktris.c:2456      ADD16 RP0,RP1
.org 0x2535
    PUSH16 RP0 ; blocktris.c:2457      PUSH16 RP0
.org 0x2537
    LDXI16 RP0,[RP3+6] ; blocktris.c:2458      LDXI16 RP0,[RP3+6]
.org 0x253A
    LDI R1,0x00 ; blocktris.c:2459      LDI R1,0
.org 0x253D
    LDI R1,0x00 ; blocktris.c:2460      LDI R1,0
.org 0x2540
    POP16 RP1 ; blocktris.c:2461      POP16 RP1
.org 0x2542
    STX [RP1],R0 ; blocktris.c:2462      STX [RP1],R0
.org 0x2544
    LDI16 RP0,0x000A ; blocktris.c:2463      LDI16 RP0,0x000A
.org 0x2548
    LDXI16 RP1,[RP3+4] ; blocktris.c:2464      LDXI16 RP1,[RP3+4]
.org 0x254B
    ADD16 RP0,RP1 ; blocktris.c:2465      ADD16 RP0,RP1
.org 0x254D
    LDI R1,0x00 ; blocktris.c:2466      LDI R1,0
.org 0x2550
    LDI R1,0x00 ; blocktris.c:2467      LDI R1,0
.org 0x2553
    PUSH16 RP0 ; blocktris.c:2468      PUSH16 RP0
.org 0x2555
    LDI16 RP0,0x0005 ; blocktris.c:2469      LDI16 RP0,0x0005
.org 0x2559
    LDXI16 RP1,[RP3+6] ; blocktris.c:2470      LDXI16 RP1,[RP3+6]
.org 0x255C
    ADD16 RP0,RP1 ; blocktris.c:2471      ADD16 RP0,RP1
.org 0x255E
    LDI R1,0x00 ; blocktris.c:2472      LDI R1,0
.org 0x2561
    LDI R1,0x00 ; blocktris.c:2473      LDI R1,0
.org 0x2564
    PUSH16 RP0 ; blocktris.c:2474      PUSH16 RP0
.org 0x2566
    LD R0,[0x8504] ; blocktris.c:2475      LD R0,[c_6B696E64]
.org 0x256A
    LDI R1,0x00 ; blocktris.c:2476      LDI R1,0
.org 0x256D
    INC16 RP0 ; blocktris.c:2477      INC16 RP0
.org 0x256F
    INC16 RP0 ; blocktris.c:2478      INC16 RP0
.org 0x2571
    LDI R1,0x00 ; blocktris.c:2479      LDI R1,0
.org 0x2574
    LDI R1,0x00 ; blocktris.c:2480      LDI R1,0
.org 0x2577
    PUSH16 RP0 ; blocktris.c:2481      PUSH16 RP0
.org 0x2579
    CALL 0x15E1 ; blocktris.c:2482      CALL c_707574
.org 0x257C
    ADJSP +6 ; blocktris.c:2483      ADJSP +6
.org 0x257E
    LDXI R0,[RP3+0] ; blocktris.c:2488      LDXI R0,[RP3+0]
.org 0x2581
    LDI R1,0x00 ; blocktris.c:2489      LDI R1,0
.org 0x2584
    INC16 RP0 ; blocktris.c:2490      INC16 RP0
.org 0x2586
    LDI R1,0x00 ; blocktris.c:2491      LDI R1,0
.org 0x2589
    STXI [RP3+0],R0 ; blocktris.c:2492      STXI [RP3+0],R0
.org 0x258C
    LDXI R0,[RP3+0] ; blocktris.c:2494      LDXI R0,[RP3+0]
.org 0x258F
    LDI R1,0x00 ; blocktris.c:2495      LDI R1,0
.org 0x2592
    LDI16 RP1,0x0004 ; blocktris.c:2496      LDI16 RP1,0x0004
.org 0x2596
    CMP16 RP0,RP1 ; blocktris.c:2497      CMP16 RP0,RP1
.org 0x2598
    BGE +3 ; blocktris.c:2498      BGE +3
.org 0x259A
    JMP 0x2475 ; blocktris.c:2499      JMP L_281
.org 0x259D
    LDI16 RP0,0x0001 ; blocktris.c:2502      LDI16 RP0,0x0001
.org 0x25A1
    LDI R1,0x00 ; blocktris.c:2503      LDI R1,0
.org 0x25A4
    ST [0x8501],R0 ; blocktris.c:2504      ST [c_6F6C645F76616C6964+0],R0
.org 0x25A8
    LDI16 RP0,0x0000 ; blocktris.c:2506      LDI16 RP0,0
.org 0x25AC
    LDI16 RP1,0x000C ; blocktris.c:2508      LDI16 RP1,12
.org 0x25B0
    ADD16 RP3,RP1 ; blocktris.c:2509      ADD16 RP3,RP1
.org 0x25B2
    RET ; blocktris.c:2510      RET
.org 0x25B3
    LDI16 RP1,0x000C ; blocktris.c:2514      LDI16 RP1,12
.org 0x25B7
    SUB16 RP3,RP1 ; blocktris.c:2515      SUB16 RP3,RP1
.org 0x25B9
    LDI16 RP1,0xA000 ; blocktris.c:2516      LDI16 RP1,0xA000
.org 0x25BD
    CMP16 RP3,RP1 ; blocktris.c:2517      CMP16 RP3,RP1
.org 0x25BF
    BHS +3 ; blocktris.c:2518      BHS +3
.org 0x25C1
    JMP 0x3948 ; blocktris.c:2519      JMP __frame_fault
.org 0x25C4
    LDI16 RP0,0x0001 ; blocktris.c:2521      LDI16 RP0,0x0001
.org 0x25C8
    LDI R1,0x00 ; blocktris.c:2522      LDI R1,0
.org 0x25CB
    ST [0x8503],R0 ; blocktris.c:2523      ST [c_6368616E676564+0],R0
.org 0x25CF
    LD R0,[0x8506] ; blocktris.c:2524      LD R0,[c_6E6578745F7069656365]
.org 0x25D3
    LDI R1,0x00 ; blocktris.c:2525      LDI R1,0
.org 0x25D6
    LDI R1,0x00 ; blocktris.c:2526      LDI R1,0
.org 0x25D9
    ST [0x8504],R0 ; blocktris.c:2527      ST [c_6B696E64+0],R0
.org 0x25DD
    CALL 0x1D33 ; blocktris.c:2528      CALL c_74616B65
.org 0x25E0
    LDI R1,0x00 ; blocktris.c:2529      LDI R1,0
.org 0x25E3
    ST [0x8506],R0 ; blocktris.c:2530      ST [c_6E6578745F7069656365+0],R0
.org 0x25E7
    LDI16 RP0,0x0000 ; blocktris.c:2531      LDI16 RP0,0x0000
.org 0x25EB
    LDI R1,0x00 ; blocktris.c:2532      LDI R1,0
.org 0x25EE
    ST [0x8505],R0 ; blocktris.c:2533      ST [c_726F74+0],R0
.org 0x25F2
    LDI16 RP0,0x0003 ; blocktris.c:2534      LDI16 RP0,0x0003
.org 0x25F6
    ST16 [0x8518],RP0 ; blocktris.c:2535      ST16 [c_7078+0],RP0
.org 0x25FA
    LDI16 RP0,0x0000 ; blocktris.c:2536      LDI16 RP0,0x0000
.org 0x25FE
    ST16 [0x851A],RP0 ; blocktris.c:2537      ST16 [c_7079+0],RP0
.org 0x2602
    LDI16 RP0,0x0000 ; blocktris.c:2538      LDI16 RP0,0x0000
.org 0x2606
    LDI R1,0x00 ; blocktris.c:2539      LDI R1,0
.org 0x2609
    ST [0x850A],R0 ; blocktris.c:2540      ST [c_636C6F636B+0],R0
.org 0x260D
    CALL 0x20EB ; blocktris.c:2541      CALL c_70726576696577
.org 0x2610
    LD16 RP0,[0x8518] ; blocktris.c:2542      LD16 RP0,[c_7078]
.org 0x2614
    PUSH16 RP0 ; blocktris.c:2543      PUSH16 RP0
.org 0x2616
    LD16 RP0,[0x851A] ; blocktris.c:2544      LD16 RP0,[c_7079]
.org 0x261A
    PUSH16 RP0 ; blocktris.c:2545      PUSH16 RP0
.org 0x261C
    LD R0,[0x8505] ; blocktris.c:2546      LD R0,[c_726F74]
.org 0x2620
    LDI R1,0x00 ; blocktris.c:2547      LDI R1,0
.org 0x2623
    LDI R1,0x00 ; blocktris.c:2548      LDI R1,0
.org 0x2626
    PUSH16 RP0 ; blocktris.c:2549      PUSH16 RP0
.org 0x2628
    CALL 0x1ED8 ; blocktris.c:2550      CALL c_66697473
.org 0x262B
    ADJSP +6 ; blocktris.c:2551      ADJSP +6
.org 0x262D
    OR R0,R1 ; blocktris.c:2552      OR R0,R1
.org 0x262F
    LDI16 RP0,0x0000 ; blocktris.c:2553      LDI16 RP0,0
.org 0x2633
    BNE +2 ; blocktris.c:2554      BNE +2
.org 0x2635
    INC16 RP0 ; blocktris.c:2555      INC16 RP0
.org 0x2637
    OR R0,R1 ; blocktris.c:2556      OR R0,R1
.org 0x2639
    BEQ +72 ; blocktris.c:2557      BEQ L_294
.org 0x263B
    LDI16 RP0,0x0002 ; blocktris.c:2559      LDI16 RP0,0x0002
.org 0x263F
    LDI R1,0x00 ; blocktris.c:2560      LDI R1,0
.org 0x2642
    ST [0x8508],R0 ; blocktris.c:2561      ST [c_7374617465+0],R0
.org 0x2646
    CALL 0x1A50 ; blocktris.c:2562      CALL c_73696C656E6365
.org 0x2649
    LDI16 RP0,0x0017 ; blocktris.c:2563      LDI16 RP0,0x0017
.org 0x264D
    LDI R1,0x00 ; blocktris.c:2564      LDI R1,0
.org 0x2650
    PUSH16 RP0 ; blocktris.c:2565      PUSH16 RP0
.org 0x2652
    LDI16 RP0,0x001B ; blocktris.c:2566      LDI16 RP0,0x001B
.org 0x2656
    LDI R1,0x00 ; blocktris.c:2567      LDI R1,0
.org 0x2659
    PUSH16 RP0 ; blocktris.c:2568      PUSH16 RP0
.org 0x265B
    LDI16 RP0,0x39C1 ; blocktris.c:2569      LDI16 RP0,str_0
.org 0x265F
    PUSH16 RP0 ; blocktris.c:2570      PUSH16 RP0
.org 0x2661
    CALL 0x12B4 ; blocktris.c:2571      CALL c_746578745F6174
.org 0x2664
    ADJSP +6 ; blocktris.c:2572      ADJSP +6
.org 0x2666
    LDI16 RP0,0x0005 ; blocktris.c:2573      LDI16 RP0,0x0005
.org 0x266A
    LDI R1,0x00 ; blocktris.c:2574      LDI R1,0
.org 0x266D
    PUSH16 RP0 ; blocktris.c:2575      PUSH16 RP0
.org 0x266F
    LDI16 RP0,0x001C ; blocktris.c:2576      LDI16 RP0,0x001C
.org 0x2673
    LDI R1,0x00 ; blocktris.c:2577      LDI R1,0
.org 0x2676
    PUSH16 RP0 ; blocktris.c:2578      PUSH16 RP0
.org 0x2678
    LDI16 RP0,0x39CB ; blocktris.c:2579      LDI16 RP0,str_1
.org 0x267C
    PUSH16 RP0 ; blocktris.c:2580      PUSH16 RP0
.org 0x267E
    CALL 0x12B4 ; blocktris.c:2581      CALL c_746578745F6174
.org 0x2681
    ADJSP +6 ; blocktris.c:2582      ADJSP +6
.org 0x2683
    LDI16 RP0,0x0000 ; blocktris.c:2586      LDI16 RP0,0
.org 0x2687
    LDI16 RP1,0x000C ; blocktris.c:2588      LDI16 RP1,12
.org 0x268B
    ADD16 RP3,RP1 ; blocktris.c:2589      ADD16 RP3,RP1
.org 0x268D
    RET ; blocktris.c:2590      RET
.org 0x268E
    LDI16 RP1,0x0008 ; blocktris.c:2594      LDI16 RP1,8
.org 0x2692
    SUB16 RP3,RP1 ; blocktris.c:2595      SUB16 RP3,RP1
.org 0x2694
    LDI16 RP1,0xA000 ; blocktris.c:2596      LDI16 RP1,0xA000
.org 0x2698
    CMP16 RP3,RP1 ; blocktris.c:2597      CMP16 RP3,RP1
.org 0x269A
    BHS +3 ; blocktris.c:2598      BHS +3
.org 0x269C
    JMP 0x3948 ; blocktris.c:2599      JMP __frame_fault
.org 0x269F
    LDS16 RP0,[SP+2] ; blocktris.c:2600      LDS16 RP0,[SP+2]
.org 0x26A2
    STXI16 [RP3+0],RP0 ; blocktris.c:2601      STXI16 [RP3+0],RP0
.org 0x26A5
    LD16 RP0,[0x8512] ; blocktris.c:2603      LD16 RP0,[c_73636F7265]
.org 0x26A9
    PUSH16 RP0 ; blocktris.c:2604      PUSH16 RP0
.org 0x26AB
    LDI16 RP0,0xFFFF ; blocktris.c:2605      LDI16 RP0,0xFFFF
.org 0x26AF
    LDXI16 RP1,[RP3+0] ; blocktris.c:2606      LDXI16 RP1,[RP3+0]
.org 0x26B2
    SUB16 RP0,RP1 ; blocktris.c:2607      SUB16 RP0,RP1
.org 0x26B4
    MOV16 RP1,RP0 ; blocktris.c:2608      MOV16 RP1,RP0
.org 0x26B6
    POP16 RP0 ; blocktris.c:2609      POP16 RP0
.org 0x26B8
    CMP16 RP0,RP1 ; blocktris.c:2610      CMP16 RP0,RP1
.org 0x26BA
    BLS +10 ; blocktris.c:2611      BLS L_300
.org 0x26BC
    LDI16 RP0,0xFFFF ; blocktris.c:2613      LDI16 RP0,0xFFFF
.org 0x26C0
    ST16 [0x8512],RP0 ; blocktris.c:2614      ST16 [c_73636F7265+0],RP0
.org 0x26C4
    JR +13 ; blocktris.c:2615      JR L_301
.org 0x26C6
    LD16 RP0,[0x8512] ; blocktris.c:2617      LD16 RP0,[c_73636F7265]
.org 0x26CA
    LDXI16 RP1,[RP3+0] ; blocktris.c:2618      LDXI16 RP1,[RP3+0]
.org 0x26CD
    ADD16 RP0,RP1 ; blocktris.c:2619      ADD16 RP0,RP1
.org 0x26CF
    ST16 [0x8512],RP0 ; blocktris.c:2620      ST16 [c_73636F7265+0],RP0
.org 0x26D3
    LD16 RP0,[0x8512] ; blocktris.c:2622      LD16 RP0,[c_73636F7265]
.org 0x26D7
    LD16 RP1,[0x8516] ; blocktris.c:2623      LD16 RP1,[c_62657374]
.org 0x26DB
    CMP16 RP0,RP1 ; blocktris.c:2624      CMP16 RP0,RP1
.org 0x26DD
    BLS +8 ; blocktris.c:2625      BLS L_302
.org 0x26DF
    LD16 RP0,[0x8512] ; blocktris.c:2627      LD16 RP0,[c_73636F7265]
.org 0x26E3
    ST16 [0x8516],RP0 ; blocktris.c:2628      ST16 [c_62657374+0],RP0
.org 0x26E7
    LDI16 RP0,0x0000 ; blocktris.c:2631      LDI16 RP0,0
.org 0x26EB
    LDI16 RP1,0x0008 ; blocktris.c:2633      LDI16 RP1,8
.org 0x26EF
    ADD16 RP3,RP1 ; blocktris.c:2634      ADD16 RP3,RP1
.org 0x26F1
    RET ; blocktris.c:2635      RET
.org 0x26F2
    LDI16 RP1,0x000C ; blocktris.c:2639      LDI16 RP1,12
.org 0x26F6
    SUB16 RP3,RP1 ; blocktris.c:2640      SUB16 RP3,RP1
.org 0x26F8
    LDI16 RP1,0xA000 ; blocktris.c:2641      LDI16 RP1,0xA000
.org 0x26FC
    CMP16 RP3,RP1 ; blocktris.c:2642      CMP16 RP3,RP1
.org 0x26FE
    BHS +3 ; blocktris.c:2643      BHS +3
.org 0x2700
    JMP 0x3948 ; blocktris.c:2644      JMP __frame_fault
.org 0x2703
    LD R0,[0x8501] ; blocktris.c:2653      LD R0,[c_6F6C645F76616C6964]
.org 0x2707
    LDI R1,0x00 ; blocktris.c:2654      LDI R1,0
.org 0x270A
    OR R0,R1 ; blocktris.c:2655      OR R0,R1
.org 0x270C
    BNE +3 ; blocktris.c:2656      BNE +3
.org 0x270E
    JMP 0x27E0 ; blocktris.c:2657      JMP L_314
.org 0x2711
    LDI16 RP0,0x0000 ; blocktris.c:2658      LDI16 RP0,0x0000
.org 0x2715
    LDI R1,0x00 ; blocktris.c:2659      LDI R1,0
.org 0x2718
    STXI [RP3+0],R0 ; blocktris.c:2660      STXI [RP3+0],R0
.org 0x271B
    JMP 0x27C4 ; blocktris.c:2661      JMP L_321
.org 0x271E
    LDI16 RP0,0x84F9 ; blocktris.c:2663      LDI16 RP0,c_6F6C645F78
.org 0x2722
    LDXI R2,[RP3+0] ; blocktris.c:2664      LDXI R2,[RP3+0]
.org 0x2725
    LDI R3,0x00 ; blocktris.c:2665      LDI R3,0
.org 0x2728
    ADD16 RP0,RP1 ; blocktris.c:2666      ADD16 RP0,RP1
.org 0x272A
    LDX R0,[RP0] ; blocktris.c:2667      LDX R0,[RP0]
.org 0x272C
    LDI R1,0x00 ; blocktris.c:2668      LDI R1,0
.org 0x272F
    LDI R1,0x00 ; blocktris.c:2669      LDI R1,0
.org 0x2732
    STXI [RP3+2],R0 ; blocktris.c:2670      STXI [RP3+2],R0
.org 0x2735
    LDI16 RP0,0x84FD ; blocktris.c:2671      LDI16 RP0,c_6F6C645F79
.org 0x2739
    LDXI R2,[RP3+0] ; blocktris.c:2672      LDXI R2,[RP3+0]
.org 0x273C
    LDI R3,0x00 ; blocktris.c:2673      LDI R3,0
.org 0x273F
    ADD16 RP0,RP1 ; blocktris.c:2674      ADD16 RP0,RP1
.org 0x2741
    LDX R0,[RP0] ; blocktris.c:2675      LDX R0,[RP0]
.org 0x2743
    LDI R1,0x00 ; blocktris.c:2676      LDI R1,0
.org 0x2746
    LDI R1,0x00 ; blocktris.c:2677      LDI R1,0
.org 0x2749
    STXI [RP3+1],R0 ; blocktris.c:2678      STXI [RP3+1],R0
.org 0x274C
    LDXI R0,[RP3+1] ; blocktris.c:2679      LDXI R0,[RP3+1]
.org 0x274F
    LDI R1,0x00 ; blocktris.c:2680      LDI R1,0
.org 0x2752
    LDI16 RP1,0x0014 ; blocktris.c:2681      LDI16 RP1,0x0014
.org 0x2756
    CMP16 RP0,RP1 ; blocktris.c:2682      CMP16 RP0,RP1
.org 0x2758
    BGE +92 ; blocktris.c:2683      BGE L_323
.org 0x275A
    LDI16 RP0,0x000A ; blocktris.c:2685      LDI16 RP0,0x000A
.org 0x275E
    LDXI R2,[RP3+2] ; blocktris.c:2686      LDXI R2,[RP3+2]
.org 0x2761
    LDI R3,0x00 ; blocktris.c:2687      LDI R3,0
.org 0x2764
    ADD16 RP0,RP1 ; blocktris.c:2688      ADD16 RP0,RP1
.org 0x2766
    LDI R1,0x00 ; blocktris.c:2689      LDI R1,0
.org 0x2769
    LDI R1,0x00 ; blocktris.c:2690      LDI R1,0
.org 0x276C
    PUSH16 RP0 ; blocktris.c:2691      PUSH16 RP0
.org 0x276E
    LDI16 RP0,0x0005 ; blocktris.c:2692      LDI16 RP0,0x0005
.org 0x2772
    LDXI R2,[RP3+1] ; blocktris.c:2693      LDXI R2,[RP3+1]
.org 0x2775
    LDI R3,0x00 ; blocktris.c:2694      LDI R3,0
.org 0x2778
    ADD16 RP0,RP1 ; blocktris.c:2695      ADD16 RP0,RP1
.org 0x277A
    LDI R1,0x00 ; blocktris.c:2696      LDI R1,0
.org 0x277D
    LDI R1,0x00 ; blocktris.c:2697      LDI R1,0
.org 0x2780
    PUSH16 RP0 ; blocktris.c:2698      PUSH16 RP0
.org 0x2782
    LDI16 RP0,0x8402 ; blocktris.c:2699      LDI16 RP0,c_626F617264
.org 0x2786
    PUSH16 RP0 ; blocktris.c:2700      PUSH16 RP0
.org 0x2788
    LDI16 RP0,0x84E5 ; blocktris.c:2701      LDI16 RP0,c_726F775F62617365
.org 0x278C
    LDXI R2,[RP3+1] ; blocktris.c:2702      LDXI R2,[RP3+1]
.org 0x278F
    LDI R3,0x00 ; blocktris.c:2703      LDI R3,0
.org 0x2792
    ADD16 RP0,RP1 ; blocktris.c:2704      ADD16 RP0,RP1
.org 0x2794
    LDX R0,[RP0] ; blocktris.c:2705      LDX R0,[RP0]
.org 0x2796
    LDI R1,0x00 ; blocktris.c:2706      LDI R1,0
.org 0x2799
    LDXI R2,[RP3+2] ; blocktris.c:2707      LDXI R2,[RP3+2]
.org 0x279C
    LDI R3,0x00 ; blocktris.c:2708      LDI R3,0
.org 0x279F
    ADD16 RP0,RP1 ; blocktris.c:2709      ADD16 RP0,RP1
.org 0x27A1
    MOV16 RP1,RP0 ; blocktris.c:2710      MOV16 RP1,RP0
.org 0x27A3
    POP16 RP0 ; blocktris.c:2711      POP16 RP0
.org 0x27A5
    ADD16 RP0,RP1 ; blocktris.c:2712      ADD16 RP0,RP1
.org 0x27A7
    LDX R0,[RP0] ; blocktris.c:2713      LDX R0,[RP0]
.org 0x27A9
    LDI R1,0x00 ; blocktris.c:2714      LDI R1,0
.org 0x27AC
    LDI R1,0x00 ; blocktris.c:2715      LDI R1,0
.org 0x27AF
    PUSH16 RP0 ; blocktris.c:2716      PUSH16 RP0
.org 0x27B1
    CALL 0x15E1 ; blocktris.c:2717      CALL c_707574
.org 0x27B4
    ADJSP +6 ; blocktris.c:2718      ADJSP +6
.org 0x27B6
    LDXI R0,[RP3+0] ; blocktris.c:2722      LDXI R0,[RP3+0]
.org 0x27B9
    LDI R1,0x00 ; blocktris.c:2723      LDI R1,0
.org 0x27BC
    INC16 RP0 ; blocktris.c:2724      INC16 RP0
.org 0x27BE
    LDI R1,0x00 ; blocktris.c:2725      LDI R1,0
.org 0x27C1
    STXI [RP3+0],R0 ; blocktris.c:2726      STXI [RP3+0],R0
.org 0x27C4
    LDXI R0,[RP3+0] ; blocktris.c:2728      LDXI R0,[RP3+0]
.org 0x27C7
    LDI R1,0x00 ; blocktris.c:2729      LDI R1,0
.org 0x27CA
    LDI16 RP1,0x0004 ; blocktris.c:2730      LDI16 RP1,0x0004
.org 0x27CE
    CMP16 RP0,RP1 ; blocktris.c:2731      CMP16 RP0,RP1
.org 0x27D0
    BGE +3 ; blocktris.c:2732      BGE +3
.org 0x27D2
    JMP 0x271E ; blocktris.c:2733      JMP L_318
.org 0x27D5
    LDI16 RP0,0x0000 ; blocktris.c:2736      LDI16 RP0,0x0000
.org 0x27D9
    LDI R1,0x00 ; blocktris.c:2737      LDI R1,0
.org 0x27DC
    ST [0x8501],R0 ; blocktris.c:2738      ST [c_6F6C645F76616C6964+0],R0
.org 0x27E0
    LD R0,[0x8504] ; blocktris.c:2741      LD R0,[c_6B696E64]
.org 0x27E4
    LDI R1,0x00 ; blocktris.c:2742      LDI R1,0
.org 0x27E7
    LDI R1,0x00 ; blocktris.c:2743      LDI R1,0
.org 0x27EA
    PUSH16 RP0 ; blocktris.c:2744      PUSH16 RP0
.org 0x27EC
    LD R0,[0x8505] ; blocktris.c:2745      LD R0,[c_726F74]
.org 0x27F0
    LDI R1,0x00 ; blocktris.c:2746      LDI R1,0
.org 0x27F3
    LDI R1,0x00 ; blocktris.c:2747      LDI R1,0
.org 0x27F6
    PUSH16 RP0 ; blocktris.c:2748      PUSH16 RP0
.org 0x27F8
    CALL 0x1E7C ; blocktris.c:2749      CALL c_73686170655F62617365
.org 0x27FB
    ADJSP +4 ; blocktris.c:2750      ADJSP +4
.org 0x27FD
    LDI R1,0x00 ; blocktris.c:2751      LDI R1,0
.org 0x2800
    STXI [RP3+1],R0 ; blocktris.c:2752      STXI [RP3+1],R0
.org 0x2803
    LDI16 RP0,0x0000 ; blocktris.c:2753      LDI16 RP0,0x0000
.org 0x2807
    LDI R1,0x00 ; blocktris.c:2754      LDI R1,0
.org 0x280A
    STXI [RP3+0],R0 ; blocktris.c:2755      STXI [RP3+0],R0
.org 0x280D
    JR +115 ; blocktris.c:2756      JR L_329
.org 0x280F
    LD16 RP0,[0x851A] ; blocktris.c:2758      LD16 RP0,[c_7079]
.org 0x2813
    PUSH16 RP0 ; blocktris.c:2759      PUSH16 RP0
.org 0x2815
    LDI16 RP0,0x8080 ; blocktris.c:2760      LDI16 RP0,c_73686170655F79
.org 0x2819
    PUSH16 RP0 ; blocktris.c:2761      PUSH16 RP0
.org 0x281B
    LDXI R0,[RP3+1] ; blocktris.c:2762      LDXI R0,[RP3+1]
.org 0x281E
    LDI R1,0x00 ; blocktris.c:2763      LDI R1,0
.org 0x2821
    LDXI R2,[RP3+0] ; blocktris.c:2764      LDXI R2,[RP3+0]
.org 0x2824
    LDI R3,0x00 ; blocktris.c:2765      LDI R3,0
.org 0x2827
    ADD16 RP0,RP1 ; blocktris.c:2766      ADD16 RP0,RP1
.org 0x2829
    MOV16 RP1,RP0 ; blocktris.c:2767      MOV16 RP1,RP0
.org 0x282B
    POP16 RP0 ; blocktris.c:2768      POP16 RP0
.org 0x282D
    ADD16 RP0,RP1 ; blocktris.c:2769      ADD16 RP0,RP1
.org 0x282F
    LDX R0,[RP0] ; blocktris.c:2770      LDX R0,[RP0]
.org 0x2831
    LDI R1,0x00 ; blocktris.c:2771      LDI R1,0
.org 0x2834
    MOV16 RP1,RP0 ; blocktris.c:2772      MOV16 RP1,RP0
.org 0x2836
    POP16 RP0 ; blocktris.c:2773      POP16 RP0
.org 0x2838
    ADD16 RP0,RP1 ; blocktris.c:2774      ADD16 RP0,RP1
.org 0x283A
    LDI16 RP1,0x0000 ; blocktris.c:2775      LDI16 RP1,0x0000
.org 0x283E
    CMP16 RP0,RP1 ; blocktris.c:2776      CMP16 RP0,RP1
.org 0x2840
    BGE +50 ; blocktris.c:2777      BGE L_331
.org 0x2842
    LDI16 RP0,0x0002 ; blocktris.c:2779      LDI16 RP0,0x0002
.org 0x2846
    LDI R1,0x00 ; blocktris.c:2780      LDI R1,0
.org 0x2849
    ST [0x8508],R0 ; blocktris.c:2781      ST [c_7374617465+0],R0
.org 0x284D
    CALL 0x1A50 ; blocktris.c:2782      CALL c_73696C656E6365
.org 0x2850
    LDI16 RP0,0x0017 ; blocktris.c:2783      LDI16 RP0,0x0017
.org 0x2854
    LDI R1,0x00 ; blocktris.c:2784      LDI R1,0
.org 0x2857
    PUSH16 RP0 ; blocktris.c:2785      PUSH16 RP0
.org 0x2859
    LDI16 RP0,0x001B ; blocktris.c:2786      LDI16 RP0,0x001B
.org 0x285D
    LDI R1,0x00 ; blocktris.c:2787      LDI R1,0
.org 0x2860
    PUSH16 RP0 ; blocktris.c:2788      PUSH16 RP0
.org 0x2862
    LDI16 RP0,0x39DA ; blocktris.c:2789      LDI16 RP0,str_2
.org 0x2866
    PUSH16 RP0 ; blocktris.c:2790      PUSH16 RP0
.org 0x2868
    CALL 0x12B4 ; blocktris.c:2791      CALL c_746578745F6174
.org 0x286B
    ADJSP +6 ; blocktris.c:2792      ADJSP +6
.org 0x286D
    LDI16 RP0,0x0000 ; blocktris.c:2793      LDI16 RP0,0
.org 0x2871
    JMP 0x2C20 ; blocktris.c:2794      JMP L_304
.org 0x2874
    LDXI R0,[RP3+0] ; blocktris.c:2799      LDXI R0,[RP3+0]
.org 0x2877
    LDI R1,0x00 ; blocktris.c:2800      LDI R1,0
.org 0x287A
    INC16 RP0 ; blocktris.c:2801      INC16 RP0
.org 0x287C
    LDI R1,0x00 ; blocktris.c:2802      LDI R1,0
.org 0x287F
    STXI [RP3+0],R0 ; blocktris.c:2803      STXI [RP3+0],R0
.org 0x2882
    LDXI R0,[RP3+0] ; blocktris.c:2805      LDXI R0,[RP3+0]
.org 0x2885
    LDI R1,0x00 ; blocktris.c:2806      LDI R1,0
.org 0x2888
    LDI16 RP1,0x0004 ; blocktris.c:2807      LDI16 RP1,0x0004
.org 0x288C
    CMP16 RP0,RP1 ; blocktris.c:2808      CMP16 RP0,RP1
.org 0x288E
    BGE +3 ; blocktris.c:2809      BGE +3
.org 0x2890
    JMP 0x280F ; blocktris.c:2810      JMP L_326
.org 0x2893
    LDI16 RP0,0x0000 ; blocktris.c:2813      LDI16 RP0,0x0000
.org 0x2897
    LDI R1,0x00 ; blocktris.c:2814      LDI R1,0
.org 0x289A
    STXI [RP3+0],R0 ; blocktris.c:2815      STXI [RP3+0],R0
.org 0x289D
    JMP 0x2985 ; blocktris.c:2816      JMP L_338
.org 0x28A0
    LD16 RP0,[0x851A] ; blocktris.c:2818      LD16 RP0,[c_7079]
.org 0x28A4
    PUSH16 RP0 ; blocktris.c:2819      PUSH16 RP0
.org 0x28A6
    LDI16 RP0,0x8080 ; blocktris.c:2820      LDI16 RP0,c_73686170655F79
.org 0x28AA
    LDXI R2,[RP3+1] ; blocktris.c:2821      LDXI R2,[RP3+1]
.org 0x28AD
    LDI R3,0x00 ; blocktris.c:2822      LDI R3,0
.org 0x28B0
    ADD16 RP0,RP1 ; blocktris.c:2823      ADD16 RP0,RP1
.org 0x28B2
    LDX R0,[RP0] ; blocktris.c:2824      LDX R0,[RP0]
.org 0x28B4
    LDI R1,0x00 ; blocktris.c:2825      LDI R1,0
.org 0x28B7
    MOV16 RP1,RP0 ; blocktris.c:2826      MOV16 RP1,RP0
.org 0x28B9
    POP16 RP0 ; blocktris.c:2827      POP16 RP0
.org 0x28BB
    ADD16 RP0,RP1 ; blocktris.c:2828      ADD16 RP0,RP1
.org 0x28BD
    STXI16 [RP3+6],RP0 ; blocktris.c:2829      STXI16 [RP3+6],RP0
.org 0x28C0
    LD16 RP0,[0x8518] ; blocktris.c:2830      LD16 RP0,[c_7078]
.org 0x28C4
    PUSH16 RP0 ; blocktris.c:2831      PUSH16 RP0
.org 0x28C6
    LDI16 RP0,0x8010 ; blocktris.c:2832      LDI16 RP0,c_73686170655F78
.org 0x28CA
    LDXI R2,[RP3+1] ; blocktris.c:2833      LDXI R2,[RP3+1]
.org 0x28CD
    LDI R3,0x00 ; blocktris.c:2834      LDI R3,0
.org 0x28D0
    ADD16 RP0,RP1 ; blocktris.c:2835      ADD16 RP0,RP1
.org 0x28D2
    LDX R0,[RP0] ; blocktris.c:2836      LDX R0,[RP0]
.org 0x28D4
    LDI R1,0x00 ; blocktris.c:2837      LDI R1,0
.org 0x28D7
    MOV16 RP1,RP0 ; blocktris.c:2838      MOV16 RP1,RP0
.org 0x28D9
    POP16 RP0 ; blocktris.c:2839      POP16 RP0
.org 0x28DB
    ADD16 RP0,RP1 ; blocktris.c:2840      ADD16 RP0,RP1
.org 0x28DD
    STXI16 [RP3+8],RP0 ; blocktris.c:2841      STXI16 [RP3+8],RP0
.org 0x28E0
    LDXI R0,[RP3+1] ; blocktris.c:2842      LDXI R0,[RP3+1]
.org 0x28E3
    LDI R1,0x00 ; blocktris.c:2843      LDI R1,0
.org 0x28E6
    INC16 RP0 ; blocktris.c:2844      INC16 RP0
.org 0x28E8
    LDI R1,0x00 ; blocktris.c:2845      LDI R1,0
.org 0x28EB
    STXI [RP3+1],R0 ; blocktris.c:2846      STXI [RP3+1],R0
.org 0x28EE
    LDI16 RP0,0x8402 ; blocktris.c:2847      LDI16 RP0,c_626F617264
.org 0x28F2
    PUSH16 RP0 ; blocktris.c:2848      PUSH16 RP0
.org 0x28F4
    LDI16 RP0,0x84E5 ; blocktris.c:2849      LDI16 RP0,c_726F775F62617365
.org 0x28F8
    LDXI16 RP1,[RP3+6] ; blocktris.c:2850      LDXI16 RP1,[RP3+6]
.org 0x28FB
    ADD16 RP0,RP1 ; blocktris.c:2851      ADD16 RP0,RP1
.org 0x28FD
    LDX R0,[RP0] ; blocktris.c:2852      LDX R0,[RP0]
.org 0x28FF
    LDI R1,0x00 ; blocktris.c:2853      LDI R1,0
.org 0x2902
    LDXI16 RP1,[RP3+8] ; blocktris.c:2854      LDXI16 RP1,[RP3+8]
.org 0x2905
    ADD16 RP0,RP1 ; blocktris.c:2855      ADD16 RP0,RP1
.org 0x2907
    MOV16 RP1,RP0 ; blocktris.c:2856      MOV16 RP1,RP0
.org 0x2909
    POP16 RP0 ; blocktris.c:2857      POP16 RP0
.org 0x290B
    ADD16 RP0,RP1 ; blocktris.c:2858      ADD16 RP0,RP1
.org 0x290D
    PUSH16 RP0 ; blocktris.c:2859      PUSH16 RP0
.org 0x290F
    LD R0,[0x8504] ; blocktris.c:2860      LD R0,[c_6B696E64]
.org 0x2913
    LDI R1,0x00 ; blocktris.c:2861      LDI R1,0
.org 0x2916
    INC16 RP0 ; blocktris.c:2862      INC16 RP0
.org 0x2918
    INC16 RP0 ; blocktris.c:2863      INC16 RP0
.org 0x291A
    LDI R1,0x00 ; blocktris.c:2864      LDI R1,0
.org 0x291D
    LDI R1,0x00 ; blocktris.c:2865      LDI R1,0
.org 0x2920
    POP16 RP1 ; blocktris.c:2866      POP16 RP1
.org 0x2922
    STX [RP1],R0 ; blocktris.c:2867      STX [RP1],R0
.org 0x2924
    LDI16 RP0,0x84D1 ; blocktris.c:2868      LDI16 RP0,c_726F775F636F756E74
.org 0x2928
    LDXI16 RP1,[RP3+6] ; blocktris.c:2869      LDXI16 RP1,[RP3+6]
.org 0x292B
    ADD16 RP0,RP1 ; blocktris.c:2870      ADD16 RP0,RP1
.org 0x292D
    PUSH16 RP0 ; blocktris.c:2871      PUSH16 RP0
.org 0x292F
    LDX R0,[RP0] ; blocktris.c:2872      LDX R0,[RP0]
.org 0x2931
    LDI R1,0x00 ; blocktris.c:2873      LDI R1,0
.org 0x2934
    INC16 RP0 ; blocktris.c:2874      INC16 RP0
.org 0x2936
    LDI R1,0x00 ; blocktris.c:2875      LDI R1,0
.org 0x2939
    POP16 RP1 ; blocktris.c:2876      POP16 RP1
.org 0x293B
    STX [RP1],R0 ; blocktris.c:2877      STX [RP1],R0
.org 0x293D
    LDI16 RP0,0x000A ; blocktris.c:2878      LDI16 RP0,0x000A
.org 0x2941
    LDXI16 RP1,[RP3+8] ; blocktris.c:2879      LDXI16 RP1,[RP3+8]
.org 0x2944
    ADD16 RP0,RP1 ; blocktris.c:2880      ADD16 RP0,RP1
.org 0x2946
    LDI R1,0x00 ; blocktris.c:2881      LDI R1,0
.org 0x2949
    LDI R1,0x00 ; blocktris.c:2882      LDI R1,0
.org 0x294C
    PUSH16 RP0 ; blocktris.c:2883      PUSH16 RP0
.org 0x294E
    LDI16 RP0,0x0005 ; blocktris.c:2884      LDI16 RP0,0x0005
.org 0x2952
    LDXI16 RP1,[RP3+6] ; blocktris.c:2885      LDXI16 RP1,[RP3+6]
.org 0x2955
    ADD16 RP0,RP1 ; blocktris.c:2886      ADD16 RP0,RP1
.org 0x2957
    LDI R1,0x00 ; blocktris.c:2887      LDI R1,0
.org 0x295A
    LDI R1,0x00 ; blocktris.c:2888      LDI R1,0
.org 0x295D
    PUSH16 RP0 ; blocktris.c:2889      PUSH16 RP0
.org 0x295F
    LD R0,[0x8504] ; blocktris.c:2890      LD R0,[c_6B696E64]
.org 0x2963
    LDI R1,0x00 ; blocktris.c:2891      LDI R1,0
.org 0x2966
    INC16 RP0 ; blocktris.c:2892      INC16 RP0
.org 0x2968
    INC16 RP0 ; blocktris.c:2893      INC16 RP0
.org 0x296A
    LDI R1,0x00 ; blocktris.c:2894      LDI R1,0
.org 0x296D
    LDI R1,0x00 ; blocktris.c:2895      LDI R1,0
.org 0x2970
    PUSH16 RP0 ; blocktris.c:2896      PUSH16 RP0
.org 0x2972
    CALL 0x15E1 ; blocktris.c:2897      CALL c_707574
.org 0x2975
    ADJSP +6 ; blocktris.c:2898      ADJSP +6
.org 0x2977
    LDXI R0,[RP3+0] ; blocktris.c:2901      LDXI R0,[RP3+0]
.org 0x297A
    LDI R1,0x00 ; blocktris.c:2902      LDI R1,0
.org 0x297D
    INC16 RP0 ; blocktris.c:2903      INC16 RP0
.org 0x297F
    LDI R1,0x00 ; blocktris.c:2904      LDI R1,0
.org 0x2982
    STXI [RP3+0],R0 ; blocktris.c:2905      STXI [RP3+0],R0
.org 0x2985
    LDXI R0,[RP3+0] ; blocktris.c:2907      LDXI R0,[RP3+0]
.org 0x2988
    LDI R1,0x00 ; blocktris.c:2908      LDI R1,0
.org 0x298B
    LDI16 RP1,0x0004 ; blocktris.c:2909      LDI16 RP1,0x0004
.org 0x298F
    CMP16 RP0,RP1 ; blocktris.c:2910      CMP16 RP0,RP1
.org 0x2991
    BGE +3 ; blocktris.c:2911      BGE +3
.org 0x2993
    JMP 0x28A0 ; blocktris.c:2912      JMP L_335
.org 0x2996
    LDI16 RP0,0x0000 ; blocktris.c:2915      LDI16 RP0,0x0000
.org 0x299A
    LDI R1,0x00 ; blocktris.c:2916      LDI R1,0
.org 0x299D
    STXI [RP3+3],R0 ; blocktris.c:2917      STXI [RP3+3],R0
.org 0x29A0
    LDI16 RP0,0x0013 ; blocktris.c:2918      LDI16 RP0,0x0013
.org 0x29A4
    STXI16 [RP3+4],RP0 ; blocktris.c:2919      STXI16 [RP3+4],RP0
.org 0x29A7
    JMP 0x2AF6 ; blocktris.c:2920      JMP L_344
.org 0x29AA
    LDI16 RP0,0x84D1 ; blocktris.c:2922      LDI16 RP0,c_726F775F636F756E74
.org 0x29AE
    LDXI16 RP1,[RP3+4] ; blocktris.c:2923      LDXI16 RP1,[RP3+4]
.org 0x29B1
    ADD16 RP0,RP1 ; blocktris.c:2924      ADD16 RP0,RP1
.org 0x29B3
    LDX R0,[RP0] ; blocktris.c:2925      LDX R0,[RP0]
.org 0x29B5
    LDI R1,0x00 ; blocktris.c:2926      LDI R1,0
.org 0x29B8
    LDI16 RP1,0x000A ; blocktris.c:2927      LDI16 RP1,0x000A
.org 0x29BC
    CMP16 RP0,RP1 ; blocktris.c:2928      CMP16 RP0,RP1
.org 0x29BE
    BEQ +3 ; blocktris.c:2929      BEQ +3
.org 0x29C0
    JMP 0x2AEE ; blocktris.c:2930      JMP L_346
.org 0x29C3
    LDXI R0,[RP3+3] ; blocktris.c:2931      LDXI R0,[RP3+3]
.org 0x29C6
    LDI R1,0x00 ; blocktris.c:2932      LDI R1,0
.org 0x29C9
    INC16 RP0 ; blocktris.c:2933      INC16 RP0
.org 0x29CB
    LDI R1,0x00 ; blocktris.c:2934      LDI R1,0
.org 0x29CE
    STXI [RP3+3],R0 ; blocktris.c:2935      STXI [RP3+3],R0
.org 0x29D1
    LDXI16 RP0,[RP3+4] ; blocktris.c:2936      LDXI16 RP0,[RP3+4]
.org 0x29D4
    STXI16 [RP3+6],RP0 ; blocktris.c:2937      STXI16 [RP3+6],RP0
.org 0x29D7
    JMP 0x2A8C ; blocktris.c:2938      JMP L_353
.org 0x29DA
    LDI16 RP0,0x84D1 ; blocktris.c:2940      LDI16 RP0,c_726F775F636F756E74
.org 0x29DE
    LDXI16 RP1,[RP3+6] ; blocktris.c:2941      LDXI16 RP1,[RP3+6]
.org 0x29E1
    ADD16 RP0,RP1 ; blocktris.c:2942      ADD16 RP0,RP1
.org 0x29E3
    PUSH16 RP0 ; blocktris.c:2943      PUSH16 RP0
.org 0x29E5
    LDI16 RP0,0x84D1 ; blocktris.c:2944      LDI16 RP0,c_726F775F636F756E74
.org 0x29E9
    PUSH16 RP0 ; blocktris.c:2945      PUSH16 RP0
.org 0x29EB
    LDXI16 RP0,[RP3+6] ; blocktris.c:2946      LDXI16 RP0,[RP3+6]
.org 0x29EE
    DEC16 RP0 ; blocktris.c:2947      DEC16 RP0
.org 0x29F0
    MOV16 RP1,RP0 ; blocktris.c:2948      MOV16 RP1,RP0
.org 0x29F2
    POP16 RP0 ; blocktris.c:2949      POP16 RP0
.org 0x29F4
    ADD16 RP0,RP1 ; blocktris.c:2950      ADD16 RP0,RP1
.org 0x29F6
    LDX R0,[RP0] ; blocktris.c:2951      LDX R0,[RP0]
.org 0x29F8
    LDI R1,0x00 ; blocktris.c:2952      LDI R1,0
.org 0x29FB
    LDI R1,0x00 ; blocktris.c:2953      LDI R1,0
.org 0x29FE
    POP16 RP1 ; blocktris.c:2954      POP16 RP1
.org 0x2A00
    STX [RP1],R0 ; blocktris.c:2955      STX [RP1],R0
.org 0x2A02
    LDI16 RP0,0x0000 ; blocktris.c:2956      LDI16 RP0,0x0000
.org 0x2A06
    LDI R1,0x00 ; blocktris.c:2957      LDI R1,0
.org 0x2A09
    STXI [RP3+2],R0 ; blocktris.c:2958      STXI [RP3+2],R0
.org 0x2A0C
    JR +104 ; blocktris.c:2959      JR L_359
.org 0x2A0E
    LDI16 RP0,0x8402 ; blocktris.c:2961      LDI16 RP0,c_626F617264
.org 0x2A12
    PUSH16 RP0 ; blocktris.c:2962      PUSH16 RP0
.org 0x2A14
    LDI16 RP0,0x84E5 ; blocktris.c:2963      LDI16 RP0,c_726F775F62617365
.org 0x2A18
    LDXI16 RP1,[RP3+6] ; blocktris.c:2964      LDXI16 RP1,[RP3+6]
.org 0x2A1B
    ADD16 RP0,RP1 ; blocktris.c:2965      ADD16 RP0,RP1
.org 0x2A1D
    LDX R0,[RP0] ; blocktris.c:2966      LDX R0,[RP0]
.org 0x2A1F
    LDI R1,0x00 ; blocktris.c:2967      LDI R1,0
.org 0x2A22
    LDXI R2,[RP3+2] ; blocktris.c:2968      LDXI R2,[RP3+2]
.org 0x2A25
    LDI R3,0x00 ; blocktris.c:2969      LDI R3,0
.org 0x2A28
    ADD16 RP0,RP1 ; blocktris.c:2970      ADD16 RP0,RP1
.org 0x2A2A
    MOV16 RP1,RP0 ; blocktris.c:2971      MOV16 RP1,RP0
.org 0x2A2C
    POP16 RP0 ; blocktris.c:2972      POP16 RP0
.org 0x2A2E
    ADD16 RP0,RP1 ; blocktris.c:2973      ADD16 RP0,RP1
.org 0x2A30
    PUSH16 RP0 ; blocktris.c:2974      PUSH16 RP0
.org 0x2A32
    LDI16 RP0,0x8402 ; blocktris.c:2975      LDI16 RP0,c_626F617264
.org 0x2A36
    PUSH16 RP0 ; blocktris.c:2976      PUSH16 RP0
.org 0x2A38
    LDI16 RP0,0x84E5 ; blocktris.c:2977      LDI16 RP0,c_726F775F62617365
.org 0x2A3C
    PUSH16 RP0 ; blocktris.c:2978      PUSH16 RP0
.org 0x2A3E
    LDXI16 RP0,[RP3+6] ; blocktris.c:2979      LDXI16 RP0,[RP3+6]
.org 0x2A41
    DEC16 RP0 ; blocktris.c:2980      DEC16 RP0
.org 0x2A43
    MOV16 RP1,RP0 ; blocktris.c:2981      MOV16 RP1,RP0
.org 0x2A45
    POP16 RP0 ; blocktris.c:2982      POP16 RP0
.org 0x2A47
    ADD16 RP0,RP1 ; blocktris.c:2983      ADD16 RP0,RP1
.org 0x2A49
    LDX R0,[RP0] ; blocktris.c:2984      LDX R0,[RP0]
.org 0x2A4B
    LDI R1,0x00 ; blocktris.c:2985      LDI R1,0
.org 0x2A4E
    LDXI R2,[RP3+2] ; blocktris.c:2986      LDXI R2,[RP3+2]
.org 0x2A51
    LDI R3,0x00 ; blocktris.c:2987      LDI R3,0
.org 0x2A54
    ADD16 RP0,RP1 ; blocktris.c:2988      ADD16 RP0,RP1
.org 0x2A56
    MOV16 RP1,RP0 ; blocktris.c:2989      MOV16 RP1,RP0
.org 0x2A58
    POP16 RP0 ; blocktris.c:2990      POP16 RP0
.org 0x2A5A
    ADD16 RP0,RP1 ; blocktris.c:2991      ADD16 RP0,RP1
.org 0x2A5C
    LDX R0,[RP0] ; blocktris.c:2992      LDX R0,[RP0]
.org 0x2A5E
    LDI R1,0x00 ; blocktris.c:2993      LDI R1,0
.org 0x2A61
    LDI R1,0x00 ; blocktris.c:2994      LDI R1,0
.org 0x2A64
    POP16 RP1 ; blocktris.c:2995      POP16 RP1
.org 0x2A66
    STX [RP1],R0 ; blocktris.c:2996      STX [RP1],R0
.org 0x2A68
    LDXI R0,[RP3+2] ; blocktris.c:2998      LDXI R0,[RP3+2]
.org 0x2A6B
    LDI R1,0x00 ; blocktris.c:2999      LDI R1,0
.org 0x2A6E
    INC16 RP0 ; blocktris.c:3000      INC16 RP0
.org 0x2A70
    LDI R1,0x00 ; blocktris.c:3001      LDI R1,0
.org 0x2A73
    STXI [RP3+2],R0 ; blocktris.c:3002      STXI [RP3+2],R0
.org 0x2A76
    LDXI R0,[RP3+2] ; blocktris.c:3004      LDXI R0,[RP3+2]
.org 0x2A79
    LDI R1,0x00 ; blocktris.c:3005      LDI R1,0
.org 0x2A7C
    LDI16 RP1,0x000A ; blocktris.c:3006      LDI16 RP1,0x000A
.org 0x2A80
    CMP16 RP0,RP1 ; blocktris.c:3007      CMP16 RP0,RP1
.org 0x2A82
    BLT -118 ; blocktris.c:3008      BLT L_356
.org 0x2A84
    LDXI16 RP0,[RP3+6] ; blocktris.c:3014      LDXI16 RP0,[RP3+6]
.org 0x2A87
    DEC16 RP0 ; blocktris.c:3015      DEC16 RP0
.org 0x2A89
    STXI16 [RP3+6],RP0 ; blocktris.c:3016      STXI16 [RP3+6],RP0
.org 0x2A8C
    LDXI16 RP0,[RP3+6] ; blocktris.c:3018      LDXI16 RP0,[RP3+6]
.org 0x2A8F
    LDI16 RP1,0x0000 ; blocktris.c:3019      LDI16 RP1,0x0000
.org 0x2A93
    CMP16 RP0,RP1 ; blocktris.c:3020      CMP16 RP0,RP1
.org 0x2A95
    BLE +3 ; blocktris.c:3021      BLE +3
.org 0x2A97
    JMP 0x29DA ; blocktris.c:3022      JMP L_350
.org 0x2A9A
    LDI16 RP0,0x84D1 ; blocktris.c:3025      LDI16 RP0,c_726F775F636F756E74
.org 0x2A9E
    PUSH16 RP0 ; blocktris.c:3026      PUSH16 RP0
.org 0x2AA0
    LDI16 RP0,0x0000 ; blocktris.c:3027      LDI16 RP0,0x0000
.org 0x2AA4
    LDI R1,0x00 ; blocktris.c:3028      LDI R1,0
.org 0x2AA7
    POP16 RP1 ; blocktris.c:3029      POP16 RP1
.org 0x2AA9
    STX [RP1],R0 ; blocktris.c:3030      STX [RP1],R0
.org 0x2AAB
    LDI16 RP0,0x0000 ; blocktris.c:3031      LDI16 RP0,0x0000
.org 0x2AAF
    LDI R1,0x00 ; blocktris.c:3032      LDI R1,0
.org 0x2AB2
    STXI [RP3+2],R0 ; blocktris.c:3033      STXI [RP3+2],R0
.org 0x2AB5
    JR +39 ; blocktris.c:3034      JR L_364
.org 0x2AB7
    LDI16 RP0,0x8402 ; blocktris.c:3036      LDI16 RP0,c_626F617264
.org 0x2ABB
    LDXI R2,[RP3+2] ; blocktris.c:3037      LDXI R2,[RP3+2]
.org 0x2ABE
    LDI R3,0x00 ; blocktris.c:3038      LDI R3,0
.org 0x2AC1
    ADD16 RP0,RP1 ; blocktris.c:3039      ADD16 RP0,RP1
.org 0x2AC3
    PUSH16 RP0 ; blocktris.c:3040      PUSH16 RP0
.org 0x2AC5
    LDI16 RP0,0x0000 ; blocktris.c:3041      LDI16 RP0,0x0000
.org 0x2AC9
    LDI R1,0x00 ; blocktris.c:3042      LDI R1,0
.org 0x2ACC
    POP16 RP1 ; blocktris.c:3043      POP16 RP1
.org 0x2ACE
    STX [RP1],R0 ; blocktris.c:3044      STX [RP1],R0
.org 0x2AD0
    LDXI R0,[RP3+2] ; blocktris.c:3046      LDXI R0,[RP3+2]
.org 0x2AD3
    LDI R1,0x00 ; blocktris.c:3047      LDI R1,0
.org 0x2AD6
    INC16 RP0 ; blocktris.c:3048      INC16 RP0
.org 0x2AD8
    LDI R1,0x00 ; blocktris.c:3049      LDI R1,0
.org 0x2ADB
    STXI [RP3+2],R0 ; blocktris.c:3050      STXI [RP3+2],R0
.org 0x2ADE
    LDXI R0,[RP3+2] ; blocktris.c:3052      LDXI R0,[RP3+2]
.org 0x2AE1
    LDI R1,0x00 ; blocktris.c:3053      LDI R1,0
.org 0x2AE4
    LDI16 RP1,0x000A ; blocktris.c:3054      LDI16 RP1,0x000A
.org 0x2AE8
    CMP16 RP0,RP1 ; blocktris.c:3055      CMP16 RP0,RP1
.org 0x2AEA
    BLT -53 ; blocktris.c:3056      BLT L_361
.org 0x2AEC
    JR +8 ; blocktris.c:3061      JR L_347
.org 0x2AEE
    LDXI16 RP0,[RP3+4] ; blocktris.c:3063      LDXI16 RP0,[RP3+4]
.org 0x2AF1
    DEC16 RP0 ; blocktris.c:3064      DEC16 RP0
.org 0x2AF3
    STXI16 [RP3+4],RP0 ; blocktris.c:3065      STXI16 [RP3+4],RP0
.org 0x2AF6
    LDXI16 RP0,[RP3+4] ; blocktris.c:3070      LDXI16 RP0,[RP3+4]
.org 0x2AF9
    LDI16 RP1,0x0000 ; blocktris.c:3071      LDI16 RP1,0x0000
.org 0x2AFD
    CMP16 RP0,RP1 ; blocktris.c:3072      CMP16 RP0,RP1
.org 0x2AFF
    BLT +3 ; blocktris.c:3073      BLT +3
.org 0x2B01
    JMP 0x29AA ; blocktris.c:3074      JMP L_341
.org 0x2B04
    LDXI R0,[RP3+3] ; blocktris.c:3077      LDXI R0,[RP3+3]
.org 0x2B07
    LDI R1,0x00 ; blocktris.c:3078      LDI R1,0
.org 0x2B0A
    OR R0,R1 ; blocktris.c:3079      OR R0,R1
.org 0x2B0C
    BNE +3 ; blocktris.c:3080      BNE +3
.org 0x2B0E
    JMP 0x2C08 ; blocktris.c:3081      JMP L_365
.org 0x2B11
    LDI16 RP0,0x0001 ; blocktris.c:3082      LDI16 RP0,0x0001
.org 0x2B15
    LDI R1,0x00 ; blocktris.c:3083      LDI R1,0
.org 0x2B18
    ST [0x8502],R0 ; blocktris.c:3084      ST [c_64697274795F626F617264+0],R0
.org 0x2B1C
    LD16 RP0,[0x8514] ; blocktris.c:3085      LD16 RP0,[c_6C696E6573]
.org 0x2B20
    LDXI R2,[RP3+3] ; blocktris.c:3086      LDXI R2,[RP3+3]
.org 0x2B23
    LDI R3,0x00 ; blocktris.c:3087      LDI R3,0
.org 0x2B26
    ADD16 RP0,RP1 ; blocktris.c:3088      ADD16 RP0,RP1
.org 0x2B28
    ST16 [0x8514],RP0 ; blocktris.c:3089      ST16 [c_6C696E6573+0],RP0
.org 0x2B2C
    LDXI R0,[RP3+3] ; blocktris.c:3090      LDXI R0,[RP3+3]
.org 0x2B2F
    LDI R1,0x00 ; blocktris.c:3091      LDI R1,0
.org 0x2B32
    LDI16 RP1,0x0001 ; blocktris.c:3092      LDI16 RP1,0x0001
.org 0x2B36
    CMP16 RP0,RP1 ; blocktris.c:3093      CMP16 RP0,RP1
.org 0x2B38
    BNE +23 ; blocktris.c:3094      BNE L_368
.org 0x2B3A
    LDI16 RP0,0x0028 ; blocktris.c:3096      LDI16 RP0,0x0028
.org 0x2B3E
    LD R2,[0x8509] ; blocktris.c:3097      LD R2,[c_6C6576656C]
.org 0x2B42
    LDI R3,0x00 ; blocktris.c:3098      LDI R3,0
.org 0x2B45
    CALL 0x394B ; blocktris.c:3099      CALL __mul
.org 0x2B48
    PUSH16 RP0 ; blocktris.c:3100      PUSH16 RP0
.org 0x2B4A
    CALL 0x268E ; blocktris.c:3101      CALL c_6164645F73636F7265
.org 0x2B4D
    ADJSP +2 ; blocktris.c:3102      ADJSP +2
.org 0x2B4F
    JR +95 ; blocktris.c:3103      JR L_369
.org 0x2B51
    LDXI R0,[RP3+3] ; blocktris.c:3105      LDXI R0,[RP3+3]
.org 0x2B54
    LDI R1,0x00 ; blocktris.c:3106      LDI R1,0
.org 0x2B57
    LDI16 RP1,0x0002 ; blocktris.c:3107      LDI16 RP1,0x0002
.org 0x2B5B
    CMP16 RP0,RP1 ; blocktris.c:3108      CMP16 RP0,RP1
.org 0x2B5D
    BNE +23 ; blocktris.c:3109      BNE L_370
.org 0x2B5F
    LDI16 RP0,0x0064 ; blocktris.c:3111      LDI16 RP0,0x0064
.org 0x2B63
    LD R2,[0x8509] ; blocktris.c:3112      LD R2,[c_6C6576656C]
.org 0x2B67
    LDI R3,0x00 ; blocktris.c:3113      LDI R3,0
.org 0x2B6A
    CALL 0x394B ; blocktris.c:3114      CALL __mul
.org 0x2B6D
    PUSH16 RP0 ; blocktris.c:3115      PUSH16 RP0
.org 0x2B6F
    CALL 0x268E ; blocktris.c:3116      CALL c_6164645F73636F7265
.org 0x2B72
    ADJSP +2 ; blocktris.c:3117      ADJSP +2
.org 0x2B74
    JR +58 ; blocktris.c:3118      JR L_371
.org 0x2B76
    LDXI R0,[RP3+3] ; blocktris.c:3120      LDXI R0,[RP3+3]
.org 0x2B79
    LDI R1,0x00 ; blocktris.c:3121      LDI R1,0
.org 0x2B7C
    LDI16 RP1,0x0003 ; blocktris.c:3122      LDI16 RP1,0x0003
.org 0x2B80
    CMP16 RP0,RP1 ; blocktris.c:3123      CMP16 RP0,RP1
.org 0x2B82
    BNE +23 ; blocktris.c:3124      BNE L_372
.org 0x2B84
    LDI16 RP0,0x012C ; blocktris.c:3126      LDI16 RP0,0x012C
.org 0x2B88
    LD R2,[0x8509] ; blocktris.c:3127      LD R2,[c_6C6576656C]
.org 0x2B8C
    LDI R3,0x00 ; blocktris.c:3128      LDI R3,0
.org 0x2B8F
    CALL 0x394B ; blocktris.c:3129      CALL __mul
.org 0x2B92
    PUSH16 RP0 ; blocktris.c:3130      PUSH16 RP0
.org 0x2B94
    CALL 0x268E ; blocktris.c:3131      CALL c_6164645F73636F7265
.org 0x2B97
    ADJSP +2 ; blocktris.c:3132      ADJSP +2
.org 0x2B99
    JR +21 ; blocktris.c:3133      JR L_373
.org 0x2B9B
    LDI16 RP0,0x04B0 ; blocktris.c:3135      LDI16 RP0,0x04B0
.org 0x2B9F
    LD R2,[0x8509] ; blocktris.c:3136      LD R2,[c_6C6576656C]
.org 0x2BA3
    LDI R3,0x00 ; blocktris.c:3137      LDI R3,0
.org 0x2BA6
    CALL 0x394B ; blocktris.c:3138      CALL __mul
.org 0x2BA9
    PUSH16 RP0 ; blocktris.c:3139      PUSH16 RP0
.org 0x2BAB
    CALL 0x268E ; blocktris.c:3140      CALL c_6164645F73636F7265
.org 0x2BAE
    ADJSP +2 ; blocktris.c:3141      ADJSP +2
.org 0x2BB0
    LD R0,[0x8509] ; blocktris.c:3145      LD R0,[c_6C6576656C]
.org 0x2BB4
    LDI R1,0x00 ; blocktris.c:3146      LDI R1,0
.org 0x2BB7
    LDI16 RP1,0x0014 ; blocktris.c:3147      LDI16 RP1,0x0014
.org 0x2BBB
    CMP16 RP0,RP1 ; blocktris.c:3148      CMP16 RP0,RP1
.org 0x2BBD
    BGE +57 ; blocktris.c:3149      BGE L_374
.org 0x2BBF
    LD16 RP0,[0x8514] ; blocktris.c:3151      LD16 RP0,[c_6C696E6573]
.org 0x2BC3
    LDI16 RP1,0x000A ; blocktris.c:3152      LDI16 RP1,0x000A
.org 0x2BC7
    CALL 0x3985 ; blocktris.c:3153      CALL __udiv
.org 0x2BCA
    INC16 RP0 ; blocktris.c:3154      INC16 RP0
.org 0x2BCC
    LDI16 RP1,0x0014 ; blocktris.c:3155      LDI16 RP1,0x0014
.org 0x2BD0
    CMP16 RP0,RP1 ; blocktris.c:3156      CMP16 RP0,RP1
.org 0x2BD2
    BLS +13 ; blocktris.c:3157      BLS L_377
.org 0x2BD4
    LDI16 RP0,0x0014 ; blocktris.c:3159      LDI16 RP0,0x0014
.org 0x2BD8
    LDI R1,0x00 ; blocktris.c:3160      LDI R1,0
.org 0x2BDB
    ST [0x8509],R0 ; blocktris.c:3161      ST [c_6C6576656C+0],R0
.org 0x2BDF
    JR +23 ; blocktris.c:3162      JR L_378
.org 0x2BE1
    LD16 RP0,[0x8514] ; blocktris.c:3164      LD16 RP0,[c_6C696E6573]
.org 0x2BE5
    LDI16 RP1,0x000A ; blocktris.c:3165      LDI16 RP1,0x000A
.org 0x2BE9
    CALL 0x3985 ; blocktris.c:3166      CALL __udiv
.org 0x2BEC
    INC16 RP0 ; blocktris.c:3167      INC16 RP0
.org 0x2BEE
    LDI R1,0x00 ; blocktris.c:3168      LDI R1,0
.org 0x2BF1
    LDI R1,0x00 ; blocktris.c:3169      LDI R1,0
.org 0x2BF4
    ST [0x8509],R0 ; blocktris.c:3170      ST [c_6C6576656C+0],R0
.org 0x2BF8
    LDI16 RP0,0x0003 ; blocktris.c:3174      LDI16 RP0,0x0003
.org 0x2BFC
    LDI R1,0x00 ; blocktris.c:3175      LDI R1,0
.org 0x2BFF
    PUSH16 RP0 ; blocktris.c:3176      PUSH16 RP0
.org 0x2C01
    CALL 0x1AAF ; blocktris.c:3177      CALL c_656666656374
.org 0x2C04
    ADJSP +2 ; blocktris.c:3178      ADJSP +2
.org 0x2C06
    JR +14 ; blocktris.c:3180      JR L_366
.org 0x2C08
    LDI16 RP0,0x0002 ; blocktris.c:3182      LDI16 RP0,0x0002
.org 0x2C0C
    LDI R1,0x00 ; blocktris.c:3183      LDI R1,0
.org 0x2C0F
    PUSH16 RP0 ; blocktris.c:3184      PUSH16 RP0
.org 0x2C11
    CALL 0x1AAF ; blocktris.c:3185      CALL c_656666656374
.org 0x2C14
    ADJSP +2 ; blocktris.c:3186      ADJSP +2
.org 0x2C16
    CALL 0x2058 ; blocktris.c:3188      CALL c_687564
.org 0x2C19
    CALL 0x25B3 ; blocktris.c:3189      CALL c_737061776E
.org 0x2C1C
    LDI16 RP0,0x0000 ; blocktris.c:3191      LDI16 RP0,0
.org 0x2C20
    LDI16 RP1,0x000C ; blocktris.c:3193      LDI16 RP1,12
.org 0x2C24
    ADD16 RP3,RP1 ; blocktris.c:3194      ADD16 RP3,RP1
.org 0x2C26
    RET ; blocktris.c:3195      RET
.org 0x2C27
    LDI16 RP1,0x000C ; blocktris.c:3199      LDI16 RP1,12
.org 0x2C2B
    SUB16 RP3,RP1 ; blocktris.c:3200      SUB16 RP3,RP1
.org 0x2C2D
    LDI16 RP1,0xA000 ; blocktris.c:3201      LDI16 RP1,0xA000
.org 0x2C31
    CMP16 RP3,RP1 ; blocktris.c:3202      CMP16 RP3,RP1
.org 0x2C33
    BHS +3 ; blocktris.c:3203      BHS +3
.org 0x2C35
    JMP 0x3948 ; blocktris.c:3204      JMP __frame_fault
.org 0x2C38
    LD16 RP0,[0x8518] ; blocktris.c:3206      LD16 RP0,[c_7078]
.org 0x2C3C
    PUSH16 RP0 ; blocktris.c:3207      PUSH16 RP0
.org 0x2C3E
    LD16 RP0,[0x851A] ; blocktris.c:3208      LD16 RP0,[c_7079]
.org 0x2C42
    INC16 RP0 ; blocktris.c:3209      INC16 RP0
.org 0x2C44
    PUSH16 RP0 ; blocktris.c:3210      PUSH16 RP0
.org 0x2C46
    LD R0,[0x8505] ; blocktris.c:3211      LD R0,[c_726F74]
.org 0x2C4A
    LDI R1,0x00 ; blocktris.c:3212      LDI R1,0
.org 0x2C4D
    LDI R1,0x00 ; blocktris.c:3213      LDI R1,0
.org 0x2C50
    PUSH16 RP0 ; blocktris.c:3214      PUSH16 RP0
.org 0x2C52
    CALL 0x1ED8 ; blocktris.c:3215      CALL c_66697473
.org 0x2C55
    ADJSP +6 ; blocktris.c:3216      ADJSP +6
.org 0x2C57
    OR R0,R1 ; blocktris.c:3217      OR R0,R1
.org 0x2C59
    BEQ +23 ; blocktris.c:3218      BEQ L_382
.org 0x2C5B
    LD16 RP0,[0x851A] ; blocktris.c:3220      LD16 RP0,[c_7079]
.org 0x2C5F
    INC16 RP0 ; blocktris.c:3221      INC16 RP0
.org 0x2C61
    ST16 [0x851A],RP0 ; blocktris.c:3222      ST16 [c_7079+0],RP0
.org 0x2C65
    LDI16 RP0,0x0001 ; blocktris.c:3223      LDI16 RP0,0x0001
.org 0x2C69
    LDI R1,0x00 ; blocktris.c:3224      LDI R1,0
.org 0x2C6C
    ST [0x8503],R0 ; blocktris.c:3225      ST [c_6368616E676564+0],R0
.org 0x2C70
    JR +3 ; blocktris.c:3227      JR L_383
.org 0x2C72
    CALL 0x26F2 ; blocktris.c:3229      CALL c_6C6F636B
.org 0x2C75
    LDI16 RP0,0x0000 ; blocktris.c:3232      LDI16 RP0,0
.org 0x2C79
    LDI16 RP1,0x000C ; blocktris.c:3234      LDI16 RP1,12
.org 0x2C7D
    ADD16 RP3,RP1 ; blocktris.c:3235      ADD16 RP3,RP1
.org 0x2C7F
    RET ; blocktris.c:3236      RET
.org 0x2C80
    LDI16 RP1,0x000C ; blocktris.c:3240      LDI16 RP1,12
.org 0x2C84
    SUB16 RP3,RP1 ; blocktris.c:3241      SUB16 RP3,RP1
.org 0x2C86
    LDI16 RP1,0xA000 ; blocktris.c:3242      LDI16 RP1,0xA000
.org 0x2C8A
    CMP16 RP3,RP1 ; blocktris.c:3243      CMP16 RP3,RP1
.org 0x2C8C
    BHS +3 ; blocktris.c:3244      BHS +3
.org 0x2C8E
    JMP 0x3948 ; blocktris.c:3245      JMP __frame_fault
.org 0x2C91
    LD R0,[0x8505] ; blocktris.c:3248      LD R0,[c_726F74]
.org 0x2C95
    LDI R1,0x00 ; blocktris.c:3249      LDI R1,0
.org 0x2C98
    INC16 RP0 ; blocktris.c:3250      INC16 RP0
.org 0x2C9A
    ANDI R0,0x03 ; blocktris.c:3251      ANDI R0,3
.org 0x2C9D
    LDI R1,0x00 ; blocktris.c:3252      LDI R1,0
.org 0x2CA0
    LDI R1,0x00 ; blocktris.c:3253      LDI R1,0
.org 0x2CA3
    LDI R1,0x00 ; blocktris.c:3254      LDI R1,0
.org 0x2CA6
    STXI [RP3+0],R0 ; blocktris.c:3255      STXI [RP3+0],R0
.org 0x2CA9
    LD16 RP0,[0x8518] ; blocktris.c:3256      LD16 RP0,[c_7078]
.org 0x2CAD
    PUSH16 RP0 ; blocktris.c:3257      PUSH16 RP0
.org 0x2CAF
    LD16 RP0,[0x851A] ; blocktris.c:3258      LD16 RP0,[c_7079]
.org 0x2CB3
    PUSH16 RP0 ; blocktris.c:3259      PUSH16 RP0
.org 0x2CB5
    LDXI R0,[RP3+0] ; blocktris.c:3260      LDXI R0,[RP3+0]
.org 0x2CB8
    LDI R1,0x00 ; blocktris.c:3261      LDI R1,0
.org 0x2CBB
    LDI R1,0x00 ; blocktris.c:3262      LDI R1,0
.org 0x2CBE
    PUSH16 RP0 ; blocktris.c:3263      PUSH16 RP0
.org 0x2CC0
    CALL 0x1ED8 ; blocktris.c:3264      CALL c_66697473
.org 0x2CC3
    ADJSP +6 ; blocktris.c:3265      ADJSP +6
.org 0x2CC5
    OR R0,R1 ; blocktris.c:3266      OR R0,R1
.org 0x2CC7
    BEQ +16 ; blocktris.c:3267      BEQ L_389
.org 0x2CC9
    LDXI R0,[RP3+0] ; blocktris.c:3269      LDXI R0,[RP3+0]
.org 0x2CCC
    LDI R1,0x00 ; blocktris.c:3270      LDI R1,0
.org 0x2CCF
    LDI R1,0x00 ; blocktris.c:3271      LDI R1,0
.org 0x2CD2
    ST [0x8505],R0 ; blocktris.c:3272      ST [c_726F74+0],R0
.org 0x2CD6
    JMP 0x2DD5 ; blocktris.c:3273      JMP L_390
.org 0x2CD9
    LD16 RP0,[0x8518] ; blocktris.c:3275      LD16 RP0,[c_7078]
.org 0x2CDD
    DEC16 RP0 ; blocktris.c:3276      DEC16 RP0
.org 0x2CDF
    PUSH16 RP0 ; blocktris.c:3277      PUSH16 RP0
.org 0x2CE1
    LD16 RP0,[0x851A] ; blocktris.c:3278      LD16 RP0,[c_7079]
.org 0x2CE5
    PUSH16 RP0 ; blocktris.c:3279      PUSH16 RP0
.org 0x2CE7
    LDXI R0,[RP3+0] ; blocktris.c:3280      LDXI R0,[RP3+0]
.org 0x2CEA
    LDI R1,0x00 ; blocktris.c:3281      LDI R1,0
.org 0x2CED
    LDI R1,0x00 ; blocktris.c:3282      LDI R1,0
.org 0x2CF0
    PUSH16 RP0 ; blocktris.c:3283      PUSH16 RP0
.org 0x2CF2
    CALL 0x1ED8 ; blocktris.c:3284      CALL c_66697473
.org 0x2CF5
    ADJSP +6 ; blocktris.c:3285      ADJSP +6
.org 0x2CF7
    OR R0,R1 ; blocktris.c:3286      OR R0,R1
.org 0x2CF9
    BEQ +26 ; blocktris.c:3287      BEQ L_391
.org 0x2CFB
    LD16 RP0,[0x8518] ; blocktris.c:3289      LD16 RP0,[c_7078]
.org 0x2CFF
    DEC16 RP0 ; blocktris.c:3290      DEC16 RP0
.org 0x2D01
    ST16 [0x8518],RP0 ; blocktris.c:3291      ST16 [c_7078+0],RP0
.org 0x2D05
    LDXI R0,[RP3+0] ; blocktris.c:3292      LDXI R0,[RP3+0]
.org 0x2D08
    LDI R1,0x00 ; blocktris.c:3293      LDI R1,0
.org 0x2D0B
    LDI R1,0x00 ; blocktris.c:3294      LDI R1,0
.org 0x2D0E
    ST [0x8505],R0 ; blocktris.c:3295      ST [c_726F74+0],R0
.org 0x2D12
    JMP 0x2DD5 ; blocktris.c:3297      JMP L_392
.org 0x2D15
    LD16 RP0,[0x8518] ; blocktris.c:3299      LD16 RP0,[c_7078]
.org 0x2D19
    INC16 RP0 ; blocktris.c:3300      INC16 RP0
.org 0x2D1B
    PUSH16 RP0 ; blocktris.c:3301      PUSH16 RP0
.org 0x2D1D
    LD16 RP0,[0x851A] ; blocktris.c:3302      LD16 RP0,[c_7079]
.org 0x2D21
    PUSH16 RP0 ; blocktris.c:3303      PUSH16 RP0
.org 0x2D23
    LDXI R0,[RP3+0] ; blocktris.c:3304      LDXI R0,[RP3+0]
.org 0x2D26
    LDI R1,0x00 ; blocktris.c:3305      LDI R1,0
.org 0x2D29
    LDI R1,0x00 ; blocktris.c:3306      LDI R1,0
.org 0x2D2C
    PUSH16 RP0 ; blocktris.c:3307      PUSH16 RP0
.org 0x2D2E
    CALL 0x1ED8 ; blocktris.c:3308      CALL c_66697473
.org 0x2D31
    ADJSP +6 ; blocktris.c:3309      ADJSP +6
.org 0x2D33
    OR R0,R1 ; blocktris.c:3310      OR R0,R1
.org 0x2D35
    BEQ +26 ; blocktris.c:3311      BEQ L_394
.org 0x2D37
    LD16 RP0,[0x8518] ; blocktris.c:3313      LD16 RP0,[c_7078]
.org 0x2D3B
    INC16 RP0 ; blocktris.c:3314      INC16 RP0
.org 0x2D3D
    ST16 [0x8518],RP0 ; blocktris.c:3315      ST16 [c_7078+0],RP0
.org 0x2D41
    LDXI R0,[RP3+0] ; blocktris.c:3316      LDXI R0,[RP3+0]
.org 0x2D44
    LDI R1,0x00 ; blocktris.c:3317      LDI R1,0
.org 0x2D47
    LDI R1,0x00 ; blocktris.c:3318      LDI R1,0
.org 0x2D4A
    ST [0x8505],R0 ; blocktris.c:3319      ST [c_726F74+0],R0
.org 0x2D4E
    JMP 0x2DD5 ; blocktris.c:3321      JMP L_395
.org 0x2D51
    LD16 RP0,[0x8518] ; blocktris.c:3323      LD16 RP0,[c_7078]
.org 0x2D55
    DEC16 RP0 ; blocktris.c:3324      DEC16 RP0
.org 0x2D57
    DEC16 RP0 ; blocktris.c:3325      DEC16 RP0
.org 0x2D59
    PUSH16 RP0 ; blocktris.c:3326      PUSH16 RP0
.org 0x2D5B
    LD16 RP0,[0x851A] ; blocktris.c:3327      LD16 RP0,[c_7079]
.org 0x2D5F
    PUSH16 RP0 ; blocktris.c:3328      PUSH16 RP0
.org 0x2D61
    LDXI R0,[RP3+0] ; blocktris.c:3329      LDXI R0,[RP3+0]
.org 0x2D64
    LDI R1,0x00 ; blocktris.c:3330      LDI R1,0
.org 0x2D67
    LDI R1,0x00 ; blocktris.c:3331      LDI R1,0
.org 0x2D6A
    PUSH16 RP0 ; blocktris.c:3332      PUSH16 RP0
.org 0x2D6C
    CALL 0x1ED8 ; blocktris.c:3333      CALL c_66697473
.org 0x2D6F
    ADJSP +6 ; blocktris.c:3334      ADJSP +6
.org 0x2D71
    OR R0,R1 ; blocktris.c:3335      OR R0,R1
.org 0x2D73
    BEQ +27 ; blocktris.c:3336      BEQ L_397
.org 0x2D75
    LD16 RP0,[0x8518] ; blocktris.c:3338      LD16 RP0,[c_7078]
.org 0x2D79
    DEC16 RP0 ; blocktris.c:3339      DEC16 RP0
.org 0x2D7B
    DEC16 RP0 ; blocktris.c:3340      DEC16 RP0
.org 0x2D7D
    ST16 [0x8518],RP0 ; blocktris.c:3341      ST16 [c_7078+0],RP0
.org 0x2D81
    LDXI R0,[RP3+0] ; blocktris.c:3342      LDXI R0,[RP3+0]
.org 0x2D84
    LDI R1,0x00 ; blocktris.c:3343      LDI R1,0
.org 0x2D87
    LDI R1,0x00 ; blocktris.c:3344      LDI R1,0
.org 0x2D8A
    ST [0x8505],R0 ; blocktris.c:3345      ST [c_726F74+0],R0
.org 0x2D8E
    JR +69 ; blocktris.c:3347      JR L_398
.org 0x2D90
    LD16 RP0,[0x8518] ; blocktris.c:3349      LD16 RP0,[c_7078]
.org 0x2D94
    INC16 RP0 ; blocktris.c:3350      INC16 RP0
.org 0x2D96
    INC16 RP0 ; blocktris.c:3351      INC16 RP0
.org 0x2D98
    PUSH16 RP0 ; blocktris.c:3352      PUSH16 RP0
.org 0x2D9A
    LD16 RP0,[0x851A] ; blocktris.c:3353      LD16 RP0,[c_7079]
.org 0x2D9E
    PUSH16 RP0 ; blocktris.c:3354      PUSH16 RP0
.org 0x2DA0
    LDXI R0,[RP3+0] ; blocktris.c:3355      LDXI R0,[RP3+0]
.org 0x2DA3
    LDI R1,0x00 ; blocktris.c:3356      LDI R1,0
.org 0x2DA6
    LDI R1,0x00 ; blocktris.c:3357      LDI R1,0
.org 0x2DA9
    PUSH16 RP0 ; blocktris.c:3358      PUSH16 RP0
.org 0x2DAB
    CALL 0x1ED8 ; blocktris.c:3359      CALL c_66697473
.org 0x2DAE
    ADJSP +6 ; blocktris.c:3360      ADJSP +6
.org 0x2DB0
    OR R0,R1 ; blocktris.c:3361      OR R0,R1
.org 0x2DB2
    BEQ +27 ; blocktris.c:3362      BEQ L_400
.org 0x2DB4
    LD16 RP0,[0x8518] ; blocktris.c:3364      LD16 RP0,[c_7078]
.org 0x2DB8
    INC16 RP0 ; blocktris.c:3365      INC16 RP0
.org 0x2DBA
    INC16 RP0 ; blocktris.c:3366      INC16 RP0
.org 0x2DBC
    ST16 [0x8518],RP0 ; blocktris.c:3367      ST16 [c_7078+0],RP0
.org 0x2DC0
    LDXI R0,[RP3+0] ; blocktris.c:3368      LDXI R0,[RP3+0]
.org 0x2DC3
    LDI R1,0x00 ; blocktris.c:3369      LDI R1,0
.org 0x2DC6
    LDI R1,0x00 ; blocktris.c:3370      LDI R1,0
.org 0x2DC9
    ST [0x8505],R0 ; blocktris.c:3371      ST [c_726F74+0],R0
.org 0x2DCD
    JR +6 ; blocktris.c:3373      JR L_401
.org 0x2DCF
    LDI16 RP0,0x0000 ; blocktris.c:3375      LDI16 RP0,0
.org 0x2DD3
    JR +29 ; blocktris.c:3376      JR L_385
.org 0x2DD5
    LDI16 RP0,0x0001 ; blocktris.c:3382      LDI16 RP0,0x0001
.org 0x2DD9
    LDI R1,0x00 ; blocktris.c:3383      LDI R1,0
.org 0x2DDC
    ST [0x8503],R0 ; blocktris.c:3384      ST [c_6368616E676564+0],R0
.org 0x2DE0
    LDI16 RP0,0x0001 ; blocktris.c:3385      LDI16 RP0,0x0001
.org 0x2DE4
    LDI R1,0x00 ; blocktris.c:3386      LDI R1,0
.org 0x2DE7
    PUSH16 RP0 ; blocktris.c:3387      PUSH16 RP0
.org 0x2DE9
    CALL 0x1AAF ; blocktris.c:3388      CALL c_656666656374
.org 0x2DEC
    ADJSP +2 ; blocktris.c:3389      ADJSP +2
.org 0x2DEE
    LDI16 RP0,0x0000 ; blocktris.c:3391      LDI16 RP0,0
.org 0x2DF2
    LDI16 RP1,0x000C ; blocktris.c:3393      LDI16 RP1,12
.org 0x2DF6
    ADD16 RP3,RP1 ; blocktris.c:3394      ADD16 RP3,RP1
.org 0x2DF8
    RET ; blocktris.c:3395      RET
.org 0x2DF9
    LDI16 RP1,0x000C ; blocktris.c:3399      LDI16 RP1,12
.org 0x2DFD
    SUB16 RP3,RP1 ; blocktris.c:3400      SUB16 RP3,RP1
.org 0x2DFF
    LDI16 RP1,0xA000 ; blocktris.c:3401      LDI16 RP1,0xA000
.org 0x2E03
    CMP16 RP3,RP1 ; blocktris.c:3402      CMP16 RP3,RP1
.org 0x2E05
    BHS +3 ; blocktris.c:3403      BHS +3
.org 0x2E07
    JMP 0x3948 ; blocktris.c:3404      JMP __frame_fault
.org 0x2E0A
    CALL 0x1A50 ; blocktris.c:3408      CALL c_73696C656E6365
.org 0x2E0D
    CALL 0x1666 ; blocktris.c:3409      CALL c_626C616E6B
.org 0x2E10
    LDI16 RP0,0x0000 ; blocktris.c:3410      LDI16 RP0,0x0000
.org 0x2E14
    STXI16 [RP3+0],RP0 ; blocktris.c:3411      STXI16 [RP3+0],RP0
.org 0x2E17
    JR +30 ; blocktris.c:3412      JR L_412
.org 0x2E19
    LDI16 RP0,0x8402 ; blocktris.c:3414      LDI16 RP0,c_626F617264
.org 0x2E1D
    LDXI16 RP1,[RP3+0] ; blocktris.c:3415      LDXI16 RP1,[RP3+0]
.org 0x2E20
    ADD16 RP0,RP1 ; blocktris.c:3416      ADD16 RP0,RP1
.org 0x2E22
    PUSH16 RP0 ; blocktris.c:3417      PUSH16 RP0
.org 0x2E24
    LDI16 RP0,0x0000 ; blocktris.c:3418      LDI16 RP0,0x0000
.org 0x2E28
    LDI R1,0x00 ; blocktris.c:3419      LDI R1,0
.org 0x2E2B
    POP16 RP1 ; blocktris.c:3420      POP16 RP1
.org 0x2E2D
    STX [RP1],R0 ; blocktris.c:3421      STX [RP1],R0
.org 0x2E2F
    LDXI16 RP0,[RP3+0] ; blocktris.c:3424      LDXI16 RP0,[RP3+0]
.org 0x2E32
    INC16 RP0 ; blocktris.c:3425      INC16 RP0
.org 0x2E34
    STXI16 [RP3+0],RP0 ; blocktris.c:3426      STXI16 [RP3+0],RP0
.org 0x2E37
    LDXI16 RP0,[RP3+0] ; blocktris.c:3428      LDXI16 RP0,[RP3+0]
.org 0x2E3A
    LDI16 RP1,0x00C8 ; blocktris.c:3429      LDI16 RP1,0x00C8
.org 0x2E3E
    CMP16 RP0,RP1 ; blocktris.c:3430      CMP16 RP0,RP1
.org 0x2E40
    BLO -41 ; blocktris.c:3431      BLO L_409
.org 0x2E42
    LDI16 RP0,0x0000 ; blocktris.c:3435      LDI16 RP0,0x0000
.org 0x2E46
    LDI R1,0x00 ; blocktris.c:3436      LDI R1,0
.org 0x2E49
    STXI [RP3+2],R0 ; blocktris.c:3437      STXI [RP3+2],R0
.org 0x2E4C
    JR +76 ; blocktris.c:3438      JR L_418
.org 0x2E4E
    LDI16 RP0,0x84E5 ; blocktris.c:3440      LDI16 RP0,c_726F775F62617365
.org 0x2E52
    LDXI R2,[RP3+2] ; blocktris.c:3441      LDXI R2,[RP3+2]
.org 0x2E55
    LDI R3,0x00 ; blocktris.c:3442      LDI R3,0
.org 0x2E58
    ADD16 RP0,RP1 ; blocktris.c:3443      ADD16 RP0,RP1
.org 0x2E5A
    PUSH16 RP0 ; blocktris.c:3444      PUSH16 RP0
.org 0x2E5C
    LDXI R0,[RP3+2] ; blocktris.c:3445      LDXI R0,[RP3+2]
.org 0x2E5F
    LDI R1,0x00 ; blocktris.c:3446      LDI R1,0
.org 0x2E62
    LDI16 RP1,0x000A ; blocktris.c:3447      LDI16 RP1,0x000A
.org 0x2E66
    CALL 0x394B ; blocktris.c:3448      CALL __mul
.org 0x2E69
    LDI R1,0x00 ; blocktris.c:3449      LDI R1,0
.org 0x2E6C
    LDI R1,0x00 ; blocktris.c:3450      LDI R1,0
.org 0x2E6F
    POP16 RP1 ; blocktris.c:3451      POP16 RP1
.org 0x2E71
    STX [RP1],R0 ; blocktris.c:3452      STX [RP1],R0
.org 0x2E73
    LDI16 RP0,0x84D1 ; blocktris.c:3453      LDI16 RP0,c_726F775F636F756E74
.org 0x2E77
    LDXI R2,[RP3+2] ; blocktris.c:3454      LDXI R2,[RP3+2]
.org 0x2E7A
    LDI R3,0x00 ; blocktris.c:3455      LDI R3,0
.org 0x2E7D
    ADD16 RP0,RP1 ; blocktris.c:3456      ADD16 RP0,RP1
.org 0x2E7F
    PUSH16 RP0 ; blocktris.c:3457      PUSH16 RP0
.org 0x2E81
    LDI16 RP0,0x0000 ; blocktris.c:3458      LDI16 RP0,0x0000
.org 0x2E85
    LDI R1,0x00 ; blocktris.c:3459      LDI R1,0
.org 0x2E88
    POP16 RP1 ; blocktris.c:3460      POP16 RP1
.org 0x2E8A
    STX [RP1],R0 ; blocktris.c:3461      STX [RP1],R0
.org 0x2E8C
    LDXI R0,[RP3+2] ; blocktris.c:3464      LDXI R0,[RP3+2]
.org 0x2E8F
    LDI R1,0x00 ; blocktris.c:3465      LDI R1,0
.org 0x2E92
    INC16 RP0 ; blocktris.c:3466      INC16 RP0
.org 0x2E94
    LDI R1,0x00 ; blocktris.c:3467      LDI R1,0
.org 0x2E97
    STXI [RP3+2],R0 ; blocktris.c:3468      STXI [RP3+2],R0
.org 0x2E9A
    LDXI R0,[RP3+2] ; blocktris.c:3470      LDXI R0,[RP3+2]
.org 0x2E9D
    LDI R1,0x00 ; blocktris.c:3471      LDI R1,0
.org 0x2EA0
    LDI16 RP1,0x0014 ; blocktris.c:3472      LDI16 RP1,0x0014
.org 0x2EA4
    CMP16 RP0,RP1 ; blocktris.c:3473      CMP16 RP0,RP1
.org 0x2EA6
    BLT -90 ; blocktris.c:3474      BLT L_415
.org 0x2EA8
    LDI16 RP0,0x0000 ; blocktris.c:3478      LDI16 RP0,0x0000
.org 0x2EAC
    LDI R1,0x00 ; blocktris.c:3479      LDI R1,0
.org 0x2EAF
    ST [0x8501],R0 ; blocktris.c:3480      ST [c_6F6C645F76616C6964+0],R0
.org 0x2EB3
    LDI16 RP0,0x0000 ; blocktris.c:3481      LDI16 RP0,0x0000
.org 0x2EB7
    LDI R1,0x00 ; blocktris.c:3482      LDI R1,0
.org 0x2EBA
    ST [0x8502],R0 ; blocktris.c:3483      ST [c_64697274795F626F617264+0],R0
.org 0x2EBE
    LDI16 RP0,0x0000 ; blocktris.c:3484      LDI16 RP0,0x0000
.org 0x2EC2
    ST16 [0x8512],RP0 ; blocktris.c:3485      ST16 [c_73636F7265+0],RP0
.org 0x2EC6
    LDI16 RP0,0x0000 ; blocktris.c:3486      LDI16 RP0,0x0000
.org 0x2ECA
    ST16 [0x8514],RP0 ; blocktris.c:3487      ST16 [c_6C696E6573+0],RP0
.org 0x2ECE
    LDI16 RP0,0x0001 ; blocktris.c:3488      LDI16 RP0,0x0001
.org 0x2ED2
    LDI R1,0x00 ; blocktris.c:3489      LDI R1,0
.org 0x2ED5
    ST [0x8509],R0 ; blocktris.c:3490      ST [c_6C6576656C+0],R0
.org 0x2ED9
    LDI16 RP0,0x0007 ; blocktris.c:3491      LDI16 RP0,0x0007
.org 0x2EDD
    LDI R1,0x00 ; blocktris.c:3492      LDI R1,0
.org 0x2EE0
    ST [0x8507],R0 ; blocktris.c:3493      ST [c_6261675F706F73+0],R0
.org 0x2EE4
    CALL 0x1D33 ; blocktris.c:3494      CALL c_74616B65
.org 0x2EE7
    LDI R1,0x00 ; blocktris.c:3495      LDI R1,0
.org 0x2EEA
    ST [0x8506],R0 ; blocktris.c:3496      ST [c_6E6578745F7069656365+0],R0
.org 0x2EEE
    LDI16 RP0,0x0001 ; blocktris.c:3497      LDI16 RP0,0x0001
.org 0x2EF2
    LDI R1,0x00 ; blocktris.c:3498      LDI R1,0
.org 0x2EF5
    ST [0x8508],R0 ; blocktris.c:3499      ST [c_7374617465+0],R0
.org 0x2EF9
    LDI16 RP0,0x0000 ; blocktris.c:3500      LDI16 RP0,0x0000
.org 0x2EFD
    LDI R1,0x00 ; blocktris.c:3501      LDI R1,0
.org 0x2F00
    ST [0x850F],R0 ; blocktris.c:3502      ST [c_73746570+0],R0
.org 0x2F04
    LDI16 RP0,0x0000 ; blocktris.c:3503      LDI16 RP0,0x0000
.org 0x2F08
    LDI R1,0x00 ; blocktris.c:3504      LDI R1,0
.org 0x2F0B
    ST [0x8510],R0 ; blocktris.c:3505      ST [c_6D636C6F636B+0],R0
.org 0x2F0F
    LDI16 RP0,0x000A ; blocktris.c:3506      LDI16 RP0,0x000A
.org 0x2F13
    LDI R1,0x00 ; blocktris.c:3507      LDI R1,0
.org 0x2F16
    PUSH16 RP0 ; blocktris.c:3508      PUSH16 RP0
.org 0x2F18
    LDI16 RP0,0x0002 ; blocktris.c:3509      LDI16 RP0,0x0002
.org 0x2F1C
    LDI R1,0x00 ; blocktris.c:3510      LDI R1,0
.org 0x2F1F
    PUSH16 RP0 ; blocktris.c:3511      PUSH16 RP0
.org 0x2F21
    LDI16 RP0,0x39E4 ; blocktris.c:3512      LDI16 RP0,str_3
.org 0x2F25
    PUSH16 RP0 ; blocktris.c:3513      PUSH16 RP0
.org 0x2F27
    CALL 0x12B4 ; blocktris.c:3514      CALL c_746578745F6174
.org 0x2F2A
    ADJSP +6 ; blocktris.c:3515      ADJSP +6
.org 0x2F2C
    LDI16 RP0,0x0017 ; blocktris.c:3516      LDI16 RP0,0x0017
.org 0x2F30
    LDI R1,0x00 ; blocktris.c:3517      LDI R1,0
.org 0x2F33
    PUSH16 RP0 ; blocktris.c:3518      PUSH16 RP0
.org 0x2F35
    LDI16 RP0,0x0004 ; blocktris.c:3519      LDI16 RP0,0x0004
.org 0x2F39
    LDI R1,0x00 ; blocktris.c:3520      LDI R1,0
.org 0x2F3C
    PUSH16 RP0 ; blocktris.c:3521      PUSH16 RP0
.org 0x2F3E
    LDI16 RP0,0x39EF ; blocktris.c:3522      LDI16 RP0,str_4
.org 0x2F42
    PUSH16 RP0 ; blocktris.c:3523      PUSH16 RP0
.org 0x2F44
    CALL 0x12B4 ; blocktris.c:3524      CALL c_746578745F6174
.org 0x2F47
    ADJSP +6 ; blocktris.c:3525      ADJSP +6
.org 0x2F49
    LDI16 RP0,0x0017 ; blocktris.c:3526      LDI16 RP0,0x0017
.org 0x2F4D
    LDI R1,0x00 ; blocktris.c:3527      LDI R1,0
.org 0x2F50
    PUSH16 RP0 ; blocktris.c:3528      PUSH16 RP0
.org 0x2F52
    LDI16 RP0,0x0008 ; blocktris.c:3529      LDI16 RP0,0x0008
.org 0x2F56
    LDI R1,0x00 ; blocktris.c:3530      LDI R1,0
.org 0x2F59
    PUSH16 RP0 ; blocktris.c:3531      PUSH16 RP0
.org 0x2F5B
    LDI16 RP0,0x39F5 ; blocktris.c:3532      LDI16 RP0,str_5
.org 0x2F5F
    PUSH16 RP0 ; blocktris.c:3533      PUSH16 RP0
.org 0x2F61
    CALL 0x12B4 ; blocktris.c:3534      CALL c_746578745F6174
.org 0x2F64
    ADJSP +6 ; blocktris.c:3535      ADJSP +6
.org 0x2F66
    LDI16 RP0,0x0017 ; blocktris.c:3536      LDI16 RP0,0x0017
.org 0x2F6A
    LDI R1,0x00 ; blocktris.c:3537      LDI R1,0
.org 0x2F6D
    PUSH16 RP0 ; blocktris.c:3538      PUSH16 RP0
.org 0x2F6F
    LDI16 RP0,0x000C ; blocktris.c:3539      LDI16 RP0,0x000C
.org 0x2F73
    LDI R1,0x00 ; blocktris.c:3540      LDI R1,0
.org 0x2F76
    PUSH16 RP0 ; blocktris.c:3541      PUSH16 RP0
.org 0x2F78
    LDI16 RP0,0x39FB ; blocktris.c:3542      LDI16 RP0,str_6
.org 0x2F7C
    PUSH16 RP0 ; blocktris.c:3543      PUSH16 RP0
.org 0x2F7E
    CALL 0x12B4 ; blocktris.c:3544      CALL c_746578745F6174
.org 0x2F81
    ADJSP +6 ; blocktris.c:3545      ADJSP +6
.org 0x2F83
    LDI16 RP0,0x0017 ; blocktris.c:3546      LDI16 RP0,0x0017
.org 0x2F87
    LDI R1,0x00 ; blocktris.c:3547      LDI R1,0
.org 0x2F8A
    PUSH16 RP0 ; blocktris.c:3548      PUSH16 RP0
.org 0x2F8C
    LDI16 RP0,0x0010 ; blocktris.c:3549      LDI16 RP0,0x0010
.org 0x2F90
    LDI R1,0x00 ; blocktris.c:3550      LDI R1,0
.org 0x2F93
    PUSH16 RP0 ; blocktris.c:3551      PUSH16 RP0
.org 0x2F95
    LDI16 RP0,0x3A01 ; blocktris.c:3552      LDI16 RP0,str_7
.org 0x2F99
    PUSH16 RP0 ; blocktris.c:3553      PUSH16 RP0
.org 0x2F9B
    CALL 0x12B4 ; blocktris.c:3554      CALL c_746578745F6174
.org 0x2F9E
    ADJSP +6 ; blocktris.c:3555      ADJSP +6
.org 0x2FA0
    LDI16 RP0,0x0017 ; blocktris.c:3556      LDI16 RP0,0x0017
.org 0x2FA4
    LDI R1,0x00 ; blocktris.c:3557      LDI R1,0
.org 0x2FA7
    PUSH16 RP0 ; blocktris.c:3558      PUSH16 RP0
.org 0x2FA9
    LDI16 RP0,0x0015 ; blocktris.c:3559      LDI16 RP0,0x0015
.org 0x2FAD
    LDI R1,0x00 ; blocktris.c:3560      LDI R1,0
.org 0x2FB0
    PUSH16 RP0 ; blocktris.c:3561      PUSH16 RP0
.org 0x2FB2
    LDI16 RP0,0x3A06 ; blocktris.c:3562      LDI16 RP0,str_8
.org 0x2FB6
    PUSH16 RP0 ; blocktris.c:3563      PUSH16 RP0
.org 0x2FB8
    CALL 0x12B4 ; blocktris.c:3564      CALL c_746578745F6174
.org 0x2FBB
    ADJSP +6 ; blocktris.c:3565      ADJSP +6
.org 0x2FBD
    LDI16 RP0,0x0003 ; blocktris.c:3566      LDI16 RP0,0x0003
.org 0x2FC1
    LDI R1,0x00 ; blocktris.c:3567      LDI R1,0
.org 0x2FC4
    PUSH16 RP0 ; blocktris.c:3568      PUSH16 RP0
.org 0x2FC6
    LDI16 RP0,0x001B ; blocktris.c:3569      LDI16 RP0,0x001B
.org 0x2FCA
    LDI R1,0x00 ; blocktris.c:3570      LDI R1,0
.org 0x2FCD
    PUSH16 RP0 ; blocktris.c:3571      PUSH16 RP0
.org 0x2FCF
    LDI16 RP0,0x3A0B ; blocktris.c:3572      LDI16 RP0,str_9
.org 0x2FD3
    PUSH16 RP0 ; blocktris.c:3573      PUSH16 RP0
.org 0x2FD5
    CALL 0x12B4 ; blocktris.c:3574      CALL c_746578745F6174
.org 0x2FD8
    ADJSP +6 ; blocktris.c:3575      ADJSP +6
.org 0x2FDA
    LDI16 RP0,0x0003 ; blocktris.c:3576      LDI16 RP0,0x0003
.org 0x2FDE
    LDI R1,0x00 ; blocktris.c:3577      LDI R1,0
.org 0x2FE1
    PUSH16 RP0 ; blocktris.c:3578      PUSH16 RP0
.org 0x2FE3
    LDI16 RP0,0x001C ; blocktris.c:3579      LDI16 RP0,0x001C
.org 0x2FE7
    LDI R1,0x00 ; blocktris.c:3580      LDI R1,0
.org 0x2FEA
    PUSH16 RP0 ; blocktris.c:3581      PUSH16 RP0
.org 0x2FEC
    LDI16 RP0,0x3A22 ; blocktris.c:3582      LDI16 RP0,str_10
.org 0x2FF0
    PUSH16 RP0 ; blocktris.c:3583      PUSH16 RP0
.org 0x2FF2
    CALL 0x12B4 ; blocktris.c:3584      CALL c_746578745F6174
.org 0x2FF5
    ADJSP +6 ; blocktris.c:3585      ADJSP +6
.org 0x2FF7
    LDI16 RP0,0x0004 ; blocktris.c:3586      LDI16 RP0,0x0004
.org 0x2FFB
    LDI R1,0x00 ; blocktris.c:3587      LDI R1,0
.org 0x2FFE
    STXI [RP3+2],R0 ; blocktris.c:3588      STXI [RP3+2],R0
.org 0x3001
    JR +82 ; blocktris.c:3589      JR L_424
.org 0x3003
    LDI16 RP0,0x0009 ; blocktris.c:3591      LDI16 RP0,0x0009
.org 0x3007
    LDI R1,0x00 ; blocktris.c:3592      LDI R1,0
.org 0x300A
    PUSH16 RP0 ; blocktris.c:3593      PUSH16 RP0
.org 0x300C
    LDXI R0,[RP3+2] ; blocktris.c:3594      LDXI R0,[RP3+2]
.org 0x300F
    LDI R1,0x00 ; blocktris.c:3595      LDI R1,0
.org 0x3012
    LDI R1,0x00 ; blocktris.c:3596      LDI R1,0
.org 0x3015
    PUSH16 RP0 ; blocktris.c:3597      PUSH16 RP0
.org 0x3017
    LDI16 RP0,0x0009 ; blocktris.c:3598      LDI16 RP0,0x0009
.org 0x301B
    LDI R1,0x00 ; blocktris.c:3599      LDI R1,0
.org 0x301E
    PUSH16 RP0 ; blocktris.c:3600      PUSH16 RP0
.org 0x3020
    CALL 0x15E1 ; blocktris.c:3601      CALL c_707574
.org 0x3023
    ADJSP +6 ; blocktris.c:3602      ADJSP +6
.org 0x3025
    LDI16 RP0,0x0014 ; blocktris.c:3603      LDI16 RP0,0x0014
.org 0x3029
    LDI R1,0x00 ; blocktris.c:3604      LDI R1,0
.org 0x302C
    PUSH16 RP0 ; blocktris.c:3605      PUSH16 RP0
.org 0x302E
    LDXI R0,[RP3+2] ; blocktris.c:3606      LDXI R0,[RP3+2]
.org 0x3031
    LDI R1,0x00 ; blocktris.c:3607      LDI R1,0
.org 0x3034
    LDI R1,0x00 ; blocktris.c:3608      LDI R1,0
.org 0x3037
    PUSH16 RP0 ; blocktris.c:3609      PUSH16 RP0
.org 0x3039
    LDI16 RP0,0x0009 ; blocktris.c:3610      LDI16 RP0,0x0009
.org 0x303D
    LDI R1,0x00 ; blocktris.c:3611      LDI R1,0
.org 0x3040
    PUSH16 RP0 ; blocktris.c:3612      PUSH16 RP0
.org 0x3042
    CALL 0x15E1 ; blocktris.c:3613      CALL c_707574
.org 0x3045
    ADJSP +6 ; blocktris.c:3614      ADJSP +6
.org 0x3047
    LDXI R0,[RP3+2] ; blocktris.c:3617      LDXI R0,[RP3+2]
.org 0x304A
    LDI R1,0x00 ; blocktris.c:3618      LDI R1,0
.org 0x304D
    INC16 RP0 ; blocktris.c:3619      INC16 RP0
.org 0x304F
    LDI R1,0x00 ; blocktris.c:3620      LDI R1,0
.org 0x3052
    STXI [RP3+2],R0 ; blocktris.c:3621      STXI [RP3+2],R0
.org 0x3055
    LDXI R0,[RP3+2] ; blocktris.c:3623      LDXI R0,[RP3+2]
.org 0x3058
    LDI R1,0x00 ; blocktris.c:3624      LDI R1,0
.org 0x305B
    LDI16 RP1,0x001A ; blocktris.c:3625      LDI16 RP1,0x001A
.org 0x305F
    CMP16 RP0,RP1 ; blocktris.c:3626      CMP16 RP0,RP1
.org 0x3061
    BLT -96 ; blocktris.c:3627      BLT L_421
.org 0x3063
    LDI16 RP0,0x000A ; blocktris.c:3631      LDI16 RP0,0x000A
.org 0x3067
    LDI R1,0x00 ; blocktris.c:3632      LDI R1,0
.org 0x306A
    STXI [RP3+2],R0 ; blocktris.c:3633      STXI [RP3+2],R0
.org 0x306D
    JR +48 ; blocktris.c:3634      JR L_430
.org 0x306F
    LDXI R0,[RP3+2] ; blocktris.c:3636      LDXI R0,[RP3+2]
.org 0x3072
    LDI R1,0x00 ; blocktris.c:3637      LDI R1,0
.org 0x3075
    LDI R1,0x00 ; blocktris.c:3638      LDI R1,0
.org 0x3078
    PUSH16 RP0 ; blocktris.c:3639      PUSH16 RP0
.org 0x307A
    LDI16 RP0,0x0019 ; blocktris.c:3640      LDI16 RP0,0x0019
.org 0x307E
    LDI R1,0x00 ; blocktris.c:3641      LDI R1,0
.org 0x3081
    PUSH16 RP0 ; blocktris.c:3642      PUSH16 RP0
.org 0x3083
    LDI16 RP0,0x0009 ; blocktris.c:3643      LDI16 RP0,0x0009
.org 0x3087
    LDI R1,0x00 ; blocktris.c:3644      LDI R1,0
.org 0x308A
    PUSH16 RP0 ; blocktris.c:3645      PUSH16 RP0
.org 0x308C
    CALL 0x15E1 ; blocktris.c:3646      CALL c_707574
.org 0x308F
    ADJSP +6 ; blocktris.c:3647      ADJSP +6
.org 0x3091
    LDXI R0,[RP3+2] ; blocktris.c:3649      LDXI R0,[RP3+2]
.org 0x3094
    LDI R1,0x00 ; blocktris.c:3650      LDI R1,0
.org 0x3097
    INC16 RP0 ; blocktris.c:3651      INC16 RP0
.org 0x3099
    LDI R1,0x00 ; blocktris.c:3652      LDI R1,0
.org 0x309C
    STXI [RP3+2],R0 ; blocktris.c:3653      STXI [RP3+2],R0
.org 0x309F
    LDXI R0,[RP3+2] ; blocktris.c:3655      LDXI R0,[RP3+2]
.org 0x30A2
    LDI R1,0x00 ; blocktris.c:3656      LDI R1,0
.org 0x30A5
    LDI16 RP1,0x0014 ; blocktris.c:3657      LDI16 RP1,0x0014
.org 0x30A9
    CMP16 RP0,RP1 ; blocktris.c:3658      CMP16 RP0,RP1
.org 0x30AB
    BLT -62 ; blocktris.c:3659      BLT L_427
.org 0x30AD
    CALL 0x2058 ; blocktris.c:3663      CALL c_687564
.org 0x30B0
    CALL 0x25B3 ; blocktris.c:3664      CALL c_737061776E
.org 0x30B3
    CALL 0x2265 ; blocktris.c:3665      CALL c_72656E646572
.org 0x30B6
    LDI16 RP0,0xF100 ; blocktris.c:3666      LDI16 RP0,0xF100
.org 0x30BA
    PUSH16 RP0 ; blocktris.c:3667      PUSH16 RP0
.org 0x30BC
    LDI16 RP0,0x0005 ; blocktris.c:3668      LDI16 RP0,0x0005
.org 0x30C0
    LDI R1,0x00 ; blocktris.c:3669      LDI R1,0
.org 0x30C3
    POP16 RP1 ; blocktris.c:3670      POP16 RP1
.org 0x30C5
    STX [RP1],R0 ; blocktris.c:3671      STX [RP1],R0
.org 0x30C7
    LDI16 RP0,0x0000 ; blocktris.c:3673      LDI16 RP0,0
.org 0x30CB
    LDI16 RP1,0x000C ; blocktris.c:3675      LDI16 RP1,12
.org 0x30CF
    ADD16 RP3,RP1 ; blocktris.c:3676      ADD16 RP3,RP1
.org 0x30D1
    RET ; blocktris.c:3677      RET
.org 0x30D2
    LDI16 RP1,0x000C ; blocktris.c:3681      LDI16 RP1,12
.org 0x30D6
    SUB16 RP3,RP1 ; blocktris.c:3682      SUB16 RP3,RP1
.org 0x30D8
    LDI16 RP1,0xA000 ; blocktris.c:3683      LDI16 RP1,0xA000
.org 0x30DC
    CMP16 RP3,RP1 ; blocktris.c:3684      CMP16 RP3,RP1
.org 0x30DE
    BHS +3 ; blocktris.c:3685      BHS +3
.org 0x30E0
    JMP 0x3948 ; blocktris.c:3686      JMP __frame_fault
.org 0x30E3
    CALL 0x1666 ; blocktris.c:3688      CALL c_626C616E6B
.org 0x30E6
    LDI16 RP0,0x000E ; blocktris.c:3689      LDI16 RP0,0x000E
.org 0x30EA
    LDI R1,0x00 ; blocktris.c:3690      LDI R1,0
.org 0x30ED
    PUSH16 RP0 ; blocktris.c:3691      PUSH16 RP0
.org 0x30EF
    LDI16 RP0,0x0005 ; blocktris.c:3692      LDI16 RP0,0x0005
.org 0x30F3
    LDI R1,0x00 ; blocktris.c:3693      LDI R1,0
.org 0x30F6
    PUSH16 RP0 ; blocktris.c:3694      PUSH16 RP0
.org 0x30F8
    LDI16 RP0,0x3A3A ; blocktris.c:3695      LDI16 RP0,str_11
.org 0x30FC
    PUSH16 RP0 ; blocktris.c:3696      PUSH16 RP0
.org 0x30FE
    CALL 0x12B4 ; blocktris.c:3697      CALL c_746578745F6174
.org 0x3101
    ADJSP +6 ; blocktris.c:3698      ADJSP +6
.org 0x3103
    LDI16 RP0,0x0009 ; blocktris.c:3699      LDI16 RP0,0x0009
.org 0x3107
    LDI R1,0x00 ; blocktris.c:3700      LDI R1,0
.org 0x310A
    PUSH16 RP0 ; blocktris.c:3701      PUSH16 RP0
.org 0x310C
    LDI16 RP0,0x0009 ; blocktris.c:3702      LDI16 RP0,0x0009
.org 0x3110
    LDI R1,0x00 ; blocktris.c:3703      LDI R1,0
.org 0x3113
    PUSH16 RP0 ; blocktris.c:3704      PUSH16 RP0
.org 0x3115
    LDI16 RP0,0x3A45 ; blocktris.c:3705      LDI16 RP0,str_12
.org 0x3119
    PUSH16 RP0 ; blocktris.c:3706      PUSH16 RP0
.org 0x311B
    CALL 0x12B4 ; blocktris.c:3707      CALL c_746578745F6174
.org 0x311E
    ADJSP +6 ; blocktris.c:3708      ADJSP +6
.org 0x3120
    LDI16 RP0,0x0008 ; blocktris.c:3709      LDI16 RP0,0x0008
.org 0x3124
    LDI R1,0x00 ; blocktris.c:3710      LDI R1,0
.org 0x3127
    PUSH16 RP0 ; blocktris.c:3711      PUSH16 RP0
.org 0x3129
    LDI16 RP0,0x0015 ; blocktris.c:3712      LDI16 RP0,0x0015
.org 0x312D
    LDI R1,0x00 ; blocktris.c:3713      LDI R1,0
.org 0x3130
    PUSH16 RP0 ; blocktris.c:3714      PUSH16 RP0
.org 0x3132
    LDI16 RP0,0x3A5C ; blocktris.c:3715      LDI16 RP0,str_13
.org 0x3136
    PUSH16 RP0 ; blocktris.c:3716      PUSH16 RP0
.org 0x3138
    CALL 0x12B4 ; blocktris.c:3717      CALL c_746578745F6174
.org 0x313B
    ADJSP +6 ; blocktris.c:3718      ADJSP +6
.org 0x313D
    LDI16 RP0,0x000A ; blocktris.c:3719      LDI16 RP0,0x000A
.org 0x3141
    LDI R1,0x00 ; blocktris.c:3720      LDI R1,0
.org 0x3144
    PUSH16 RP0 ; blocktris.c:3721      PUSH16 RP0
.org 0x3146
    LDI16 RP0,0x0018 ; blocktris.c:3722      LDI16 RP0,0x0018
.org 0x314A
    LDI R1,0x00 ; blocktris.c:3723      LDI R1,0
.org 0x314D
    PUSH16 RP0 ; blocktris.c:3724      PUSH16 RP0
.org 0x314F
    LDI16 RP0,0x3A71 ; blocktris.c:3725      LDI16 RP0,str_14
.org 0x3153
    PUSH16 RP0 ; blocktris.c:3726      PUSH16 RP0
.org 0x3155
    CALL 0x12B4 ; blocktris.c:3727      CALL c_746578745F6174
.org 0x3158
    ADJSP +6 ; blocktris.c:3728      ADJSP +6
.org 0x315A
    LDI16 RP0,0x0000 ; blocktris.c:3729      LDI16 RP0,0x0000
.org 0x315E
    LDI R1,0x00 ; blocktris.c:3730      LDI R1,0
.org 0x3161
    ST [0x8508],R0 ; blocktris.c:3731      ST [c_7374617465+0],R0
.org 0x3165
    LDI16 RP0,0xF100 ; blocktris.c:3732      LDI16 RP0,0xF100
.org 0x3169
    PUSH16 RP0 ; blocktris.c:3733      PUSH16 RP0
.org 0x316B
    LDI16 RP0,0x0005 ; blocktris.c:3734      LDI16 RP0,0x0005
.org 0x316F
    LDI R1,0x00 ; blocktris.c:3735      LDI R1,0
.org 0x3172
    POP16 RP1 ; blocktris.c:3736      POP16 RP1
.org 0x3174
    STX [RP1],R0 ; blocktris.c:3737      STX [RP1],R0
.org 0x3176
    LDI16 RP0,0x0000 ; blocktris.c:3739      LDI16 RP0,0
.org 0x317A
    LDI16 RP1,0x000C ; blocktris.c:3741      LDI16 RP1,12
.org 0x317E
    ADD16 RP3,RP1 ; blocktris.c:3742      ADD16 RP3,RP1
.org 0x3180
    RET ; blocktris.c:3743      RET
.org 0x3181
    LDI16 RP1,0x0008 ; blocktris.c:3747      LDI16 RP1,8
.org 0x3185
    SUB16 RP3,RP1 ; blocktris.c:3748      SUB16 RP3,RP1
.org 0x3187
    LDI16 RP1,0xA000 ; blocktris.c:3749      LDI16 RP1,0xA000
.org 0x318B
    CMP16 RP3,RP1 ; blocktris.c:3750      CMP16 RP3,RP1
.org 0x318D
    BHS +3 ; blocktris.c:3751      BHS +3
.org 0x318F
    JMP 0x3948 ; blocktris.c:3752      JMP __frame_fault
.org 0x3192
    LDI16 RP0,0x0000 ; blocktris.c:3757      LDI16 RP0,0x0000
.org 0x3196
    LDI R1,0x00 ; blocktris.c:3758      LDI R1,0
.org 0x3199
    STXI [RP3+3],R0 ; blocktris.c:3759      STXI [RP3+3],R0
.org 0x319C
    LDI16 RP0,0x0000 ; blocktris.c:3760      LDI16 RP0,0x0000
.org 0x31A0
    LDI R1,0x00 ; blocktris.c:3761      LDI R1,0
.org 0x31A3
    STXI [RP3+2],R0 ; blocktris.c:3762      STXI [RP3+2],R0
.org 0x31A6
    JMP 0x3285 ; blocktris.c:3763      JMP L_444
.org 0x31A9
    CALL 0x0F9A ; blocktris.c:3765      CALL c_61686E385F6B6579
.org 0x31AC
    STXI16 [RP3+0],RP0 ; blocktris.c:3766      STXI16 [RP3+0],RP0
.org 0x31AF
    LDXI16 RP0,[RP3+0] ; blocktris.c:3767      LDXI16 RP0,[RP3+0]
.org 0x31B2
    LDI16 RP1,0xFFFF ; blocktris.c:3768      LDI16 RP1,0xFFFF
.org 0x31B6
    CMP16 RP0,RP1 ; blocktris.c:3769      CMP16 RP0,RP1
.org 0x31B8
    BNE +3 ; blocktris.c:3770      BNE L_446
.org 0x31BA
    JMP 0x3296 ; blocktris.c:3772      JMP L_443
.org 0x31BD
    LDXI16 RP0,[RP3+0] ; blocktris.c:3774      LDXI16 RP0,[RP3+0]
.org 0x31C0
    LDI16 RP1,0x00F0 ; blocktris.c:3775      LDI16 RP1,0x00F0
.org 0x31C4
    CMP16 RP0,RP1 ; blocktris.c:3776      CMP16 RP0,RP1
.org 0x31C6
    BNE +14 ; blocktris.c:3777      BNE L_448
.org 0x31C8
    LDI16 RP0,0x0001 ; blocktris.c:3779      LDI16 RP0,0x0001
.org 0x31CC
    LDI R1,0x00 ; blocktris.c:3780      LDI R1,0
.org 0x31CF
    ST [0x853C],R0 ; blocktris.c:3781      ST [c_6272+0],R0
.org 0x31D3
    JMP 0x3277 ; blocktris.c:3782      JMP L_449
.org 0x31D6
    LDXI16 RP0,[RP3+0] ; blocktris.c:3784      LDXI16 RP0,[RP3+0]
.org 0x31D9
    LDI16 RP1,0x00E0 ; blocktris.c:3785      LDI16 RP1,0x00E0
.org 0x31DD
    CMP16 RP0,RP1 ; blocktris.c:3786      CMP16 RP0,RP1
.org 0x31DF
    BNE +14 ; blocktris.c:3787      BNE L_450
.org 0x31E1
    LDI16 RP0,0x0001 ; blocktris.c:3789      LDI16 RP0,0x0001
.org 0x31E5
    LDI R1,0x00 ; blocktris.c:3790      LDI R1,0
.org 0x31E8
    ST [0x853D],R0 ; blocktris.c:3791      ST [c_657874+0],R0
.org 0x31EC
    JMP 0x3277 ; blocktris.c:3792      JMP L_451
.org 0x31EF
    LDXI16 RP0,[RP3+0] ; blocktris.c:3794      LDXI16 RP0,[RP3+0]
.org 0x31F2
    LDI16 RP1,0x0029 ; blocktris.c:3795      LDI16 RP1,0x0029
.org 0x31F6
    CMP16 RP0,RP1 ; blocktris.c:3796      CMP16 RP0,RP1
.org 0x31F8
    BNE +29 ; blocktris.c:3797      BNE L_455
.org 0x31FA
    LD R0,[0x853D] ; blocktris.c:3799      LD R0,[c_657874]
.org 0x31FE
    LDI R1,0x00 ; blocktris.c:3800      LDI R1,0
.org 0x3201
    OR R0,R1 ; blocktris.c:3801      OR R0,R1
.org 0x3203
    LDI16 RP0,0x0000 ; blocktris.c:3802      LDI16 RP0,0
.org 0x3207
    BNE +2 ; blocktris.c:3803      BNE +2
.org 0x3209
    INC16 RP0 ; blocktris.c:3804      INC16 RP0
.org 0x320B
    OR R0,R1 ; blocktris.c:3805      OR R0,R1
.org 0x320D
    LDI16 RP0,0x0000 ; blocktris.c:3806      LDI16 RP0,0
.org 0x3211
    BEQ +2 ; blocktris.c:3807      BEQ +2
.org 0x3213
    INC16 RP0 ; blocktris.c:3808      INC16 RP0
.org 0x3215
    JR +4 ; blocktris.c:3809      JR L_456
.org 0x3217
    LDI16 RP0,0x0000 ; blocktris.c:3811      LDI16 RP0,0
.org 0x321B
    OR R0,R1 ; blocktris.c:3813      OR R0,R1
.org 0x321D
    BEQ +66 ; blocktris.c:3814      BEQ L_453
.org 0x321F
    LD R0,[0x853C] ; blocktris.c:3816      LD R0,[c_6272]
.org 0x3223
    LDI R1,0x00 ; blocktris.c:3817      LDI R1,0
.org 0x3226
    OR R0,R1 ; blocktris.c:3818      OR R0,R1
.org 0x3228
    BEQ +13 ; blocktris.c:3819      BEQ L_458
.org 0x322A
    LDI16 RP0,0x0000 ; blocktris.c:3821      LDI16 RP0,0x0000
.org 0x322E
    LDI R1,0x00 ; blocktris.c:3822      LDI R1,0
.org 0x3231
    ST [0x853E],R0 ; blocktris.c:3823      ST [c_68656C64+0],R0
.org 0x3235
    JR +42 ; blocktris.c:3824      JR L_459
.org 0x3237
    LD R0,[0x853E] ; blocktris.c:3826      LD R0,[c_68656C64]
.org 0x323B
    LDI R1,0x00 ; blocktris.c:3827      LDI R1,0
.org 0x323E
    OR R0,R1 ; blocktris.c:3828      OR R0,R1
.org 0x3240
    LDI16 RP0,0x0000 ; blocktris.c:3829      LDI16 RP0,0
.org 0x3244
    BNE +2 ; blocktris.c:3830      BNE +2
.org 0x3246
    INC16 RP0 ; blocktris.c:3831      INC16 RP0
.org 0x3248
    OR R0,R1 ; blocktris.c:3832      OR R0,R1
.org 0x324A
    BEQ +21 ; blocktris.c:3833      BEQ L_460
.org 0x324C
    LDI16 RP0,0x0001 ; blocktris.c:3835      LDI16 RP0,0x0001
.org 0x3250
    LDI R1,0x00 ; blocktris.c:3836      LDI R1,0
.org 0x3253
    ST [0x853E],R0 ; blocktris.c:3837      ST [c_68656C64+0],R0
.org 0x3257
    LDI16 RP0,0x0001 ; blocktris.c:3838      LDI16 RP0,0x0001
.org 0x325B
    LDI R1,0x00 ; blocktris.c:3839      LDI R1,0
.org 0x325E
    STXI [RP3+3],R0 ; blocktris.c:3840      STXI [RP3+3],R0
.org 0x3261
    LDI16 RP0,0x0000 ; blocktris.c:3846      LDI16 RP0,0x0000
.org 0x3265
    LDI R1,0x00 ; blocktris.c:3847      LDI R1,0
.org 0x3268
    ST [0x853C],R0 ; blocktris.c:3848      ST [c_6272+0],R0
.org 0x326C
    LDI16 RP0,0x0000 ; blocktris.c:3849      LDI16 RP0,0x0000
.org 0x3270
    LDI R1,0x00 ; blocktris.c:3850      LDI R1,0
.org 0x3273
    ST [0x853D],R0 ; blocktris.c:3851      ST [c_657874+0],R0
.org 0x3277
    LDXI R0,[RP3+2] ; blocktris.c:3857      LDXI R0,[RP3+2]
.org 0x327A
    LDI R1,0x00 ; blocktris.c:3858      LDI R1,0
.org 0x327D
    INC16 RP0 ; blocktris.c:3859      INC16 RP0
.org 0x327F
    LDI R1,0x00 ; blocktris.c:3860      LDI R1,0
.org 0x3282
    STXI [RP3+2],R0 ; blocktris.c:3861      STXI [RP3+2],R0
.org 0x3285
    LDXI R0,[RP3+2] ; blocktris.c:3863      LDXI R0,[RP3+2]
.org 0x3288
    LDI R1,0x00 ; blocktris.c:3864      LDI R1,0
.org 0x328B
    LDI16 RP1,0x0008 ; blocktris.c:3865      LDI16 RP1,0x0008
.org 0x328F
    CMP16 RP0,RP1 ; blocktris.c:3866      CMP16 RP0,RP1
.org 0x3291
    BGE +3 ; blocktris.c:3867      BGE +3
.org 0x3293
    JMP 0x31A9 ; blocktris.c:3868      JMP L_441
.org 0x3296
    LDXI R0,[RP3+3] ; blocktris.c:3871      LDXI R0,[RP3+3]
.org 0x3299
    LDI R1,0x00 ; blocktris.c:3872      LDI R1,0
.org 0x329C
    LDI R1,0x00 ; blocktris.c:3873      LDI R1,0
.org 0x329F
    JR +4 ; blocktris.c:3874      JR L_434
.org 0x32A1
    LDI16 RP0,0x0000 ; blocktris.c:3876      LDI16 RP0,0
.org 0x32A5
    LDI16 RP1,0x0008 ; blocktris.c:3878      LDI16 RP1,8
.org 0x32A9
    ADD16 RP3,RP1 ; blocktris.c:3879      ADD16 RP3,RP1
.org 0x32AB
    RET ; blocktris.c:3880      RET
.org 0x32AC
    LDI16 RP1,0x0010 ; blocktris.c:3884      LDI16 RP1,16
.org 0x32B0
    SUB16 RP3,RP1 ; blocktris.c:3885      SUB16 RP3,RP1
.org 0x32B2
    LDI16 RP1,0xA000 ; blocktris.c:3886      LDI16 RP1,0xA000
.org 0x32B6
    CMP16 RP3,RP1 ; blocktris.c:3887      CMP16 RP3,RP1
.org 0x32B8
    BHS +3 ; blocktris.c:3888      BHS +3
.org 0x32BA
    JMP 0x3948 ; blocktris.c:3889      JMP __frame_fault
.org 0x32BD
    LDI16 RP0,0xF100 ; blocktris.c:3897      LDI16 RP0,0xF100
.org 0x32C1
    PUSH16 RP0 ; blocktris.c:3898      PUSH16 RP0
.org 0x32C3
    LDI16 RP0,0x0000 ; blocktris.c:3899      LDI16 RP0,0x0000
.org 0x32C7
    LDI R1,0x00 ; blocktris.c:3900      LDI R1,0
.org 0x32CA
    POP16 RP1 ; blocktris.c:3901      POP16 RP1
.org 0x32CC
    STX [RP1],R0 ; blocktris.c:3902      STX [RP1],R0
.org 0x32CE
    LDI16 RP0,0xF107 ; blocktris.c:3903      LDI16 RP0,0xF107
.org 0x32D2
    PUSH16 RP0 ; blocktris.c:3904      PUSH16 RP0
.org 0x32D4
    LDI16 RP0,0x0001 ; blocktris.c:3905      LDI16 RP0,0x0001
.org 0x32D8
    LDI R1,0x00 ; blocktris.c:3906      LDI R1,0
.org 0x32DB
    POP16 RP1 ; blocktris.c:3907      POP16 RP1
.org 0x32DD
    STX [RP1],R0 ; blocktris.c:3908      STX [RP1],R0
.org 0x32DF
    LDI16 RP0,0xF108 ; blocktris.c:3909      LDI16 RP0,0xF108
.org 0x32E3
    PUSH16 RP0 ; blocktris.c:3910      PUSH16 RP0
.org 0x32E5
    LDI16 RP0,0x0000 ; blocktris.c:3911      LDI16 RP0,0x0000
.org 0x32E9
    LDI R1,0x00 ; blocktris.c:3912      LDI R1,0
.org 0x32EC
    POP16 RP1 ; blocktris.c:3913      POP16 RP1
.org 0x32EE
    STX [RP1],R0 ; blocktris.c:3914      STX [RP1],R0
.org 0x32F0
    LDI16 RP0,0xF109 ; blocktris.c:3915      LDI16 RP0,0xF109
.org 0x32F4
    PUSH16 RP0 ; blocktris.c:3916      PUSH16 RP0
.org 0x32F6
    LDI16 RP0,0x0000 ; blocktris.c:3917      LDI16 RP0,0x0000
.org 0x32FA
    LDI R1,0x00 ; blocktris.c:3918      LDI R1,0
.org 0x32FD
    POP16 RP1 ; blocktris.c:3919      POP16 RP1
.org 0x32FF
    STX [RP1],R0 ; blocktris.c:3920      STX [RP1],R0
.org 0x3301
    LDI16 RP0,0xF600 ; blocktris.c:3921      LDI16 RP0,0xF600
.org 0x3305
    PUSH16 RP0 ; blocktris.c:3922      PUSH16 RP0
.org 0x3307
    CALL 0x1152 ; blocktris.c:3923      CALL c_61646472657373
.org 0x330A
    ADJSP +2 ; blocktris.c:3924      ADJSP +2
.org 0x330C
    LDI16 RP0,0x0000 ; blocktris.c:3925      LDI16 RP0,0x0000
.org 0x3310
    STXI16 [RP3+0],RP0 ; blocktris.c:3926      STXI16 [RP3+0],RP0
.org 0x3313
    JR +25 ; blocktris.c:3927      JR L_476
.org 0x3315
    LDI16 RP0,0xF106 ; blocktris.c:3929      LDI16 RP0,0xF106
.org 0x3319
    PUSH16 RP0 ; blocktris.c:3930      PUSH16 RP0
.org 0x331B
    LDI16 RP0,0x0000 ; blocktris.c:3931      LDI16 RP0,0x0000
.org 0x331F
    LDI R1,0x00 ; blocktris.c:3932      LDI R1,0
.org 0x3322
    POP16 RP1 ; blocktris.c:3933      POP16 RP1
.org 0x3324
    STX [RP1],R0 ; blocktris.c:3934      STX [RP1],R0
.org 0x3326
    LDXI16 RP0,[RP3+0] ; blocktris.c:3936      LDXI16 RP0,[RP3+0]
.org 0x3329
    INC16 RP0 ; blocktris.c:3937      INC16 RP0
.org 0x332B
    STXI16 [RP3+0],RP0 ; blocktris.c:3938      STXI16 [RP3+0],RP0
.org 0x332E
    LDXI16 RP0,[RP3+0] ; blocktris.c:3940      LDXI16 RP0,[RP3+0]
.org 0x3331
    LDI16 RP1,0x0200 ; blocktris.c:3941      LDI16 RP1,0x0200
.org 0x3335
    CMP16 RP0,RP1 ; blocktris.c:3942      CMP16 RP0,RP1
.org 0x3337
    BLO -36 ; blocktris.c:3943      BLO L_473
.org 0x3339
    CALL 0x16C8 ; blocktris.c:3947      CALL c_617274
.org 0x333C
    LDI16 RP0,0xF110 ; blocktris.c:3948      LDI16 RP0,0xF110
.org 0x3340
    PUSH16 RP0 ; blocktris.c:3949      PUSH16 RP0
.org 0x3342
    LDI16 RP0,0x0000 ; blocktris.c:3950      LDI16 RP0,0x0000
.org 0x3346
    LDI R1,0x00 ; blocktris.c:3951      LDI R1,0
.org 0x3349
    POP16 RP1 ; blocktris.c:3952      POP16 RP1
.org 0x334B
    STX [RP1],R0 ; blocktris.c:3953      STX [RP1],R0
.org 0x334D
    LDI16 RP0,0xF111 ; blocktris.c:3954      LDI16 RP0,0xF111
.org 0x3351
    PUSH16 RP0 ; blocktris.c:3955      PUSH16 RP0
.org 0x3353
    LDI16 RP0,0x0000 ; blocktris.c:3956      LDI16 RP0,0x0000
.org 0x3357
    LDI R1,0x00 ; blocktris.c:3957      LDI R1,0
.org 0x335A
    POP16 RP1 ; blocktris.c:3958      POP16 RP1
.org 0x335C
    STX [RP1],R0 ; blocktris.c:3959      STX [RP1],R0
.org 0x335E
    LDI16 RP0,0x0000 ; blocktris.c:3960      LDI16 RP0,0x0000
.org 0x3362
    STXI16 [RP3+0],RP0 ; blocktris.c:3961      STXI16 [RP3+0],RP0
.org 0x3365
    JR +35 ; blocktris.c:3962      JR L_481
.org 0x3367
    LDI16 RP0,0xF112 ; blocktris.c:3964      LDI16 RP0,0xF112
.org 0x336B
    PUSH16 RP0 ; blocktris.c:3965      PUSH16 RP0
.org 0x336D
    LDI16 RP0,0x851C ; blocktris.c:3966      LDI16 RP0,c_636F6C6F7273
.org 0x3371
    LDXI16 RP1,[RP3+0] ; blocktris.c:3967      LDXI16 RP1,[RP3+0]
.org 0x3374
    ADD16 RP0,RP1 ; blocktris.c:3968      ADD16 RP0,RP1
.org 0x3376
    LDX R0,[RP0] ; blocktris.c:3969      LDX R0,[RP0]
.org 0x3378
    LDI R1,0x00 ; blocktris.c:3970      LDI R1,0
.org 0x337B
    LDI R1,0x00 ; blocktris.c:3971      LDI R1,0
.org 0x337E
    POP16 RP1 ; blocktris.c:3972      POP16 RP1
.org 0x3380
    STX [RP1],R0 ; blocktris.c:3973      STX [RP1],R0
.org 0x3382
    LDXI16 RP0,[RP3+0] ; blocktris.c:3975      LDXI16 RP0,[RP3+0]
.org 0x3385
    INC16 RP0 ; blocktris.c:3976      INC16 RP0
.org 0x3387
    STXI16 [RP3+0],RP0 ; blocktris.c:3977      STXI16 [RP3+0],RP0
.org 0x338A
    LDXI16 RP0,[RP3+0] ; blocktris.c:3979      LDXI16 RP0,[RP3+0]
.org 0x338D
    LDI16 RP1,0x0020 ; blocktris.c:3980      LDI16 RP1,0x0020
.org 0x3391
    CMP16 RP0,RP1 ; blocktris.c:3981      CMP16 RP0,RP1
.org 0x3393
    BLO -46 ; blocktris.c:3982      BLO L_478
.org 0x3395
    LDI16 RP0,0xF200 ; blocktris.c:3986      LDI16 RP0,0xF200
.org 0x3399
    PUSH16 RP0 ; blocktris.c:3987      PUSH16 RP0
.org 0x339B
    LDI16 RP0,0x0001 ; blocktris.c:3988      LDI16 RP0,0x0001
.org 0x339F
    LDI R1,0x00 ; blocktris.c:3989      LDI R1,0
.org 0x33A2
    POP16 RP1 ; blocktris.c:3990      POP16 RP1
.org 0x33A4
    STX [RP1],R0 ; blocktris.c:3991      STX [RP1],R0
.org 0x33A6
    LDI16 RP0,0xF201 ; blocktris.c:3992      LDI16 RP0,0xF201
.org 0x33AA
    PUSH16 RP0 ; blocktris.c:3993      PUSH16 RP0
.org 0x33AC
    LDI16 RP0,0x00B4 ; blocktris.c:3994      LDI16 RP0,0x00B4
.org 0x33B0
    LDI R1,0x00 ; blocktris.c:3995      LDI R1,0
.org 0x33B3
    POP16 RP1 ; blocktris.c:3996      POP16 RP1
.org 0x33B5
    STX [RP1],R0 ; blocktris.c:3997      STX [RP1],R0
.org 0x33B7
    LDI16 RP0,0x0000 ; blocktris.c:3998      LDI16 RP0,0x0000
.org 0x33BB
    LDI R1,0x00 ; blocktris.c:3999      LDI R1,0
.org 0x33BE
    PUSH16 RP0 ; blocktris.c:4000      PUSH16 RP0
.org 0x33C0
    LDI16 RP0,0x006E ; blocktris.c:4001      LDI16 RP0,0x006E
.org 0x33C4
    LDI R1,0x00 ; blocktris.c:4002      LDI R1,0
.org 0x33C7
    PUSH16 RP0 ; blocktris.c:4003      PUSH16 RP0
.org 0x33C9
    LDI16 RP0,0x0064 ; blocktris.c:4004      LDI16 RP0,0x0064
.org 0x33CD
    LDI R1,0x00 ; blocktris.c:4005      LDI R1,0
.org 0x33D0
    PUSH16 RP0 ; blocktris.c:4006      PUSH16 RP0
.org 0x33D2
    LDI16 RP0,0x0010 ; blocktris.c:4007      LDI16 RP0,0x0010
.org 0x33D6
    LDI R1,0x00 ; blocktris.c:4008      LDI R1,0
.org 0x33D9
    PUSH16 RP0 ; blocktris.c:4009      PUSH16 RP0
.org 0x33DB
    LDI16 RP0,0x0055 ; blocktris.c:4010      LDI16 RP0,0x0055
.org 0x33DF
    LDI R1,0x00 ; blocktris.c:4011      LDI R1,0
.org 0x33E2
    PUSH16 RP0 ; blocktris.c:4012      PUSH16 RP0
.org 0x33E4
    CALL 0x135E ; blocktris.c:4013      CALL c_766F696365
.org 0x33E7
    ADJSP +10 ; blocktris.c:4014      ADJSP +10
.org 0x33E9
    LDI16 RP0,0x0001 ; blocktris.c:4015      LDI16 RP0,0x0001
.org 0x33ED
    LDI R1,0x00 ; blocktris.c:4016      LDI R1,0
.org 0x33F0
    PUSH16 RP0 ; blocktris.c:4017      PUSH16 RP0
.org 0x33F2
    LDI16 RP0,0x0064 ; blocktris.c:4018      LDI16 RP0,0x0064
.org 0x33F6
    LDI R1,0x00 ; blocktris.c:4019      LDI R1,0
.org 0x33F9
    PUSH16 RP0 ; blocktris.c:4020      PUSH16 RP0
.org 0x33FB
    LDI16 RP0,0x00A0 ; blocktris.c:4021      LDI16 RP0,0x00A0
.org 0x33FF
    LDI R1,0x00 ; blocktris.c:4022      LDI R1,0
.org 0x3402
    PUSH16 RP0 ; blocktris.c:4023      PUSH16 RP0
.org 0x3404
    LDI16 RP0,0x0020 ; blocktris.c:4024      LDI16 RP0,0x0020
.org 0x3408
    LDI R1,0x00 ; blocktris.c:4025      LDI R1,0
.org 0x340B
    PUSH16 RP0 ; blocktris.c:4026      PUSH16 RP0
.org 0x340D
    LDI16 RP0,0x0073 ; blocktris.c:4027      LDI16 RP0,0x0073
.org 0x3411
    LDI R1,0x00 ; blocktris.c:4028      LDI R1,0
.org 0x3414
    PUSH16 RP0 ; blocktris.c:4029      PUSH16 RP0
.org 0x3416
    CALL 0x135E ; blocktris.c:4030      CALL c_766F696365
.org 0x3419
    ADJSP +10 ; blocktris.c:4031      ADJSP +10
.org 0x341B
    LDI16 RP0,0x0002 ; blocktris.c:4032      LDI16 RP0,0x0002
.org 0x341F
    LDI R1,0x00 ; blocktris.c:4033      LDI R1,0
.org 0x3422
    PUSH16 RP0 ; blocktris.c:4034      PUSH16 RP0
.org 0x3424
    LDI16 RP0,0x003C ; blocktris.c:4035      LDI16 RP0,0x003C
.org 0x3428
    LDI R1,0x00 ; blocktris.c:4036      LDI R1,0
.org 0x342B
    PUSH16 RP0 ; blocktris.c:4037      PUSH16 RP0
.org 0x342D
    LDI16 RP0,0x00CD ; blocktris.c:4038      LDI16 RP0,0x00CD
.org 0x3431
    LDI R1,0x00 ; blocktris.c:4039      LDI R1,0
.org 0x3434
    PUSH16 RP0 ; blocktris.c:4040      PUSH16 RP0
.org 0x3436
    LDI16 RP0,0x0030 ; blocktris.c:4041      LDI16 RP0,0x0030
.org 0x343A
    LDI R1,0x00 ; blocktris.c:4042      LDI R1,0
.org 0x343D
    PUSH16 RP0 ; blocktris.c:4043      PUSH16 RP0
.org 0x343F
    LDI16 RP0,0x0046 ; blocktris.c:4044      LDI16 RP0,0x0046
.org 0x3443
    LDI R1,0x00 ; blocktris.c:4045      LDI R1,0
.org 0x3446
    PUSH16 RP0 ; blocktris.c:4046      PUSH16 RP0
.org 0x3448
    CALL 0x135E ; blocktris.c:4047      CALL c_766F696365
.org 0x344B
    ADJSP +10 ; blocktris.c:4048      ADJSP +10
.org 0x344D
    LDI16 RP0,0x0003 ; blocktris.c:4049      LDI16 RP0,0x0003
.org 0x3451
    LDI R1,0x00 ; blocktris.c:4050      LDI R1,0
.org 0x3454
    PUSH16 RP0 ; blocktris.c:4051      PUSH16 RP0
.org 0x3456
    LDI16 RP0,0x0096 ; blocktris.c:4052      LDI16 RP0,0x0096
.org 0x345A
    LDI R1,0x00 ; blocktris.c:4053      LDI R1,0
.org 0x345D
    PUSH16 RP0 ; blocktris.c:4054      PUSH16 RP0
.org 0x345F
    LDI16 RP0,0x0080 ; blocktris.c:4055      LDI16 RP0,0x0080
.org 0x3463
    LDI R1,0x00 ; blocktris.c:4056      LDI R1,0
.org 0x3466
    PUSH16 RP0 ; blocktris.c:4057      PUSH16 RP0
.org 0x3468
    LDI16 RP0,0x0040 ; blocktris.c:4058      LDI16 RP0,0x0040
.org 0x346C
    LDI R1,0x00 ; blocktris.c:4059      LDI R1,0
.org 0x346F
    PUSH16 RP0 ; blocktris.c:4060      PUSH16 RP0
.org 0x3471
    LDI16 RP0,0x0091 ; blocktris.c:4061      LDI16 RP0,0x0091
.org 0x3475
    LDI R1,0x00 ; blocktris.c:4062      LDI R1,0
.org 0x3478
    PUSH16 RP0 ; blocktris.c:4063      PUSH16 RP0
.org 0x347A
    CALL 0x135E ; blocktris.c:4064      CALL c_766F696365
.org 0x347D
    ADJSP +10 ; blocktris.c:4065      ADJSP +10
.org 0x347F
    CALL 0x30D2 ; blocktris.c:4066      CALL c_7469746C65
.org 0x3482
    LDI16 RP0,0x0000 ; blocktris.c:4067      LDI16 RP0,0x0000
.org 0x3486
    LDI R1,0x00 ; blocktris.c:4068      LDI R1,0
.org 0x3489
    STXI [RP3+6],R0 ; blocktris.c:4069      STXI [RP3+6],R0
.org 0x348C
    JMP 0x392C ; blocktris.c:4070      JMP L_486
.org 0x348F
    JR +0 ; blocktris.c:4072      JR L_492
.org 0x3491
    LDI16 RP0,0xF101 ; blocktris.c:4077      LDI16 RP0,0xF101
.org 0x3495
    LDX R0,[RP0] ; blocktris.c:4078      LDX R0,[RP0]
.org 0x3497
    LDI R1,0x00 ; blocktris.c:4079      LDI R1,0
.org 0x349A
    ANDI R0,0x01 ; blocktris.c:4080      ANDI R0,1
.org 0x349D
    LDI R1,0x00 ; blocktris.c:4081      LDI R1,0
.org 0x34A0
    OR R0,R1 ; blocktris.c:4082      OR R0,R1
.org 0x34A2
    BNE -19 ; blocktris.c:4083      BNE L_489
.org 0x34A4
    JR +0 ; blocktris.c:4087      JR L_498
.org 0x34A6
    LDI16 RP0,0xF101 ; blocktris.c:4092      LDI16 RP0,0xF101
.org 0x34AA
    LDX R0,[RP0] ; blocktris.c:4093      LDX R0,[RP0]
.org 0x34AC
    LDI R1,0x00 ; blocktris.c:4094      LDI R1,0
.org 0x34AF
    ANDI R0,0x01 ; blocktris.c:4095      ANDI R0,1
.org 0x34B2
    LDI R1,0x00 ; blocktris.c:4096      LDI R1,0
.org 0x34B5
    OR R0,R1 ; blocktris.c:4097      OR R0,R1
.org 0x34B7
    LDI16 RP0,0x0000 ; blocktris.c:4098      LDI16 RP0,0
.org 0x34BB
    BNE +2 ; blocktris.c:4099      BNE +2
.org 0x34BD
    INC16 RP0 ; blocktris.c:4100      INC16 RP0
.org 0x34BF
    OR R0,R1 ; blocktris.c:4101      OR R0,R1
.org 0x34C1
    BNE -29 ; blocktris.c:4102      BNE L_495
.org 0x34C3
    CALL 0x1B4D ; blocktris.c:4106      CALL c_6D75736963
.org 0x34C6
    CALL 0x3181 ; blocktris.c:4107      CALL c_73706163655F6576656E74
.org 0x34C9
    LDI R1,0x00 ; blocktris.c:4108      LDI R1,0
.org 0x34CC
    STXI [RP3+4],R0 ; blocktris.c:4109      STXI [RP3+4],R0
.org 0x34CF
    LDI16 RP0,0xF410 ; blocktris.c:4110      LDI16 RP0,0xF410
.org 0x34D3
    LDX R0,[RP0] ; blocktris.c:4111      LDX R0,[RP0]
.org 0x34D5
    LDI R1,0x00 ; blocktris.c:4112      LDI R1,0
.org 0x34D8
    LDI R1,0x00 ; blocktris.c:4113      LDI R1,0
.org 0x34DB
    STXI [RP3+2],R0 ; blocktris.c:4114      STXI [RP3+2],R0
.org 0x34DE
    LDXI R0,[RP3+2] ; blocktris.c:4115      LDXI R0,[RP3+2]
.org 0x34E1
    LDI R1,0x00 ; blocktris.c:4116      LDI R1,0
.org 0x34E4
    PUSH16 RP0 ; blocktris.c:4117      PUSH16 RP0
.org 0x34E6
    LD R0,[0x850C] ; blocktris.c:4118      LD R0,[c_70726576696F7573]
.org 0x34EA
    LDI R1,0x00 ; blocktris.c:4119      LDI R1,0
.org 0x34ED
    NOT R0 ; blocktris.c:4120      NOT R0
.org 0x34EF
    NOT R1 ; blocktris.c:4121      NOT R1
.org 0x34F1
    MOV16 RP1,RP0 ; blocktris.c:4122      MOV16 RP1,RP0
.org 0x34F3
    POP16 RP0 ; blocktris.c:4123      POP16 RP0
.org 0x34F5
    AND R0,R2 ; blocktris.c:4124      AND R0,R2
.org 0x34F7
    AND R1,R3 ; blocktris.c:4125      AND R1,R3
.org 0x34F9
    LDI R1,0x00 ; blocktris.c:4126      LDI R1,0
.org 0x34FC
    LDI R1,0x00 ; blocktris.c:4127      LDI R1,0
.org 0x34FF
    STXI [RP3+3],R0 ; blocktris.c:4128      STXI [RP3+3],R0
.org 0x3502
    LDXI R0,[RP3+2] ; blocktris.c:4129      LDXI R0,[RP3+2]
.org 0x3505
    LDI R1,0x00 ; blocktris.c:4130      LDI R1,0
.org 0x3508
    LDI R1,0x00 ; blocktris.c:4131      LDI R1,0
.org 0x350B
    ST [0x850C],R0 ; blocktris.c:4132      ST [c_70726576696F7573+0],R0
.org 0x350F
    LDXI R0,[RP3+2] ; blocktris.c:4133      LDXI R0,[RP3+2]
.org 0x3512
    LDI R1,0x00 ; blocktris.c:4134      LDI R1,0
.org 0x3515
    ANDI R0,0x04 ; blocktris.c:4135      ANDI R0,4
.org 0x3518
    LDI R1,0x00 ; blocktris.c:4136      LDI R1,0
.org 0x351B
    OR R0,R1 ; blocktris.c:4137      OR R0,R1
.org 0x351D
    BEQ +27 ; blocktris.c:4138      BEQ L_500
.org 0x351F
    CALL 0x1A50 ; blocktris.c:4140      CALL c_73696C656E6365
.org 0x3522
    LDI16 RP0,0xF200 ; blocktris.c:4141      LDI16 RP0,0xF200
.org 0x3526
    PUSH16 RP0 ; blocktris.c:4142      PUSH16 RP0
.org 0x3528
    LDI16 RP0,0x0000 ; blocktris.c:4143      LDI16 RP0,0x0000
.org 0x352C
    LDI R1,0x00 ; blocktris.c:4144      LDI R1,0
.org 0x352F
    POP16 RP1 ; blocktris.c:4145      POP16 RP1
.org 0x3531
    STX [RP1],R0 ; blocktris.c:4146      STX [RP1],R0
.org 0x3533
    LDI16 RP0,0x0000 ; blocktris.c:4147      LDI16 RP0,0x0000
.org 0x3537
    JMP 0x3941 ; blocktris.c:4148      JMP L_463
.org 0x353A
    LD R0,[0x8508] ; blocktris.c:4151      LD R0,[c_7374617465]
.org 0x353E
    LDI R1,0x00 ; blocktris.c:4152      LDI R1,0
.org 0x3541
    OR R0,R1 ; blocktris.c:4153      OR R0,R1
.org 0x3543
    BEQ +3 ; blocktris.c:4154      BEQ +3
.org 0x3545
    JMP 0x3628 ; blocktris.c:4155      JMP L_503
.org 0x3548
    LDXI R0,[RP3+6] ; blocktris.c:4156      LDXI R0,[RP3+6]
.org 0x354B
    LDI R1,0x00 ; blocktris.c:4157      LDI R1,0
.org 0x354E
    INC16 RP0 ; blocktris.c:4158      INC16 RP0
.org 0x3550
    LDI R1,0x00 ; blocktris.c:4159      LDI R1,0
.org 0x3553
    STXI [RP3+6],R0 ; blocktris.c:4160      STXI [RP3+6],R0
.org 0x3556
    CALL 0x1CD1 ; blocktris.c:4161      CALL c_72616E646F6D5F62797465
.org 0x3559
    LDXI R0,[RP3+6] ; blocktris.c:4162      LDXI R0,[RP3+6]
.org 0x355C
    LDI R1,0x00 ; blocktris.c:4163      LDI R1,0
.org 0x355F
    ANDI R0,0x07 ; blocktris.c:4164      ANDI R0,7
.org 0x3562
    LDI R1,0x00 ; blocktris.c:4165      LDI R1,0
.org 0x3565
    OR R0,R1 ; blocktris.c:4166      OR R0,R1
.org 0x3567
    LDI16 RP0,0x0000 ; blocktris.c:4167      LDI16 RP0,0
.org 0x356B
    BNE +2 ; blocktris.c:4168      BNE +2
.org 0x356D
    INC16 RP0 ; blocktris.c:4169      INC16 RP0
.org 0x356F
    OR R0,R1 ; blocktris.c:4170      OR R0,R1
.org 0x3571
    BNE +3 ; blocktris.c:4171      BNE +3
.org 0x3573
    JMP 0x3628 ; blocktris.c:4172      JMP L_506
.org 0x3576
    LDI16 RP0,0x000A ; blocktris.c:4173      LDI16 RP0,0x000A
.org 0x357A
    PUSH16 RP0 ; blocktris.c:4174      PUSH16 RP0
.org 0x357C
    LDXI R0,[RP3+6] ; blocktris.c:4175      LDXI R0,[RP3+6]
.org 0x357F
    LDI R1,0x00 ; blocktris.c:4176      LDI R1,0
.org 0x3582
    SAR R1 ; blocktris.c:4177      SAR R1
.org 0x3584
    RCR R0 ; blocktris.c:4178      RCR R0
.org 0x3586
    SAR R1 ; blocktris.c:4179      SAR R1
.org 0x3588
    RCR R0 ; blocktris.c:4180      RCR R0
.org 0x358A
    SAR R1 ; blocktris.c:4181      SAR R1
.org 0x358C
    RCR R0 ; blocktris.c:4182      RCR R0
.org 0x358E
    ANDI R0,0x0F ; blocktris.c:4183      ANDI R0,15
.org 0x3591
    LDI R1,0x00 ; blocktris.c:4184      LDI R1,0
.org 0x3594
    MOV16 RP1,RP0 ; blocktris.c:4185      MOV16 RP1,RP0
.org 0x3596
    POP16 RP0 ; blocktris.c:4186      POP16 RP0
.org 0x3598
    ADD16 RP0,RP1 ; blocktris.c:4187      ADD16 RP0,RP1
.org 0x359A
    LDI R1,0x00 ; blocktris.c:4188      LDI R1,0
.org 0x359D
    LDI R1,0x00 ; blocktris.c:4189      LDI R1,0
.org 0x35A0
    PUSH16 RP0 ; blocktris.c:4190      PUSH16 RP0
.org 0x35A2
    LDI16 RP0,0x000F ; blocktris.c:4191      LDI16 RP0,0x000F
.org 0x35A6
    LDI R1,0x00 ; blocktris.c:4192      LDI R1,0
.org 0x35A9
    PUSH16 RP0 ; blocktris.c:4193      PUSH16 RP0
.org 0x35AB
    LDI16 RP0,0x0002 ; blocktris.c:4194      LDI16 RP0,0x0002
.org 0x35AF
    PUSH16 RP0 ; blocktris.c:4195      PUSH16 RP0
.org 0x35B1
    LDXI R0,[RP3+6] ; blocktris.c:4196      LDXI R0,[RP3+6]
.org 0x35B4
    LDI R1,0x00 ; blocktris.c:4197      LDI R1,0
.org 0x35B7
    SAR R1 ; blocktris.c:4198      SAR R1
.org 0x35B9
    RCR R0 ; blocktris.c:4199      RCR R0
.org 0x35BB
    SAR R1 ; blocktris.c:4200      SAR R1
.org 0x35BD
    RCR R0 ; blocktris.c:4201      RCR R0
.org 0x35BF
    SAR R1 ; blocktris.c:4202      SAR R1
.org 0x35C1
    RCR R0 ; blocktris.c:4203      RCR R0
.org 0x35C3
    LDI16 RP1,0x0007 ; blocktris.c:4204      LDI16 RP1,0x0007
.org 0x35C7
    CALL 0x3964 ; blocktris.c:4205      CALL __sdiv
.org 0x35CA
    MOV16 RP0,RP2 ; blocktris.c:4206      MOV16 RP0,RP2
.org 0x35CC
    MOV16 RP1,RP0 ; blocktris.c:4207      MOV16 RP1,RP0
.org 0x35CE
    POP16 RP0 ; blocktris.c:4208      POP16 RP0
.org 0x35D0
    ADD16 RP0,RP1 ; blocktris.c:4209      ADD16 RP0,RP1
.org 0x35D2
    LDI R1,0x00 ; blocktris.c:4210      LDI R1,0
.org 0x35D5
    LDI R1,0x00 ; blocktris.c:4211      LDI R1,0
.org 0x35D8
    PUSH16 RP0 ; blocktris.c:4212      PUSH16 RP0
.org 0x35DA
    CALL 0x15E1 ; blocktris.c:4213      CALL c_707574
.org 0x35DD
    ADJSP +6 ; blocktris.c:4214      ADJSP +6
.org 0x35DF
    LDI16 RP0,0x000A ; blocktris.c:4215      LDI16 RP0,0x000A
.org 0x35E3
    PUSH16 RP0 ; blocktris.c:4216      PUSH16 RP0
.org 0x35E5
    LDXI R0,[RP3+6] ; blocktris.c:4217      LDXI R0,[RP3+6]
.org 0x35E8
    LDI R1,0x00 ; blocktris.c:4218      LDI R1,0
.org 0x35EB
    SAR R1 ; blocktris.c:4219      SAR R1
.org 0x35ED
    RCR R0 ; blocktris.c:4220      RCR R0
.org 0x35EF
    SAR R1 ; blocktris.c:4221      SAR R1
.org 0x35F1
    RCR R0 ; blocktris.c:4222      RCR R0
.org 0x35F3
    SAR R1 ; blocktris.c:4223      SAR R1
.org 0x35F5
    RCR R0 ; blocktris.c:4224      RCR R0
.org 0x35F7
    LDI16 RP1,0x000F ; blocktris.c:4225      LDI16 RP1,0x000F
.org 0x35FB
    ADD16 RP0,RP1 ; blocktris.c:4226      ADD16 RP0,RP1
.org 0x35FD
    ANDI R0,0x0F ; blocktris.c:4227      ANDI R0,15
.org 0x3600
    LDI R1,0x00 ; blocktris.c:4228      LDI R1,0
.org 0x3603
    MOV16 RP1,RP0 ; blocktris.c:4229      MOV16 RP1,RP0
.org 0x3605
    POP16 RP0 ; blocktris.c:4230      POP16 RP0
.org 0x3607
    ADD16 RP0,RP1 ; blocktris.c:4231      ADD16 RP0,RP1
.org 0x3609
    LDI R1,0x00 ; blocktris.c:4232      LDI R1,0
.org 0x360C
    LDI R1,0x00 ; blocktris.c:4233      LDI R1,0
.org 0x360F
    PUSH16 RP0 ; blocktris.c:4234      PUSH16 RP0
.org 0x3611
    LDI16 RP0,0x000F ; blocktris.c:4235      LDI16 RP0,0x000F
.org 0x3615
    LDI R1,0x00 ; blocktris.c:4236      LDI R1,0
.org 0x3618
    PUSH16 RP0 ; blocktris.c:4237      PUSH16 RP0
.org 0x361A
    LDI16 RP0,0x0000 ; blocktris.c:4238      LDI16 RP0,0x0000
.org 0x361E
    LDI R1,0x00 ; blocktris.c:4239      LDI R1,0
.org 0x3621
    PUSH16 RP0 ; blocktris.c:4240      PUSH16 RP0
.org 0x3623
    CALL 0x15E1 ; blocktris.c:4241      CALL c_707574
.org 0x3626
    ADJSP +6 ; blocktris.c:4242      ADJSP +6
.org 0x3628
    LDXI R0,[RP3+3] ; blocktris.c:4247      LDXI R0,[RP3+3]
.org 0x362B
    LDI R1,0x00 ; blocktris.c:4248      LDI R1,0
.org 0x362E
    ANDI R0,0x08 ; blocktris.c:4249      ANDI R0,8
.org 0x3631
    LDI R1,0x00 ; blocktris.c:4250      LDI R1,0
.org 0x3634
    OR R0,R1 ; blocktris.c:4251      OR R0,R1
.org 0x3636
    BNE +3 ; blocktris.c:4252      BNE +3
.org 0x3638
    JMP 0x36B6 ; blocktris.c:4253      JMP L_509
.org 0x363B
    LD R0,[0x8508] ; blocktris.c:4254      LD R0,[c_7374617465]
.org 0x363F
    LDI R1,0x00 ; blocktris.c:4255      LDI R1,0
.org 0x3642
    LDI16 RP1,0x0001 ; blocktris.c:4256      LDI16 RP1,0x0001
.org 0x3646
    CMP16 RP0,RP1 ; blocktris.c:4257      CMP16 RP0,RP1
.org 0x3648
    BNE +45 ; blocktris.c:4258      BNE L_512
.org 0x364A
    LDI16 RP0,0x0003 ; blocktris.c:4260      LDI16 RP0,0x0003
.org 0x364E
    LDI R1,0x00 ; blocktris.c:4261      LDI R1,0
.org 0x3651
    ST [0x8508],R0 ; blocktris.c:4262      ST [c_7374617465+0],R0
.org 0x3655
    CALL 0x1A50 ; blocktris.c:4263      CALL c_73696C656E6365
.org 0x3658
    LDI16 RP0,0x0017 ; blocktris.c:4264      LDI16 RP0,0x0017
.org 0x365C
    LDI R1,0x00 ; blocktris.c:4265      LDI R1,0
.org 0x365F
    PUSH16 RP0 ; blocktris.c:4266      PUSH16 RP0
.org 0x3661
    LDI16 RP0,0x001B ; blocktris.c:4267      LDI16 RP0,0x001B
.org 0x3665
    LDI R1,0x00 ; blocktris.c:4268      LDI R1,0
.org 0x3668
    PUSH16 RP0 ; blocktris.c:4269      PUSH16 RP0
.org 0x366A
    LDI16 RP0,0x3A7D ; blocktris.c:4270      LDI16 RP0,str_15
.org 0x366E
    PUSH16 RP0 ; blocktris.c:4271      PUSH16 RP0
.org 0x3670
    CALL 0x12B4 ; blocktris.c:4272      CALL c_746578745F6174
.org 0x3673
    ADJSP +6 ; blocktris.c:4273      ADJSP +6
.org 0x3675
    JR +60 ; blocktris.c:4275      JR L_513
.org 0x3677
    LD R0,[0x8508] ; blocktris.c:4277      LD R0,[c_7374617465]
.org 0x367B
    LDI R1,0x00 ; blocktris.c:4278      LDI R1,0
.org 0x367E
    LDI16 RP1,0x0003 ; blocktris.c:4279      LDI16 RP1,0x0003
.org 0x3682
    CMP16 RP0,RP1 ; blocktris.c:4280      CMP16 RP0,RP1
.org 0x3684
    BNE +42 ; blocktris.c:4281      BNE L_515
.org 0x3686
    LDI16 RP0,0x0001 ; blocktris.c:4283      LDI16 RP0,0x0001
.org 0x368A
    LDI R1,0x00 ; blocktris.c:4284      LDI R1,0
.org 0x368D
    ST [0x8508],R0 ; blocktris.c:4285      ST [c_7374617465+0],R0
.org 0x3691
    LDI16 RP0,0x0017 ; blocktris.c:4286      LDI16 RP0,0x0017
.org 0x3695
    LDI R1,0x00 ; blocktris.c:4287      LDI R1,0
.org 0x3698
    PUSH16 RP0 ; blocktris.c:4288      PUSH16 RP0
.org 0x369A
    LDI16 RP0,0x001B ; blocktris.c:4289      LDI16 RP0,0x001B
.org 0x369E
    LDI R1,0x00 ; blocktris.c:4290      LDI R1,0
.org 0x36A1
    PUSH16 RP0 ; blocktris.c:4291      PUSH16 RP0
.org 0x36A3
    LDI16 RP0,0x3A84 ; blocktris.c:4292      LDI16 RP0,str_16
.org 0x36A7
    PUSH16 RP0 ; blocktris.c:4293      PUSH16 RP0
.org 0x36A9
    CALL 0x12B4 ; blocktris.c:4294      CALL c_746578745F6174
.org 0x36AC
    ADJSP +6 ; blocktris.c:4295      ADJSP +6
.org 0x36AE
    JR +3 ; blocktris.c:4297      JR L_516
.org 0x36B0
    CALL 0x2DF9 ; blocktris.c:4299      CALL c_73746172745F67616D65
.org 0x36B3
    JMP 0x392C ; blocktris.c:4302      JMP L_484
.org 0x36B6
    LD R0,[0x8508] ; blocktris.c:4305      LD R0,[c_7374617465]
.org 0x36BA
    LDI R1,0x00 ; blocktris.c:4306      LDI R1,0
.org 0x36BD
    LDI16 RP1,0x0001 ; blocktris.c:4307      LDI16 RP1,0x0001
.org 0x36C1
    CMP16 RP0,RP1 ; blocktris.c:4308      CMP16 RP0,RP1
.org 0x36C3
    BEQ +3 ; blocktris.c:4309      BEQ L_518
.org 0x36C5
    JMP 0x392C ; blocktris.c:4311      JMP L_484
.org 0x36C8
    LDI16 RP0,0x0000 ; blocktris.c:4313      LDI16 RP0,0x0000
.org 0x36CC
    LDI R1,0x00 ; blocktris.c:4314      LDI R1,0
.org 0x36CF
    ST [0x8503],R0 ; blocktris.c:4315      ST [c_6368616E676564+0],R0
.org 0x36D3
    LDXI R0,[RP3+3] ; blocktris.c:4316      LDXI R0,[RP3+3]
.org 0x36D6
    LDI R1,0x00 ; blocktris.c:4317      LDI R1,0
.org 0x36D9
    ANDI R0,0x11 ; blocktris.c:4318      ANDI R0,17
.org 0x36DC
    LDI R1,0x00 ; blocktris.c:4319      LDI R1,0
.org 0x36DF
    OR R0,R1 ; blocktris.c:4320      OR R0,R1
.org 0x36E1
    BEQ +3 ; blocktris.c:4321      BEQ L_520
.org 0x36E3
    CALL 0x2C80 ; blocktris.c:4323      CALL c_726F74617465
.org 0x36E6
    LD R0,[0x850B] ; blocktris.c:4325      LD R0,[c_726570656174]
.org 0x36EA
    LDI R1,0x00 ; blocktris.c:4326      LDI R1,0
.org 0x36ED
    OR R0,R1 ; blocktris.c:4327      OR R0,R1
.org 0x36EF
    BEQ +16 ; blocktris.c:4328      BEQ L_522
.org 0x36F1
    LD R0,[0x850B] ; blocktris.c:4330      LD R0,[c_726570656174]
.org 0x36F5
    LDI R1,0x00 ; blocktris.c:4331      LDI R1,0
.org 0x36F8
    DEC16 RP0 ; blocktris.c:4332      DEC16 RP0
.org 0x36FA
    LDI R1,0x00 ; blocktris.c:4333      LDI R1,0
.org 0x36FD
    ST [0x850B],R0 ; blocktris.c:4334      ST [c_726570656174+0],R0
.org 0x3701
    LDXI R0,[RP3+2] ; blocktris.c:4336      LDXI R0,[RP3+2]
.org 0x3704
    LDI R1,0x00 ; blocktris.c:4337      LDI R1,0
.org 0x3707
    ANDI R0,0xC0 ; blocktris.c:4338      ANDI R0,192
.org 0x370A
    LDI R1,0x00 ; blocktris.c:4339      LDI R1,0
.org 0x370D
    OR R0,R1 ; blocktris.c:4340      OR R0,R1
.org 0x370F
    BEQ +61 ; blocktris.c:4341      BEQ L_526
.org 0x3711
    LD R0,[0x850B] ; blocktris.c:4343      LD R0,[c_726570656174]
.org 0x3715
    LDI R1,0x00 ; blocktris.c:4344      LDI R1,0
.org 0x3718
    OR R0,R1 ; blocktris.c:4345      OR R0,R1
.org 0x371A
    LDI16 RP0,0x0000 ; blocktris.c:4346      LDI16 RP0,0
.org 0x371E
    BNE +2 ; blocktris.c:4347      BNE +2
.org 0x3720
    INC16 RP0 ; blocktris.c:4348      INC16 RP0
.org 0x3722
    OR R0,R1 ; blocktris.c:4349      OR R0,R1
.org 0x3724
    BNE +24 ; blocktris.c:4350      BNE L_528
.org 0x3726
    LDXI R0,[RP3+3] ; blocktris.c:4352      LDXI R0,[RP3+3]
.org 0x3729
    LDI R1,0x00 ; blocktris.c:4353      LDI R1,0
.org 0x372C
    ANDI R0,0xC0 ; blocktris.c:4354      ANDI R0,192
.org 0x372F
    LDI R1,0x00 ; blocktris.c:4355      LDI R1,0
.org 0x3732
    OR R0,R1 ; blocktris.c:4356      OR R0,R1
.org 0x3734
    LDI16 RP0,0x0000 ; blocktris.c:4357      LDI16 RP0,0
.org 0x3738
    BEQ +2 ; blocktris.c:4358      BEQ +2
.org 0x373A
    INC16 RP0 ; blocktris.c:4359      INC16 RP0
.org 0x373C
    JR +4 ; blocktris.c:4360      JR L_529
.org 0x373E
    LDI16 RP0,0x0001 ; blocktris.c:4362      LDI16 RP0,1
.org 0x3742
    OR R0,R1 ; blocktris.c:4364      OR R0,R1
.org 0x3744
    LDI16 RP0,0x0000 ; blocktris.c:4365      LDI16 RP0,0
.org 0x3748
    BEQ +2 ; blocktris.c:4366      BEQ +2
.org 0x374A
    INC16 RP0 ; blocktris.c:4367      INC16 RP0
.org 0x374C
    JR +4 ; blocktris.c:4368      JR L_527
.org 0x374E
    LDI16 RP0,0x0000 ; blocktris.c:4370      LDI16 RP0,0
.org 0x3752
    OR R0,R1 ; blocktris.c:4372      OR R0,R1
.org 0x3754
    BNE +3 ; blocktris.c:4373      BNE +3
.org 0x3756
    JMP 0x3832 ; blocktris.c:4374      JMP L_524
.org 0x3759
    LDI16 RP0,0x0005 ; blocktris.c:4375      LDI16 RP0,0x0005
.org 0x375D
    LDI R1,0x00 ; blocktris.c:4376      LDI R1,0
.org 0x3760
    ST [0x850B],R0 ; blocktris.c:4377      ST [c_726570656174+0],R0
.org 0x3764
    LDXI R0,[RP3+2] ; blocktris.c:4378      LDXI R0,[RP3+2]
.org 0x3767
    LDI R1,0x00 ; blocktris.c:4379      LDI R1,0
.org 0x376A
    ANDI R0,0x40 ; blocktris.c:4380      ANDI R0,64
.org 0x376D
    LDI R1,0x00 ; blocktris.c:4381      LDI R1,0
.org 0x3770
    OR R0,R1 ; blocktris.c:4382      OR R0,R1
.org 0x3772
    BEQ +43 ; blocktris.c:4383      BEQ L_533
.org 0x3774
    LD16 RP0,[0x8518] ; blocktris.c:4385      LD16 RP0,[c_7078]
.org 0x3778
    DEC16 RP0 ; blocktris.c:4386      DEC16 RP0
.org 0x377A
    PUSH16 RP0 ; blocktris.c:4387      PUSH16 RP0
.org 0x377C
    LD16 RP0,[0x851A] ; blocktris.c:4388      LD16 RP0,[c_7079]
.org 0x3780
    PUSH16 RP0 ; blocktris.c:4389      PUSH16 RP0
.org 0x3782
    LD R0,[0x8505] ; blocktris.c:4390      LD R0,[c_726F74]
.org 0x3786
    LDI R1,0x00 ; blocktris.c:4391      LDI R1,0
.org 0x3789
    LDI R1,0x00 ; blocktris.c:4392      LDI R1,0
.org 0x378C
    PUSH16 RP0 ; blocktris.c:4393      PUSH16 RP0
.org 0x378E
    CALL 0x1ED8 ; blocktris.c:4394      CALL c_66697473
.org 0x3791
    ADJSP +6 ; blocktris.c:4395      ADJSP +6
.org 0x3793
    OR R0,R1 ; blocktris.c:4396      OR R0,R1
.org 0x3795
    LDI16 RP0,0x0000 ; blocktris.c:4397      LDI16 RP0,0
.org 0x3799
    BEQ +2 ; blocktris.c:4398      BEQ +2
.org 0x379B
    INC16 RP0 ; blocktris.c:4399      INC16 RP0
.org 0x379D
    JR +4 ; blocktris.c:4400      JR L_534
.org 0x379F
    LDI16 RP0,0x0000 ; blocktris.c:4402      LDI16 RP0,0
.org 0x37A3
    OR R0,R1 ; blocktris.c:4404      OR R0,R1
.org 0x37A5
    BEQ +37 ; blocktris.c:4405      BEQ L_531
.org 0x37A7
    LD16 RP0,[0x8518] ; blocktris.c:4407      LD16 RP0,[c_7078]
.org 0x37AB
    DEC16 RP0 ; blocktris.c:4408      DEC16 RP0
.org 0x37AD
    ST16 [0x8518],RP0 ; blocktris.c:4409      ST16 [c_7078+0],RP0
.org 0x37B1
    LDI16 RP0,0x0001 ; blocktris.c:4410      LDI16 RP0,0x0001
.org 0x37B5
    LDI R1,0x00 ; blocktris.c:4411      LDI R1,0
.org 0x37B8
    ST [0x8503],R0 ; blocktris.c:4412      ST [c_6368616E676564+0],R0
.org 0x37BC
    LDI16 RP0,0x0000 ; blocktris.c:4413      LDI16 RP0,0x0000
.org 0x37C0
    LDI R1,0x00 ; blocktris.c:4414      LDI R1,0
.org 0x37C3
    PUSH16 RP0 ; blocktris.c:4415      PUSH16 RP0
.org 0x37C5
    CALL 0x1AAF ; blocktris.c:4416      CALL c_656666656374
.org 0x37C8
    ADJSP +2 ; blocktris.c:4417      ADJSP +2
.org 0x37CA
    JR +102 ; blocktris.c:4419      JR L_532
.org 0x37CC
    LDXI R0,[RP3+2] ; blocktris.c:4421      LDXI R0,[RP3+2]
.org 0x37CF
    LDI R1,0x00 ; blocktris.c:4422      LDI R1,0
.org 0x37D2
    ANDI R0,0x80 ; blocktris.c:4423      ANDI R0,128
.org 0x37D5
    LDI R1,0x00 ; blocktris.c:4424      LDI R1,0
.org 0x37D8
    OR R0,R1 ; blocktris.c:4425      OR R0,R1
.org 0x37DA
    BEQ +43 ; blocktris.c:4426      BEQ L_538
.org 0x37DC
    LD16 RP0,[0x8518] ; blocktris.c:4428      LD16 RP0,[c_7078]
.org 0x37E0
    INC16 RP0 ; blocktris.c:4429      INC16 RP0
.org 0x37E2
    PUSH16 RP0 ; blocktris.c:4430      PUSH16 RP0
.org 0x37E4
    LD16 RP0,[0x851A] ; blocktris.c:4431      LD16 RP0,[c_7079]
.org 0x37E8
    PUSH16 RP0 ; blocktris.c:4432      PUSH16 RP0
.org 0x37EA
    LD R0,[0x8505] ; blocktris.c:4433      LD R0,[c_726F74]
.org 0x37EE
    LDI R1,0x00 ; blocktris.c:4434      LDI R1,0
.org 0x37F1
    LDI R1,0x00 ; blocktris.c:4435      LDI R1,0
.org 0x37F4
    PUSH16 RP0 ; blocktris.c:4436      PUSH16 RP0
.org 0x37F6
    CALL 0x1ED8 ; blocktris.c:4437      CALL c_66697473
.org 0x37F9
    ADJSP +6 ; blocktris.c:4438      ADJSP +6
.org 0x37FB
    OR R0,R1 ; blocktris.c:4439      OR R0,R1
.org 0x37FD
    LDI16 RP0,0x0000 ; blocktris.c:4440      LDI16 RP0,0
.org 0x3801
    BEQ +2 ; blocktris.c:4441      BEQ +2
.org 0x3803
    INC16 RP0 ; blocktris.c:4442      INC16 RP0
.org 0x3805
    JR +4 ; blocktris.c:4443      JR L_539
.org 0x3807
    LDI16 RP0,0x0000 ; blocktris.c:4445      LDI16 RP0,0
.org 0x380B
    OR R0,R1 ; blocktris.c:4447      OR R0,R1
.org 0x380D
    BEQ +35 ; blocktris.c:4448      BEQ L_536
.org 0x380F
    LD16 RP0,[0x8518] ; blocktris.c:4450      LD16 RP0,[c_7078]
.org 0x3813
    INC16 RP0 ; blocktris.c:4451      INC16 RP0
.org 0x3815
    ST16 [0x8518],RP0 ; blocktris.c:4452      ST16 [c_7078+0],RP0
.org 0x3819
    LDI16 RP0,0x0001 ; blocktris.c:4453      LDI16 RP0,0x0001
.org 0x381D
    LDI R1,0x00 ; blocktris.c:4454      LDI R1,0
.org 0x3820
    ST [0x8503],R0 ; blocktris.c:4455      ST [c_6368616E676564+0],R0
.org 0x3824
    LDI16 RP0,0x0000 ; blocktris.c:4456      LDI16 RP0,0x0000
.org 0x3828
    LDI R1,0x00 ; blocktris.c:4457      LDI R1,0
.org 0x382B
    PUSH16 RP0 ; blocktris.c:4458      PUSH16 RP0
.org 0x382D
    CALL 0x1AAF ; blocktris.c:4459      CALL c_656666656374
.org 0x3830
    ADJSP +2 ; blocktris.c:4460      ADJSP +2
.org 0x3832
    LDXI R0,[RP3+4] ; blocktris.c:4466      LDXI R0,[RP3+4]
.org 0x3835
    LDI R1,0x00 ; blocktris.c:4467      LDI R1,0
.org 0x3838
    OR R0,R1 ; blocktris.c:4468      OR R0,R1
.org 0x383A
    BNE +24 ; blocktris.c:4469      BNE L_543
.org 0x383C
    LDXI R0,[RP3+3] ; blocktris.c:4471      LDXI R0,[RP3+3]
.org 0x383F
    LDI R1,0x00 ; blocktris.c:4472      LDI R1,0
.org 0x3842
    ANDI R0,0x02 ; blocktris.c:4473      ANDI R0,2
.org 0x3845
    LDI R1,0x00 ; blocktris.c:4474      LDI R1,0
.org 0x3848
    OR R0,R1 ; blocktris.c:4475      OR R0,R1
.org 0x384A
    LDI16 RP0,0x0000 ; blocktris.c:4476      LDI16 RP0,0
.org 0x384E
    BEQ +2 ; blocktris.c:4477      BEQ +2
.org 0x3850
    INC16 RP0 ; blocktris.c:4478      INC16 RP0
.org 0x3852
    JR +4 ; blocktris.c:4479      JR L_544
.org 0x3854
    LDI16 RP0,0x0001 ; blocktris.c:4481      LDI16 RP0,1
.org 0x3858
    OR R0,R1 ; blocktris.c:4483      OR R0,R1
.org 0x385A
    BEQ +63 ; blocktris.c:4484      BEQ L_541
.org 0x385C
    JR +21 ; blocktris.c:4486      JR L_550
.org 0x385E
    LD16 RP0,[0x851A] ; blocktris.c:4488      LD16 RP0,[c_7079]
.org 0x3862
    INC16 RP0 ; blocktris.c:4489      INC16 RP0
.org 0x3864
    ST16 [0x851A],RP0 ; blocktris.c:4490      ST16 [c_7079+0],RP0
.org 0x3868
    LDI16 RP0,0x0002 ; blocktris.c:4491      LDI16 RP0,0x0002
.org 0x386C
    PUSH16 RP0 ; blocktris.c:4492      PUSH16 RP0
.org 0x386E
    CALL 0x268E ; blocktris.c:4493      CALL c_6164645F73636F7265
.org 0x3871
    ADJSP +2 ; blocktris.c:4494      ADJSP +2
.org 0x3873
    LD16 RP0,[0x8518] ; blocktris.c:4498      LD16 RP0,[c_7078]
.org 0x3877
    PUSH16 RP0 ; blocktris.c:4499      PUSH16 RP0
.org 0x3879
    LD16 RP0,[0x851A] ; blocktris.c:4500      LD16 RP0,[c_7079]
.org 0x387D
    INC16 RP0 ; blocktris.c:4501      INC16 RP0
.org 0x387F
    PUSH16 RP0 ; blocktris.c:4502      PUSH16 RP0
.org 0x3881
    LD R0,[0x8505] ; blocktris.c:4503      LD R0,[c_726F74]
.org 0x3885
    LDI R1,0x00 ; blocktris.c:4504      LDI R1,0
.org 0x3888
    LDI R1,0x00 ; blocktris.c:4505      LDI R1,0
.org 0x388B
    PUSH16 RP0 ; blocktris.c:4506      PUSH16 RP0
.org 0x388D
    CALL 0x1ED8 ; blocktris.c:4507      CALL c_66697473
.org 0x3890
    ADJSP +6 ; blocktris.c:4508      ADJSP +6
.org 0x3892
    OR R0,R1 ; blocktris.c:4509      OR R0,R1
.org 0x3894
    BNE -56 ; blocktris.c:4510      BNE L_547
.org 0x3896
    CALL 0x26F2 ; blocktris.c:4514      CALL c_6C6F636B
.org 0x3899
    JR +100 ; blocktris.c:4516      JR L_542
.org 0x389B
    LDI16 RP0,0x0030 ; blocktris.c:4518      LDI16 RP0,0x0030
.org 0x389F
    PUSH16 RP0 ; blocktris.c:4519      PUSH16 RP0
.org 0x38A1
    LD R0,[0x8509] ; blocktris.c:4520      LD R0,[c_6C6576656C]
.org 0x38A5
    LDI R1,0x00 ; blocktris.c:4521      LDI R1,0
.org 0x38A8
    DEC16 RP0 ; blocktris.c:4522      DEC16 RP0
.org 0x38AA
    SHL R0 ; blocktris.c:4523      SHL R0
.org 0x38AC
    RCL R1 ; blocktris.c:4524      RCL R1
.org 0x38AE
    MOV16 RP1,RP0 ; blocktris.c:4525      MOV16 RP1,RP0
.org 0x38B0
    POP16 RP0 ; blocktris.c:4526      POP16 RP0
.org 0x38B2
    SUB16 RP0,RP1 ; blocktris.c:4527      SUB16 RP0,RP1
.org 0x38B4
    LDI R1,0x00 ; blocktris.c:4528      LDI R1,0
.org 0x38B7
    LDI R1,0x00 ; blocktris.c:4529      LDI R1,0
.org 0x38BA
    STXI [RP3+5],R0 ; blocktris.c:4530      STXI [RP3+5],R0
.org 0x38BD
    LDXI R0,[RP3+2] ; blocktris.c:4531      LDXI R0,[RP3+2]
.org 0x38C0
    LDI R1,0x00 ; blocktris.c:4532      LDI R1,0
.org 0x38C3
    ANDI R0,0x20 ; blocktris.c:4533      ANDI R0,32
.org 0x38C6
    LDI R1,0x00 ; blocktris.c:4534      LDI R1,0
.org 0x38C9
    OR R0,R1 ; blocktris.c:4535      OR R0,R1
.org 0x38CB
    BEQ +10 ; blocktris.c:4536      BEQ L_553
.org 0x38CD
    LDI16 RP0,0x0003 ; blocktris.c:4538      LDI16 RP0,0x0003
.org 0x38D1
    LDI R1,0x00 ; blocktris.c:4539      LDI R1,0
.org 0x38D4
    STXI [RP3+5],R0 ; blocktris.c:4540      STXI [RP3+5],R0
.org 0x38D7
    LD R0,[0x850A] ; blocktris.c:4542      LD R0,[c_636C6F636B]
.org 0x38DB
    LDI R1,0x00 ; blocktris.c:4543      LDI R1,0
.org 0x38DE
    INC16 RP0 ; blocktris.c:4544      INC16 RP0
.org 0x38E0
    LDI R1,0x00 ; blocktris.c:4545      LDI R1,0
.org 0x38E3
    ST [0x850A],R0 ; blocktris.c:4546      ST [c_636C6F636B+0],R0
.org 0x38E7
    LDXI R2,[RP3+5] ; blocktris.c:4547      LDXI R2,[RP3+5]
.org 0x38EA
    LDI R3,0x00 ; blocktris.c:4548      LDI R3,0
.org 0x38ED
    CMP16 RP0,RP1 ; blocktris.c:4549      CMP16 RP0,RP1
.org 0x38EF
    BLT +14 ; blocktris.c:4550      BLT L_555
.org 0x38F1
    LDI16 RP0,0x0000 ; blocktris.c:4552      LDI16 RP0,0x0000
.org 0x38F5
    LDI R1,0x00 ; blocktris.c:4553      LDI R1,0
.org 0x38F8
    ST [0x850A],R0 ; blocktris.c:4554      ST [c_636C6F636B+0],R0
.org 0x38FC
    CALL 0x2C27 ; blocktris.c:4555      CALL c_646F776E
.org 0x38FF
    LD R0,[0x8508] ; blocktris.c:4560      LD R0,[c_7374617465]
.org 0x3903
    LDI R1,0x00 ; blocktris.c:4561      LDI R1,0
.org 0x3906
    LDI16 RP1,0x0001 ; blocktris.c:4562      LDI16 RP1,0x0001
.org 0x390A
    CMP16 RP0,RP1 ; blocktris.c:4563      CMP16 RP0,RP1
.org 0x390C
    BNE +19 ; blocktris.c:4564      BNE L_560
.org 0x390E
    LD R0,[0x8503] ; blocktris.c:4566      LD R0,[c_6368616E676564]
.org 0x3912
    LDI R1,0x00 ; blocktris.c:4567      LDI R1,0
.org 0x3915
    OR R0,R1 ; blocktris.c:4568      OR R0,R1
.org 0x3917
    LDI16 RP0,0x0000 ; blocktris.c:4569      LDI16 RP0,0
.org 0x391B
    BEQ +2 ; blocktris.c:4570      BEQ +2
.org 0x391D
    INC16 RP0 ; blocktris.c:4571      INC16 RP0
.org 0x391F
    JR +4 ; blocktris.c:4572      JR L_561
.org 0x3921
    LDI16 RP0,0x0000 ; blocktris.c:4574      LDI16 RP0,0
.org 0x3925
    OR R0,R1 ; blocktris.c:4576      OR R0,R1
.org 0x3927
    BEQ +3 ; blocktris.c:4577      BEQ L_558
.org 0x3929
    CALL 0x2265 ; blocktris.c:4579      CALL c_72656E646572
.org 0x392C
    LDI16 RP0,0x0001 ; blocktris.c:4584      LDI16 RP0,0x0001
.org 0x3930
    OR R0,R1 ; blocktris.c:4585      OR R0,R1
.org 0x3932
    BEQ +3 ; blocktris.c:4586      BEQ +3
.org 0x3934
    JMP 0x348F ; blocktris.c:4587      JMP L_483
.org 0x3937
    LDI16 RP0,0x0000 ; blocktris.c:4590      LDI16 RP0,0x0000
.org 0x393B
    JR +4 ; blocktris.c:4591      JR L_463
.org 0x393D
    LDI16 RP0,0x0000 ; blocktris.c:4593      LDI16 RP0,0
.org 0x3941
    LDI16 RP1,0x0010 ; blocktris.c:4595      LDI16 RP1,16
.org 0x3945
    ADD16 RP3,RP1 ; blocktris.c:4596      ADD16 RP3,RP1
.org 0x3947
    RET ; blocktris.c:4597      RET
.org 0x3948
    HALT ; blocktris.c:4599      HALT
.org 0x3949
    JR -3 ; blocktris.c:4600      JR __frame_fault
.org 0x394B
    LDI16 RP2,0x0000 ; blocktris.c:4603      LDI16 RP2,0
.org 0x394F
    SHR R3 ; blocktris.c:4605      SHR R3
.org 0x3951
    RCR R2 ; blocktris.c:4606      RCR R2
.org 0x3953
    BCC +2 ; blocktris.c:4607      BCC __mul_next
.org 0x3955
    ADD16 RP2,RP0 ; blocktris.c:4608      ADD16 RP2,RP0
.org 0x3957
    ADD16 RP0,RP0 ; blocktris.c:4610      ADD16 RP0,RP0
.org 0x3959
    TEST R3,R3 ; blocktris.c:4611      TEST R3,R3
.org 0x395B
    BNE -14 ; blocktris.c:4612      BNE __mul_loop
.org 0x395D
    TEST R2,R2 ; blocktris.c:4613      TEST R2,R2
.org 0x395F
    BNE -18 ; blocktris.c:4614      BNE __mul_loop
.org 0x3961
    MOV16 RP0,RP2 ; blocktris.c:4615      MOV16 RP0,RP2
.org 0x3963
    RET ; blocktris.c:4616      RET
.org 0x3964
    PUSH16 RP3 ; blocktris.c:4621      PUSH16 RP3
.org 0x3966
    LDI R7,0x00 ; blocktris.c:4622      LDI R7,0
.org 0x3969
    TEST R1,R1 ; blocktris.c:4623      TEST R1,R1
.org 0x396B
    BPL +9 ; blocktris.c:4624      BPL __div_rhs
.org 0x396D
    NOT R0 ; blocktris.c:4625      NOT R0
.org 0x396F
    NOT R1 ; blocktris.c:4626      NOT R1
.org 0x3971
    INC16 RP0 ; blocktris.c:4627      INC16 RP0
.org 0x3973
    LDI R7,0x03 ; blocktris.c:4628      LDI R7,3
.org 0x3976
    TEST R3,R3 ; blocktris.c:4630      TEST R3,R3
.org 0x3978
    BPL +16 ; blocktris.c:4631      BPL __div_run
.org 0x397A
    NOT R2 ; blocktris.c:4632      NOT R2
.org 0x397C
    NOT R3 ; blocktris.c:4633      NOT R3
.org 0x397E
    INC16 RP1 ; blocktris.c:4634      INC16 RP1
.org 0x3980
    XORI R7,0x01 ; blocktris.c:4635      XORI R7,1
.org 0x3983
    JR +5 ; blocktris.c:4636      JR __div_run
.org 0x3985
    PUSH16 RP3 ; blocktris.c:4638      PUSH16 RP3
.org 0x3987
    LDI R7,0x00 ; blocktris.c:4639      LDI R7,0
.org 0x398A
    MOV R6,R2 ; blocktris.c:4641      MOV R6,R2
.org 0x398C
    OR R6,R3 ; blocktris.c:4642      OR R6,R3
.org 0x398E
    BEQ +46 ; blocktris.c:4643      BEQ __div_zero
.org 0x3990
    LDI R6,0x10 ; blocktris.c:4644      LDI R6,16
.org 0x3993
    LDI16 RP2,0x0000 ; blocktris.c:4645      LDI16 RP2,0
.org 0x3997
    ADD16 RP0,RP0 ; blocktris.c:4647      ADD16 RP0,RP0
.org 0x3999
    ADC16 RP2,RP2 ; blocktris.c:4648      ADC16 RP2,RP2
.org 0x399B
    CMP16 RP2,RP1 ; blocktris.c:4649      CMP16 RP2,RP1
.org 0x399D
    BLO +4 ; blocktris.c:4650      BLO __div_next
.org 0x399F
    SUB16 RP2,RP1 ; blocktris.c:4651      SUB16 RP2,RP1
.org 0x39A1
    INC16 RP0 ; blocktris.c:4652      INC16 RP0
.org 0x39A3
    DEC R6 ; blocktris.c:4654      DEC R6
.org 0x39A5
    BNE -16 ; blocktris.c:4655      BNE __div_loop
.org 0x39A7
    SHR R7 ; blocktris.c:4656      SHR R7
.org 0x39A9
    BCC +6 ; blocktris.c:4657      BCC __div_sign_r
.org 0x39AB
    NOT R0 ; blocktris.c:4658      NOT R0
.org 0x39AD
    NOT R1 ; blocktris.c:4659      NOT R1
.org 0x39AF
    INC16 RP0 ; blocktris.c:4660      INC16 RP0
.org 0x39B1
    SHR R7 ; blocktris.c:4662      SHR R7
.org 0x39B3
    BCC +6 ; blocktris.c:4663      BCC __div_done
.org 0x39B5
    NOT R4 ; blocktris.c:4664      NOT R4
.org 0x39B7
    NOT R5 ; blocktris.c:4665      NOT R5
.org 0x39B9
    INC16 RP2 ; blocktris.c:4666      INC16 RP2
.org 0x39BB
    POP16 RP3 ; blocktris.c:4668      POP16 RP3
.org 0x39BD
    RET ; blocktris.c:4669      RET
.org 0x39BE
    HALT ; blocktris.c:4671      HALT
.org 0x39BF
    JR -3 ; blocktris.c:4672      JR __div_zero
.org 0x39C1
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x39CB
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52,0x45,0x54,0x52,0x59,0x00
.org 0x39DA
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x39E4
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x39EF
    .byte 0x53,0x43,0x4F,0x52,0x45,0x00
.org 0x39F5
    .byte 0x4C,0x49,0x4E,0x45,0x53,0x00
.org 0x39FB
    .byte 0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x3A01
    .byte 0x42,0x45,0x53,0x54,0x00
.org 0x3A06
    .byte 0x4E,0x45,0x58,0x54,0x00
.org 0x3A0B
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x55,0x50,0x20
.org 0x3A1B
    .byte 0x52,0x4F,0x54,0x41,0x54,0x45,0x00
.org 0x3A22
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x44,0x52,0x4F,0x50,0x20,0x20,0x53,0x54,0x41,0x52
.org 0x3A32
    .byte 0x54,0x20,0x50,0x41,0x55,0x53,0x45,0x00
.org 0x3A3A
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x3A45
    .byte 0x41,0x48,0x4E,0x20,0x38,0x20,0x43,0x48,0x49,0x50,0x54,0x55,0x4E,0x45,0x20,0x45
.org 0x3A55
    .byte 0x44,0x49,0x54,0x49,0x4F,0x4E,0x00
.org 0x3A5C
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x3A6C
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x3A71
    .byte 0x54,0x41,0x42,0x20,0x54,0x4F,0x20,0x45,0x58,0x49,0x54,0x00
.org 0x3A7D
    .byte 0x50,0x41,0x55,0x53,0x45,0x44,0x00
.org 0x3A84
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x3A8B
    .byte 0x00,0x01,0x02,0x03,0x02,0x02,0x02,0x02,0x00,0x01,0x02,0x03,0x01,0x01,0x01,0x01
.org 0x3A9B
    .byte 0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02
.org 0x3AAB
    .byte 0x01,0x00,0x01,0x02,0x01,0x01,0x02,0x01,0x00,0x01,0x02,0x01,0x01,0x00,0x01,0x01
.org 0x3ABB
    .byte 0x01,0x02,0x00,0x01,0x01,0x01,0x02,0x02,0x01,0x02,0x00,0x01,0x00,0x00,0x01,0x01
.org 0x3ACB
    .byte 0x00,0x01,0x01,0x02,0x02,0x01,0x02,0x01,0x00,0x01,0x01,0x02,0x01,0x00,0x01,0x00
.org 0x3ADB
    .byte 0x00,0x00,0x01,0x02,0x01,0x02,0x01,0x01,0x00,0x01,0x02,0x02,0x01,0x01,0x00,0x01
.org 0x3AEB
    .byte 0x02,0x00,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x02,0x00,0x00,0x01,0x01,0x01
.org 0x3AFB
    .byte 0x01,0x01,0x01,0x01,0x00,0x01,0x02,0x03,0x02,0x02,0x02,0x02,0x00,0x01,0x02,0x03
.org 0x3B0B
    .byte 0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01
.org 0x3B1B
    .byte 0x00,0x01,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x01,0x02
.org 0x3B2B
    .byte 0x00,0x00,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x02,0x02,0x00,0x01,0x01,0x02
.org 0x3B3B
    .byte 0x00,0x00,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x02,0x02,0x00,0x01,0x01,0x02
.org 0x3B4B
    .byte 0x00,0x01,0x01,0x01,0x00,0x00,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x02,0x02
.org 0x3B5B
    .byte 0x00,0x01,0x01,0x01,0x00,0x01,0x02,0x02,0x01,0x01,0x01,0x02,0x00,0x00,0x01,0x02
.org 0x3B6B
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x3B7B
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x3B8B
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x3B9B
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x3BAB
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x3BBB
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x3BCB
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x3BDB
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x3BEB
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x3BFB
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x3C0B
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x3C1B
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x3C2B
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x3C3B
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x3C4B
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x3C5B
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x3C67
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x3C77
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x3C87
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x3C97
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x3CA7
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x3CB7
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x3CC7
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x3CD7
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x3CE7
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x3CF7
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x3CFD
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3D0D
    .byte 0x1E,0x1C,0x1B,0x00,0x17,0x1B,0x1E,0x00,0x23,0x1E,0x1C,0x1B,0x17,0x00,0x12,0x00
.org 0x3D1D
    .byte 0x1E,0x00,0x25,0x22,0x25,0x00,0x2A,0x25,0x22,0x25,0x1E,0x00,0x19,0x1E,0x25,0x00
.org 0x3D2D
    .byte 0x20,0x1E,0x1D,0x00,0x19,0x1D,0x20,0x00,0x25,0x20,0x1E,0x1D,0x19,0x00,0x14,0x00
.org 0x3D3D
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3D4D
    .byte 0x27,0x25,0x23,0x00,0x20,0x23,0x27,0x00,0x2C,0x27,0x25,0x23,0x20,0x00,0x1B,0x00
.org 0x3D5D
    .byte 0x16,0x00,0x1D,0x1A,0x1D,0x00,0x22,0x1D,0x1A,0x1D,0x16,0x00,0x11,0x16,0x1D,0x00
.org 0x3D6D
    .byte 0x22,0x20,0x1E,0x00,0x1B,0x1E,0x22,0x00,0x27,0x22,0x20,0x1E,0x1B,0x00,0x16,0x00
.org 0x3D7D
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3D8D
    .byte 0x0B,0x00,0x0B,0x00,0x17,0x00,0x0B,0x00,0x12,0x00,0x0B,0x00,0x17,0x00,0x12,0x00
.org 0x3D9D
    .byte 0x12,0x00,0x12,0x00,0x1E,0x00,0x12,0x00,0x19,0x00,0x12,0x00,0x1E,0x00,0x19,0x00
.org 0x3DAD
    .byte 0x0D,0x00,0x0D,0x00,0x19,0x00,0x0D,0x00,0x14,0x00,0x0D,0x00,0x19,0x00,0x14,0x00
.org 0x3DBD
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3DCD
    .byte 0x14,0x00,0x14,0x00,0x20,0x00,0x14,0x00,0x1B,0x00,0x14,0x00,0x20,0x00,0x1B,0x00
.org 0x3DDD
    .byte 0x0A,0x00,0x0A,0x00,0x16,0x00,0x0A,0x00,0x11,0x00,0x0A,0x00,0x16,0x00,0x11,0x00
.org 0x3DED
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3DFD
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3E0D
    .byte 0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23
.org 0x3E1D
    .byte 0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A
.org 0x3E2D
    .byte 0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25
.org 0x3E3D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3E4D
    .byte 0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C
.org 0x3E5D
    .byte 0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22
.org 0x3E6D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3E7D
    .byte 0x00,0x00,0x12,0x01,0xFF,0x05,0xFF,0x0E,0xCF,0x08,0x5F,0x02,0x3F,0x0F,0x9F,0x04
.org 0x3E8D
    .byte 0xF0,0x0F,0xFF,0x0F,0x44,0x04,0x77,0x07,0xAA,0x0A,0xCC,0x0C,0xEE,0x0E,0xFF,0x0F
