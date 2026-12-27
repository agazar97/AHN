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
    LDI16 RP2,0x1170 ; LDI16 RP2,4464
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
    CALL 0x412B ; CALL 16683
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; dungeon_quest.c:191      LDI16 RP0,c_617274
.org 0x106A
    LDI16 RP1,0x485F ; dungeon_quest.c:192      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0120 ; dungeon_quest.c:193      LDI16 RP2,288
.org 0x1072
    PUSH16 RP3 ; dungeon_quest.c:194      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; dungeon_quest.c:196      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; dungeon_quest.c:197      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; dungeon_quest.c:198      INC16 RP0
.org 0x107A
    INC16 RP1 ; dungeon_quest.c:199      INC16 RP1
.org 0x107C
    DEC16 RP2 ; dungeon_quest.c:200      DEC16 RP2
.org 0x107E
    BNE -12 ; dungeon_quest.c:201      BNE L_1
.org 0x1080
    POP16 RP3 ; dungeon_quest.c:202      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8130 ; dungeon_quest.c:204      LDI16 RP0,c_666F6E745F726F7773
.org 0x1086
    LDI16 RP1,0x497F ; dungeon_quest.c:205      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x00FC ; dungeon_quest.c:206      LDI16 RP2,252
.org 0x108E
    PUSH16 RP3 ; dungeon_quest.c:207      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; dungeon_quest.c:209      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; dungeon_quest.c:210      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; dungeon_quest.c:211      INC16 RP0
.org 0x1096
    INC16 RP1 ; dungeon_quest.c:212      INC16 RP1
.org 0x1098
    DEC16 RP2 ; dungeon_quest.c:213      DEC16 RP2
.org 0x109A
    BNE -12 ; dungeon_quest.c:214      BNE L_2
.org 0x109C
    POP16 RP3 ; dungeon_quest.c:215      POP16 RP3
.org 0x109E
    LDI16 RP0,0x822C ; dungeon_quest.c:217      LDI16 RP0,c_6E6F746573
.org 0x10A2
    LDI16 RP1,0x4A7B ; dungeon_quest.c:218      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x0030 ; dungeon_quest.c:219      LDI16 RP2,48
.org 0x10AA
    PUSH16 RP3 ; dungeon_quest.c:220      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; dungeon_quest.c:222      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; dungeon_quest.c:223      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; dungeon_quest.c:224      INC16 RP0
.org 0x10B2
    INC16 RP1 ; dungeon_quest.c:225      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; dungeon_quest.c:226      DEC16 RP2
.org 0x10B6
    BNE -12 ; dungeon_quest.c:227      BNE L_3
.org 0x10B8
    POP16 RP3 ; dungeon_quest.c:228      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x825C ; dungeon_quest.c:230      LDI16 RP0,c_636F6C6F7273
.org 0x10BE
    LDI16 RP1,0x4AAB ; dungeon_quest.c:231      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0020 ; dungeon_quest.c:232      LDI16 RP2,32
.org 0x10C6
    PUSH16 RP3 ; dungeon_quest.c:233      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; dungeon_quest.c:235      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; dungeon_quest.c:236      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; dungeon_quest.c:237      INC16 RP0
.org 0x10CE
    INC16 RP1 ; dungeon_quest.c:238      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; dungeon_quest.c:239      DEC16 RP2
.org 0x10D2
    BNE -12 ; dungeon_quest.c:240      BNE L_4
.org 0x10D4
    POP16 RP3 ; dungeon_quest.c:241      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x827C ; dungeon_quest.c:243      LDI16 RP0,c_6D656C6F6479
.org 0x10DA
    LDI16 RP1,0x4ACB ; dungeon_quest.c:244      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0010 ; dungeon_quest.c:245      LDI16 RP2,16
.org 0x10E2
    PUSH16 RP3 ; dungeon_quest.c:246      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; dungeon_quest.c:248      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; dungeon_quest.c:249      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; dungeon_quest.c:250      INC16 RP0
.org 0x10EA
    INC16 RP1 ; dungeon_quest.c:251      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; dungeon_quest.c:252      DEC16 RP2
.org 0x10EE
    BNE -12 ; dungeon_quest.c:253      BNE L_5
.org 0x10F0
    POP16 RP3 ; dungeon_quest.c:254      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x828C ; dungeon_quest.c:256      LDI16 RP0,c_666C6F6F7230
.org 0x10F6
    LDI16 RP1,0x4ADB ; dungeon_quest.c:257      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0326 ; dungeon_quest.c:258      LDI16 RP2,806
.org 0x10FE
    PUSH16 RP3 ; dungeon_quest.c:259      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; dungeon_quest.c:261      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; dungeon_quest.c:262      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; dungeon_quest.c:263      INC16 RP0
.org 0x1106
    INC16 RP1 ; dungeon_quest.c:264      INC16 RP1
.org 0x1108
    DEC16 RP2 ; dungeon_quest.c:265      DEC16 RP2
.org 0x110A
    BNE -12 ; dungeon_quest.c:266      BNE L_6
.org 0x110C
    POP16 RP3 ; dungeon_quest.c:267      POP16 RP3
.org 0x110E
    LDI16 RP0,0x85B2 ; dungeon_quest.c:269      LDI16 RP0,c_666C6F6F7231
.org 0x1112
    LDI16 RP1,0x4E01 ; dungeon_quest.c:270      LDI16 RP1,init_6
.org 0x1116
    LDI16 RP2,0x0326 ; dungeon_quest.c:271      LDI16 RP2,806
.org 0x111A
    PUSH16 RP3 ; dungeon_quest.c:272      PUSH16 RP3
.org 0x111C
    LDX R6,[RP1] ; dungeon_quest.c:274      LDX R6,[RP1]
.org 0x111E
    STX [RP0],R6 ; dungeon_quest.c:275      STX [RP0],R6
.org 0x1120
    INC16 RP0 ; dungeon_quest.c:276      INC16 RP0
.org 0x1122
    INC16 RP1 ; dungeon_quest.c:277      INC16 RP1
.org 0x1124
    DEC16 RP2 ; dungeon_quest.c:278      DEC16 RP2
.org 0x1126
    BNE -12 ; dungeon_quest.c:279      BNE L_7
.org 0x1128
    POP16 RP3 ; dungeon_quest.c:280      POP16 RP3
.org 0x112A
    LDI16 RP0,0x88D8 ; dungeon_quest.c:282      LDI16 RP0,c_666C6F6F7232
.org 0x112E
    LDI16 RP1,0x5127 ; dungeon_quest.c:283      LDI16 RP1,init_7
.org 0x1132
    LDI16 RP2,0x0326 ; dungeon_quest.c:284      LDI16 RP2,806
.org 0x1136
    PUSH16 RP3 ; dungeon_quest.c:285      PUSH16 RP3
.org 0x1138
    LDX R6,[RP1] ; dungeon_quest.c:287      LDX R6,[RP1]
.org 0x113A
    STX [RP0],R6 ; dungeon_quest.c:288      STX [RP0],R6
.org 0x113C
    INC16 RP0 ; dungeon_quest.c:289      INC16 RP0
.org 0x113E
    INC16 RP1 ; dungeon_quest.c:290      INC16 RP1
.org 0x1140
    DEC16 RP2 ; dungeon_quest.c:291      DEC16 RP2
.org 0x1142
    BNE -12 ; dungeon_quest.c:292      BNE L_8
.org 0x1144
    POP16 RP3 ; dungeon_quest.c:293      POP16 RP3
.org 0x1146
    LDI16 RP0,0x8F68 ; dungeon_quest.c:295      LDI16 RP0,c_73686F745F7069746368
.org 0x114A
    LDI16 RP1,0x544D ; dungeon_quest.c:296      LDI16 RP1,init_8
.org 0x114E
    LDI16 RP2,0x0012 ; dungeon_quest.c:297      LDI16 RP2,18
.org 0x1152
    PUSH16 RP3 ; dungeon_quest.c:298      PUSH16 RP3
.org 0x1154
    LDX R6,[RP1] ; dungeon_quest.c:300      LDX R6,[RP1]
.org 0x1156
    STX [RP0],R6 ; dungeon_quest.c:301      STX [RP0],R6
.org 0x1158
    INC16 RP0 ; dungeon_quest.c:302      INC16 RP0
.org 0x115A
    INC16 RP1 ; dungeon_quest.c:303      INC16 RP1
.org 0x115C
    DEC16 RP2 ; dungeon_quest.c:304      DEC16 RP2
.org 0x115E
    BNE -12 ; dungeon_quest.c:305      BNE L_9
.org 0x1160
    POP16 RP3 ; dungeon_quest.c:306      POP16 RP3
.org 0x1162
    LDI16 RP0,0x8F7A ; dungeon_quest.c:308      LDI16 RP0,c_7468656D655F7069746368
.org 0x1166
    LDI16 RP1,0x545F ; dungeon_quest.c:309      LDI16 RP1,init_9
.org 0x116A
    LDI16 RP2,0x0096 ; dungeon_quest.c:310      LDI16 RP2,150
.org 0x116E
    PUSH16 RP3 ; dungeon_quest.c:311      PUSH16 RP3
.org 0x1170
    LDX R6,[RP1] ; dungeon_quest.c:313      LDX R6,[RP1]
.org 0x1172
    STX [RP0],R6 ; dungeon_quest.c:314      STX [RP0],R6
.org 0x1174
    INC16 RP0 ; dungeon_quest.c:315      INC16 RP0
.org 0x1176
    INC16 RP1 ; dungeon_quest.c:316      INC16 RP1
.org 0x1178
    DEC16 RP2 ; dungeon_quest.c:317      DEC16 RP2
.org 0x117A
    BNE -12 ; dungeon_quest.c:318      BNE L_10
.org 0x117C
    POP16 RP3 ; dungeon_quest.c:319      POP16 RP3
.org 0x117E
    LDI16 RP0,0x9010 ; dungeon_quest.c:321      LDI16 RP0,c_7468656D655F73636F7265
.org 0x1182
    LDI16 RP1,0x54F5 ; dungeon_quest.c:322      LDI16 RP1,init_10
.org 0x1186
    LDI16 RP2,0x0140 ; dungeon_quest.c:323      LDI16 RP2,320
.org 0x118A
    PUSH16 RP3 ; dungeon_quest.c:324      PUSH16 RP3
.org 0x118C
    LDX R6,[RP1] ; dungeon_quest.c:326      LDX R6,[RP1]
.org 0x118E
    STX [RP0],R6 ; dungeon_quest.c:327      STX [RP0],R6
.org 0x1190
    INC16 RP0 ; dungeon_quest.c:328      INC16 RP0
.org 0x1192
    INC16 RP1 ; dungeon_quest.c:329      INC16 RP1
.org 0x1194
    DEC16 RP2 ; dungeon_quest.c:330      DEC16 RP2
.org 0x1196
    BNE -12 ; dungeon_quest.c:331      BNE L_11
.org 0x1198
    POP16 RP3 ; dungeon_quest.c:332      POP16 RP3
.org 0x119A
    LDI16 RP0,0x9150 ; dungeon_quest.c:334      LDI16 RP0,c_66616E66617265
.org 0x119E
    LDI16 RP1,0x5635 ; dungeon_quest.c:335      LDI16 RP1,init_11
.org 0x11A2
    LDI16 RP2,0x0030 ; dungeon_quest.c:336      LDI16 RP2,48
.org 0x11A6
    PUSH16 RP3 ; dungeon_quest.c:337      PUSH16 RP3
.org 0x11A8
    LDX R6,[RP1] ; dungeon_quest.c:339      LDX R6,[RP1]
.org 0x11AA
    STX [RP0],R6 ; dungeon_quest.c:340      STX [RP0],R6
.org 0x11AC
    INC16 RP0 ; dungeon_quest.c:341      INC16 RP0
.org 0x11AE
    INC16 RP1 ; dungeon_quest.c:342      INC16 RP1
.org 0x11B0
    DEC16 RP2 ; dungeon_quest.c:343      DEC16 RP2
.org 0x11B2
    BNE -12 ; dungeon_quest.c:344      BNE L_12
.org 0x11B4
    POP16 RP3 ; dungeon_quest.c:345      POP16 RP3
.org 0x11B6
    RET ; dungeon_quest.c:346      RET
.org 0x11B7
    LDI16 RP1,0x0008 ; dungeon_quest.c:350      LDI16 RP1,8
.org 0x11BB
    SUB16 RP3,RP1 ; dungeon_quest.c:351      SUB16 RP3,RP1
.org 0x11BD
    LDI16 RP1,0xA000 ; dungeon_quest.c:352      LDI16 RP1,0xA000
.org 0x11C1
    CMP16 RP3,RP1 ; dungeon_quest.c:353      CMP16 RP3,RP1
.org 0x11C3
    BHS +3 ; dungeon_quest.c:354      BHS +3
.org 0x11C5
    JMP 0x46CB ; dungeon_quest.c:355      JMP __frame_fault
.org 0x11C8
    LDS16 RP0,[SP+2] ; dungeon_quest.c:356      LDS16 RP0,[SP+2]
.org 0x11CB
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:357      STXI16 [RP3+0],RP0
.org 0x11CE
    LDI16 RP0,0xF104 ; dungeon_quest.c:359      LDI16 RP0,0xF104
.org 0x11D2
    PUSH16 RP0 ; dungeon_quest.c:360      PUSH16 RP0
.org 0x11D4
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:361      LDXI16 RP0,[RP3+0]
.org 0x11D7
    LDI R1,0x00 ; dungeon_quest.c:362      LDI R1,0
.org 0x11DA
    LDI R1,0x00 ; dungeon_quest.c:363      LDI R1,0
.org 0x11DD
    POP16 RP1 ; dungeon_quest.c:364      POP16 RP1
.org 0x11DF
    STX [RP1],R0 ; dungeon_quest.c:365      STX [RP1],R0
.org 0x11E1
    LDI16 RP0,0xF105 ; dungeon_quest.c:366      LDI16 RP0,0xF105
.org 0x11E5
    PUSH16 RP0 ; dungeon_quest.c:367      PUSH16 RP0
.org 0x11E7
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:368      LDXI16 RP0,[RP3+0]
.org 0x11EA
    MOV R0,R1 ; dungeon_quest.c:369      MOV R0,R1
.org 0x11EC
    LDI R1,0x00 ; dungeon_quest.c:370      LDI R1,0
.org 0x11EF
    LDI R1,0x00 ; dungeon_quest.c:371      LDI R1,0
.org 0x11F2
    LDI R1,0x00 ; dungeon_quest.c:372      LDI R1,0
.org 0x11F5
    POP16 RP1 ; dungeon_quest.c:373      POP16 RP1
.org 0x11F7
    STX [RP1],R0 ; dungeon_quest.c:374      STX [RP1],R0
.org 0x11F9
    LDI16 RP0,0x0000 ; dungeon_quest.c:376      LDI16 RP0,0
.org 0x11FD
    LDI16 RP1,0x0008 ; dungeon_quest.c:378      LDI16 RP1,8
.org 0x1201
    ADD16 RP3,RP1 ; dungeon_quest.c:379      ADD16 RP3,RP1
.org 0x1203
    RET ; dungeon_quest.c:380      RET
.org 0x1204
    LDI16 RP1,0x0008 ; dungeon_quest.c:384      LDI16 RP1,8
.org 0x1208
    SUB16 RP3,RP1 ; dungeon_quest.c:385      SUB16 RP3,RP1
.org 0x120A
    LDI16 RP1,0xA000 ; dungeon_quest.c:386      LDI16 RP1,0xA000
.org 0x120E
    CMP16 RP3,RP1 ; dungeon_quest.c:387      CMP16 RP3,RP1
.org 0x1210
    BHS +3 ; dungeon_quest.c:388      BHS +3
.org 0x1212
    JMP 0x46CB ; dungeon_quest.c:389      JMP __frame_fault
.org 0x1215
    LDS16 RP0,[SP+2] ; dungeon_quest.c:390      LDS16 RP0,[SP+2]
.org 0x1218
    STXI [RP3+0],R0 ; dungeon_quest.c:391      STXI [RP3+0],R0
.org 0x121B
    LDI16 RP0,0xF106 ; dungeon_quest.c:393      LDI16 RP0,0xF106
.org 0x121F
    PUSH16 RP0 ; dungeon_quest.c:394      PUSH16 RP0
.org 0x1221
    LDXI R0,[RP3+0] ; dungeon_quest.c:395      LDXI R0,[RP3+0]
.org 0x1224
    LDI R1,0x00 ; dungeon_quest.c:396      LDI R1,0
.org 0x1227
    LDI R1,0x00 ; dungeon_quest.c:397      LDI R1,0
.org 0x122A
    POP16 RP1 ; dungeon_quest.c:398      POP16 RP1
.org 0x122C
    STX [RP1],R0 ; dungeon_quest.c:399      STX [RP1],R0
.org 0x122E
    LDI16 RP0,0xF106 ; dungeon_quest.c:400      LDI16 RP0,0xF106
.org 0x1232
    PUSH16 RP0 ; dungeon_quest.c:401      PUSH16 RP0
.org 0x1234
    LDI16 RP0,0x0000 ; dungeon_quest.c:402      LDI16 RP0,0x0000
.org 0x1238
    LDI R1,0x00 ; dungeon_quest.c:403      LDI R1,0
.org 0x123B
    POP16 RP1 ; dungeon_quest.c:404      POP16 RP1
.org 0x123D
    STX [RP1],R0 ; dungeon_quest.c:405      STX [RP1],R0
.org 0x123F
    LDI16 RP0,0x0000 ; dungeon_quest.c:407      LDI16 RP0,0
.org 0x1243
    LDI16 RP1,0x0008 ; dungeon_quest.c:409      LDI16 RP1,8
.org 0x1247
    ADD16 RP3,RP1 ; dungeon_quest.c:410      ADD16 RP3,RP1
.org 0x1249
    RET ; dungeon_quest.c:411      RET
.org 0x124A
    LDI16 RP1,0x0008 ; dungeon_quest.c:415      LDI16 RP1,8
.org 0x124E
    SUB16 RP3,RP1 ; dungeon_quest.c:416      SUB16 RP3,RP1
.org 0x1250
    LDI16 RP1,0xA000 ; dungeon_quest.c:417      LDI16 RP1,0xA000
.org 0x1254
    CMP16 RP3,RP1 ; dungeon_quest.c:418      CMP16 RP3,RP1
.org 0x1256
    BHS +3 ; dungeon_quest.c:419      BHS +3
.org 0x1258
    JMP 0x46CB ; dungeon_quest.c:420      JMP __frame_fault
.org 0x125B
    LDS16 RP0,[SP+2] ; dungeon_quest.c:421      LDS16 RP0,[SP+2]
.org 0x125E
    STXI [RP3+0],R0 ; dungeon_quest.c:422      STXI [RP3+0],R0
.org 0x1261
    LDXI R0,[RP3+0] ; dungeon_quest.c:424      LDXI R0,[RP3+0]
.org 0x1264
    LDI R1,0x00 ; dungeon_quest.c:425      LDI R1,0
.org 0x1267
    LDI16 RP1,0x0041 ; dungeon_quest.c:426      LDI16 RP1,0x0041
.org 0x126B
    CMP16 RP0,RP1 ; dungeon_quest.c:427      CMP16 RP0,RP1
.org 0x126D
    BLT +34 ; dungeon_quest.c:428      BLT L_24
.org 0x126F
    LDXI R0,[RP3+0] ; dungeon_quest.c:430      LDXI R0,[RP3+0]
.org 0x1272
    LDI R1,0x00 ; dungeon_quest.c:431      LDI R1,0
.org 0x1275
    LDI16 RP1,0x005A ; dungeon_quest.c:432      LDI16 RP1,0x005A
.org 0x1279
    CMP16 RP0,RP1 ; dungeon_quest.c:433      CMP16 RP0,RP1
.org 0x127B
    LDI16 RP0,0x0001 ; dungeon_quest.c:434      LDI16 RP0,1
.org 0x127F
    BLE +4 ; dungeon_quest.c:435      BLE +4
.org 0x1281
    LDI16 RP0,0x0000 ; dungeon_quest.c:436      LDI16 RP0,0
.org 0x1285
    OR R0,R1 ; dungeon_quest.c:437      OR R0,R1
.org 0x1287
    LDI16 RP0,0x0000 ; dungeon_quest.c:438      LDI16 RP0,0
.org 0x128B
    BEQ +2 ; dungeon_quest.c:439      BEQ +2
.org 0x128D
    INC16 RP0 ; dungeon_quest.c:440      INC16 RP0
.org 0x128F
    JR +4 ; dungeon_quest.c:441      JR L_25
.org 0x1291
    LDI16 RP0,0x0000 ; dungeon_quest.c:443      LDI16 RP0,0
.org 0x1295
    OR R0,R1 ; dungeon_quest.c:445      OR R0,R1
.org 0x1297
    BEQ +26 ; dungeon_quest.c:446      BEQ L_22
.org 0x1299
    LDI16 RP0,0x0020 ; dungeon_quest.c:448      LDI16 RP0,0x0020
.org 0x129D
    LDXI R2,[RP3+0] ; dungeon_quest.c:449      LDXI R2,[RP3+0]
.org 0x12A0
    LDI R3,0x00 ; dungeon_quest.c:450      LDI R3,0
.org 0x12A3
    ADD16 RP0,RP1 ; dungeon_quest.c:451      ADD16 RP0,RP1
.org 0x12A5
    LDI16 RP1,0x0041 ; dungeon_quest.c:452      LDI16 RP1,0x0041
.org 0x12A9
    SUB16 RP0,RP1 ; dungeon_quest.c:453      SUB16 RP0,RP1
.org 0x12AB
    LDI R1,0x00 ; dungeon_quest.c:454      LDI R1,0
.org 0x12AE
    LDI R1,0x00 ; dungeon_quest.c:455      LDI R1,0
.org 0x12B1
    JR +95 ; dungeon_quest.c:456      JR L_19
.org 0x12B3
    LDXI R0,[RP3+0] ; dungeon_quest.c:458      LDXI R0,[RP3+0]
.org 0x12B6
    LDI R1,0x00 ; dungeon_quest.c:459      LDI R1,0
.org 0x12B9
    LDI16 RP1,0x0030 ; dungeon_quest.c:460      LDI16 RP1,0x0030
.org 0x12BD
    CMP16 RP0,RP1 ; dungeon_quest.c:461      CMP16 RP0,RP1
.org 0x12BF
    BLT +34 ; dungeon_quest.c:462      BLT L_28
.org 0x12C1
    LDXI R0,[RP3+0] ; dungeon_quest.c:464      LDXI R0,[RP3+0]
.org 0x12C4
    LDI R1,0x00 ; dungeon_quest.c:465      LDI R1,0
.org 0x12C7
    LDI16 RP1,0x0039 ; dungeon_quest.c:466      LDI16 RP1,0x0039
.org 0x12CB
    CMP16 RP0,RP1 ; dungeon_quest.c:467      CMP16 RP0,RP1
.org 0x12CD
    LDI16 RP0,0x0001 ; dungeon_quest.c:468      LDI16 RP0,1
.org 0x12D1
    BLE +4 ; dungeon_quest.c:469      BLE +4
.org 0x12D3
    LDI16 RP0,0x0000 ; dungeon_quest.c:470      LDI16 RP0,0
.org 0x12D7
    OR R0,R1 ; dungeon_quest.c:471      OR R0,R1
.org 0x12D9
    LDI16 RP0,0x0000 ; dungeon_quest.c:472      LDI16 RP0,0
.org 0x12DD
    BEQ +2 ; dungeon_quest.c:473      BEQ +2
.org 0x12DF
    INC16 RP0 ; dungeon_quest.c:474      INC16 RP0
.org 0x12E1
    JR +4 ; dungeon_quest.c:475      JR L_29
.org 0x12E3
    LDI16 RP0,0x0000 ; dungeon_quest.c:477      LDI16 RP0,0
.org 0x12E7
    OR R0,R1 ; dungeon_quest.c:479      OR R0,R1
.org 0x12E9
    BEQ +26 ; dungeon_quest.c:480      BEQ L_26
.org 0x12EB
    LDI16 RP0,0x003A ; dungeon_quest.c:482      LDI16 RP0,0x003A
.org 0x12EF
    LDXI R2,[RP3+0] ; dungeon_quest.c:483      LDXI R2,[RP3+0]
.org 0x12F2
    LDI R3,0x00 ; dungeon_quest.c:484      LDI R3,0
.org 0x12F5
    ADD16 RP0,RP1 ; dungeon_quest.c:485      ADD16 RP0,RP1
.org 0x12F7
    LDI16 RP1,0x0030 ; dungeon_quest.c:486      LDI16 RP1,0x0030
.org 0x12FB
    SUB16 RP0,RP1 ; dungeon_quest.c:487      SUB16 RP0,RP1
.org 0x12FD
    LDI R1,0x00 ; dungeon_quest.c:488      LDI R1,0
.org 0x1300
    LDI R1,0x00 ; dungeon_quest.c:489      LDI R1,0
.org 0x1303
    JR +13 ; dungeon_quest.c:490      JR L_19
.org 0x1305
    LDI16 RP0,0x0000 ; dungeon_quest.c:492      LDI16 RP0,0x0000
.org 0x1309
    LDI R1,0x00 ; dungeon_quest.c:493      LDI R1,0
.org 0x130C
    JR +4 ; dungeon_quest.c:494      JR L_19
.org 0x130E
    LDI16 RP0,0x0000 ; dungeon_quest.c:496      LDI16 RP0,0
.org 0x1312
    LDI16 RP1,0x0008 ; dungeon_quest.c:498      LDI16 RP1,8
.org 0x1316
    ADD16 RP3,RP1 ; dungeon_quest.c:499      ADD16 RP3,RP1
.org 0x1318
    RET ; dungeon_quest.c:500      RET
.org 0x1319
    LDI16 RP1,0x0008 ; dungeon_quest.c:504      LDI16 RP1,8
.org 0x131D
    SUB16 RP3,RP1 ; dungeon_quest.c:505      SUB16 RP3,RP1
.org 0x131F
    LDI16 RP1,0xA000 ; dungeon_quest.c:506      LDI16 RP1,0xA000
.org 0x1323
    CMP16 RP3,RP1 ; dungeon_quest.c:507      CMP16 RP3,RP1
.org 0x1325
    BHS +3 ; dungeon_quest.c:508      BHS +3
.org 0x1327
    JMP 0x46CB ; dungeon_quest.c:509      JMP __frame_fault
.org 0x132A
    LDS16 RP0,[SP+6] ; dungeon_quest.c:510      LDS16 RP0,[SP+6]
.org 0x132D
    STXI [RP3+0],R0 ; dungeon_quest.c:511      STXI [RP3+0],R0
.org 0x1330
    LDS16 RP0,[SP+4] ; dungeon_quest.c:512      LDS16 RP0,[SP+4]
.org 0x1333
    STXI [RP3+1],R0 ; dungeon_quest.c:513      STXI [RP3+1],R0
.org 0x1336
    LDS16 RP0,[SP+2] ; dungeon_quest.c:514      LDS16 RP0,[SP+2]
.org 0x1339
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:515      STXI16 [RP3+2],RP0
.org 0x133C
    LDI16 RP0,0xD600 ; dungeon_quest.c:517      LDI16 RP0,0xD600
.org 0x1340
    PUSH16 RP0 ; dungeon_quest.c:518      PUSH16 RP0
.org 0x1342
    LDXI R0,[RP3+1] ; dungeon_quest.c:519      LDXI R0,[RP3+1]
.org 0x1345
    LDI R1,0x00 ; dungeon_quest.c:520      LDI R1,0
.org 0x1348
    LDI R2,0x07 ; dungeon_quest.c:521      LDI R2,7
.org 0x134B
    SHL R0 ; dungeon_quest.c:523      SHL R0
.org 0x134D
    RCL R1 ; dungeon_quest.c:524      RCL R1
.org 0x134F
    DEC R2 ; dungeon_quest.c:525      DEC R2
.org 0x1351
    BNE -8 ; dungeon_quest.c:526      BNE L_33
.org 0x1353
    MOV16 RP1,RP0 ; dungeon_quest.c:527      MOV16 RP1,RP0
.org 0x1355
    POP16 RP0 ; dungeon_quest.c:528      POP16 RP0
.org 0x1357
    ADD16 RP0,RP1 ; dungeon_quest.c:529      ADD16 RP0,RP1
.org 0x1359
    PUSH16 RP0 ; dungeon_quest.c:530      PUSH16 RP0
.org 0x135B
    LDXI R0,[RP3+0] ; dungeon_quest.c:531      LDXI R0,[RP3+0]
.org 0x135E
    LDI R1,0x00 ; dungeon_quest.c:532      LDI R1,0
.org 0x1361
    SHL R0 ; dungeon_quest.c:533      SHL R0
.org 0x1363
    RCL R1 ; dungeon_quest.c:534      RCL R1
.org 0x1365
    MOV16 RP1,RP0 ; dungeon_quest.c:535      MOV16 RP1,RP0
.org 0x1367
    POP16 RP0 ; dungeon_quest.c:536      POP16 RP0
.org 0x1369
    ADD16 RP0,RP1 ; dungeon_quest.c:537      ADD16 RP0,RP1
.org 0x136B
    PUSH16 RP0 ; dungeon_quest.c:538      PUSH16 RP0
.org 0x136D
    CALL 0x11B7 ; dungeon_quest.c:539      CALL c_61646472657373
.org 0x1370
    ADJSP +2 ; dungeon_quest.c:540      ADJSP +2
.org 0x1372
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:542      LDXI16 RP0,[RP3+2]
.org 0x1375
    LDX R0,[RP0] ; dungeon_quest.c:543      LDX R0,[RP0]
.org 0x1377
    LDI R1,0x00 ; dungeon_quest.c:544      LDI R1,0
.org 0x137A
    OR R0,R1 ; dungeon_quest.c:545      OR R0,R1
.org 0x137C
    BEQ +41 ; dungeon_quest.c:546      BEQ L_37
.org 0x137E
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:548      LDXI16 RP0,[RP3+2]
.org 0x1381
    LDX R0,[RP0] ; dungeon_quest.c:549      LDX R0,[RP0]
.org 0x1383
    LDI R1,0x00 ; dungeon_quest.c:550      LDI R1,0
.org 0x1386
    LDI R1,0x00 ; dungeon_quest.c:551      LDI R1,0
.org 0x1389
    LDI R1,0x00 ; dungeon_quest.c:552      LDI R1,0
.org 0x138C
    PUSH16 RP0 ; dungeon_quest.c:553      PUSH16 RP0
.org 0x138E
    CALL 0x124A ; dungeon_quest.c:554      CALL c_676C797068
.org 0x1391
    ADJSP +2 ; dungeon_quest.c:555      ADJSP +2
.org 0x1393
    LDI R1,0x00 ; dungeon_quest.c:556      LDI R1,0
.org 0x1396
    PUSH16 RP0 ; dungeon_quest.c:557      PUSH16 RP0
.org 0x1398
    CALL 0x1204 ; dungeon_quest.c:558      CALL c_74696C65
.org 0x139B
    ADJSP +2 ; dungeon_quest.c:559      ADJSP +2
.org 0x139D
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:560      LDXI16 RP0,[RP3+2]
.org 0x13A0
    INC16 RP0 ; dungeon_quest.c:561      INC16 RP0
.org 0x13A2
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:562      STXI16 [RP3+2],RP0
.org 0x13A5
    JR -53 ; dungeon_quest.c:565      JR L_35
.org 0x13A7
    LDI16 RP0,0x0000 ; dungeon_quest.c:569      LDI16 RP0,0
.org 0x13AB
    LDI16 RP1,0x0008 ; dungeon_quest.c:571      LDI16 RP1,8
.org 0x13AF
    ADD16 RP3,RP1 ; dungeon_quest.c:572      ADD16 RP3,RP1
.org 0x13B1
    RET ; dungeon_quest.c:573      RET
.org 0x13B2
    LDI16 RP1,0x0008 ; dungeon_quest.c:577      LDI16 RP1,8
.org 0x13B6
    SUB16 RP3,RP1 ; dungeon_quest.c:578      SUB16 RP3,RP1
.org 0x13B8
    LDI16 RP1,0xA000 ; dungeon_quest.c:579      LDI16 RP1,0xA000
.org 0x13BC
    CMP16 RP3,RP1 ; dungeon_quest.c:580      CMP16 RP3,RP1
.org 0x13BE
    BHS +3 ; dungeon_quest.c:581      BHS +3
.org 0x13C0
    JMP 0x46CB ; dungeon_quest.c:582      JMP __frame_fault
.org 0x13C3
    LDS16 RP0,[SP+6] ; dungeon_quest.c:583      LDS16 RP0,[SP+6]
.org 0x13C6
    STXI [RP3+0],R0 ; dungeon_quest.c:584      STXI [RP3+0],R0
.org 0x13C9
    LDS16 RP0,[SP+4] ; dungeon_quest.c:585      LDS16 RP0,[SP+4]
.org 0x13CC
    STXI [RP3+1],R0 ; dungeon_quest.c:586      STXI [RP3+1],R0
.org 0x13CF
    LDS16 RP0,[SP+2] ; dungeon_quest.c:587      LDS16 RP0,[SP+2]
.org 0x13D2
    STXI [RP3+2],R0 ; dungeon_quest.c:588      STXI [RP3+2],R0
.org 0x13D5
    LDI16 RP0,0xD600 ; dungeon_quest.c:590      LDI16 RP0,0xD600
.org 0x13D9
    PUSH16 RP0 ; dungeon_quest.c:591      PUSH16 RP0
.org 0x13DB
    LDXI R0,[RP3+1] ; dungeon_quest.c:592      LDXI R0,[RP3+1]
.org 0x13DE
    LDI R1,0x00 ; dungeon_quest.c:593      LDI R1,0
.org 0x13E1
    LDI R2,0x07 ; dungeon_quest.c:594      LDI R2,7
.org 0x13E4
    SHL R0 ; dungeon_quest.c:596      SHL R0
.org 0x13E6
    RCL R1 ; dungeon_quest.c:597      RCL R1
.org 0x13E8
    DEC R2 ; dungeon_quest.c:598      DEC R2
.org 0x13EA
    BNE -8 ; dungeon_quest.c:599      BNE L_42
.org 0x13EC
    MOV16 RP1,RP0 ; dungeon_quest.c:600      MOV16 RP1,RP0
.org 0x13EE
    POP16 RP0 ; dungeon_quest.c:601      POP16 RP0
.org 0x13F0
    ADD16 RP0,RP1 ; dungeon_quest.c:602      ADD16 RP0,RP1
.org 0x13F2
    PUSH16 RP0 ; dungeon_quest.c:603      PUSH16 RP0
.org 0x13F4
    LDXI R0,[RP3+0] ; dungeon_quest.c:604      LDXI R0,[RP3+0]
.org 0x13F7
    LDI R1,0x00 ; dungeon_quest.c:605      LDI R1,0
.org 0x13FA
    SHL R0 ; dungeon_quest.c:606      SHL R0
.org 0x13FC
    RCL R1 ; dungeon_quest.c:607      RCL R1
.org 0x13FE
    MOV16 RP1,RP0 ; dungeon_quest.c:608      MOV16 RP1,RP0
.org 0x1400
    POP16 RP0 ; dungeon_quest.c:609      POP16 RP0
.org 0x1402
    ADD16 RP0,RP1 ; dungeon_quest.c:610      ADD16 RP0,RP1
.org 0x1404
    PUSH16 RP0 ; dungeon_quest.c:611      PUSH16 RP0
.org 0x1406
    CALL 0x11B7 ; dungeon_quest.c:612      CALL c_61646472657373
.org 0x1409
    ADJSP +2 ; dungeon_quest.c:613      ADJSP +2
.org 0x140B
    LDI16 RP0,0x003A ; dungeon_quest.c:614      LDI16 RP0,0x003A
.org 0x140F
    PUSH16 RP0 ; dungeon_quest.c:615      PUSH16 RP0
.org 0x1411
    LDXI R0,[RP3+2] ; dungeon_quest.c:616      LDXI R0,[RP3+2]
.org 0x1414
    LDI R1,0x00 ; dungeon_quest.c:617      LDI R1,0
.org 0x1417
    LDI16 RP1,0x000A ; dungeon_quest.c:618      LDI16 RP1,0x000A
.org 0x141B
    CALL 0x46E7 ; dungeon_quest.c:619      CALL __sdiv
.org 0x141E
    MOV16 RP1,RP0 ; dungeon_quest.c:620      MOV16 RP1,RP0
.org 0x1420
    POP16 RP0 ; dungeon_quest.c:621      POP16 RP0
.org 0x1422
    ADD16 RP0,RP1 ; dungeon_quest.c:622      ADD16 RP0,RP1
.org 0x1424
    LDI R1,0x00 ; dungeon_quest.c:623      LDI R1,0
.org 0x1427
    LDI R1,0x00 ; dungeon_quest.c:624      LDI R1,0
.org 0x142A
    PUSH16 RP0 ; dungeon_quest.c:625      PUSH16 RP0
.org 0x142C
    CALL 0x1204 ; dungeon_quest.c:626      CALL c_74696C65
.org 0x142F
    ADJSP +2 ; dungeon_quest.c:627      ADJSP +2
.org 0x1431
    LDI16 RP0,0x003A ; dungeon_quest.c:628      LDI16 RP0,0x003A
.org 0x1435
    PUSH16 RP0 ; dungeon_quest.c:629      PUSH16 RP0
.org 0x1437
    LDXI R0,[RP3+2] ; dungeon_quest.c:630      LDXI R0,[RP3+2]
.org 0x143A
    LDI R1,0x00 ; dungeon_quest.c:631      LDI R1,0
.org 0x143D
    LDI16 RP1,0x000A ; dungeon_quest.c:632      LDI16 RP1,0x000A
.org 0x1441
    CALL 0x46E7 ; dungeon_quest.c:633      CALL __sdiv
.org 0x1444
    MOV16 RP0,RP2 ; dungeon_quest.c:634      MOV16 RP0,RP2
.org 0x1446
    MOV16 RP1,RP0 ; dungeon_quest.c:635      MOV16 RP1,RP0
.org 0x1448
    POP16 RP0 ; dungeon_quest.c:636      POP16 RP0
.org 0x144A
    ADD16 RP0,RP1 ; dungeon_quest.c:637      ADD16 RP0,RP1
.org 0x144C
    LDI R1,0x00 ; dungeon_quest.c:638      LDI R1,0
.org 0x144F
    LDI R1,0x00 ; dungeon_quest.c:639      LDI R1,0
.org 0x1452
    PUSH16 RP0 ; dungeon_quest.c:640      PUSH16 RP0
.org 0x1454
    CALL 0x1204 ; dungeon_quest.c:641      CALL c_74696C65
.org 0x1457
    ADJSP +2 ; dungeon_quest.c:642      ADJSP +2
.org 0x1459
    LDI16 RP0,0x0000 ; dungeon_quest.c:644      LDI16 RP0,0
.org 0x145D
    LDI16 RP1,0x0008 ; dungeon_quest.c:646      LDI16 RP1,8
.org 0x1461
    ADD16 RP3,RP1 ; dungeon_quest.c:647      ADD16 RP3,RP1
.org 0x1463
    RET ; dungeon_quest.c:648      RET
.org 0x1464
    LDI16 RP1,0x0008 ; dungeon_quest.c:652      LDI16 RP1,8
.org 0x1468
    SUB16 RP3,RP1 ; dungeon_quest.c:653      SUB16 RP3,RP1
.org 0x146A
    LDI16 RP1,0xA000 ; dungeon_quest.c:654      LDI16 RP1,0xA000
.org 0x146E
    CMP16 RP3,RP1 ; dungeon_quest.c:655      CMP16 RP3,RP1
.org 0x1470
    BHS +3 ; dungeon_quest.c:656      BHS +3
.org 0x1472
    JMP 0x46CB ; dungeon_quest.c:657      JMP __frame_fault
.org 0x1475
    LDS16 RP0,[SP+6] ; dungeon_quest.c:658      LDS16 RP0,[SP+6]
.org 0x1478
    STXI [RP3+0],R0 ; dungeon_quest.c:659      STXI [RP3+0],R0
.org 0x147B
    LDS16 RP0,[SP+4] ; dungeon_quest.c:660      LDS16 RP0,[SP+4]
.org 0x147E
    STXI [RP3+1],R0 ; dungeon_quest.c:661      STXI [RP3+1],R0
.org 0x1481
    LDS16 RP0,[SP+2] ; dungeon_quest.c:662      LDS16 RP0,[SP+2]
.org 0x1484
    STXI [RP3+2],R0 ; dungeon_quest.c:663      STXI [RP3+2],R0
.org 0x1487
    LDI16 RP0,0xD600 ; dungeon_quest.c:665      LDI16 RP0,0xD600
.org 0x148B
    PUSH16 RP0 ; dungeon_quest.c:666      PUSH16 RP0
.org 0x148D
    LDXI R0,[RP3+1] ; dungeon_quest.c:667      LDXI R0,[RP3+1]
.org 0x1490
    LDI R1,0x00 ; dungeon_quest.c:668      LDI R1,0
.org 0x1493
    LDI16 RP1,0x0004 ; dungeon_quest.c:669      LDI16 RP1,0x0004
.org 0x1497
    ADD16 RP0,RP1 ; dungeon_quest.c:670      ADD16 RP0,RP1
.org 0x1499
    LDI R2,0x07 ; dungeon_quest.c:671      LDI R2,7
.org 0x149C
    SHL R0 ; dungeon_quest.c:673      SHL R0
.org 0x149E
    RCL R1 ; dungeon_quest.c:674      RCL R1
.org 0x14A0
    DEC R2 ; dungeon_quest.c:675      DEC R2
.org 0x14A2
    BNE -8 ; dungeon_quest.c:676      BNE L_46
.org 0x14A4
    MOV16 RP1,RP0 ; dungeon_quest.c:677      MOV16 RP1,RP0
.org 0x14A6
    POP16 RP0 ; dungeon_quest.c:678      POP16 RP0
.org 0x14A8
    ADD16 RP0,RP1 ; dungeon_quest.c:679      ADD16 RP0,RP1
.org 0x14AA
    PUSH16 RP0 ; dungeon_quest.c:680      PUSH16 RP0
.org 0x14AC
    LDXI R0,[RP3+0] ; dungeon_quest.c:681      LDXI R0,[RP3+0]
.org 0x14AF
    LDI R1,0x00 ; dungeon_quest.c:682      LDI R1,0
.org 0x14B2
    INC16 RP0 ; dungeon_quest.c:683      INC16 RP0
.org 0x14B4
    INC16 RP0 ; dungeon_quest.c:684      INC16 RP0
.org 0x14B6
    SHL R0 ; dungeon_quest.c:685      SHL R0
.org 0x14B8
    RCL R1 ; dungeon_quest.c:686      RCL R1
.org 0x14BA
    MOV16 RP1,RP0 ; dungeon_quest.c:687      MOV16 RP1,RP0
.org 0x14BC
    POP16 RP0 ; dungeon_quest.c:688      POP16 RP0
.org 0x14BE
    ADD16 RP0,RP1 ; dungeon_quest.c:689      ADD16 RP0,RP1
.org 0x14C0
    PUSH16 RP0 ; dungeon_quest.c:690      PUSH16 RP0
.org 0x14C2
    CALL 0x11B7 ; dungeon_quest.c:691      CALL c_61646472657373
.org 0x14C5
    ADJSP +2 ; dungeon_quest.c:692      ADJSP +2
.org 0x14C7
    LDXI R0,[RP3+2] ; dungeon_quest.c:693      LDXI R0,[RP3+2]
.org 0x14CA
    LDI R1,0x00 ; dungeon_quest.c:694      LDI R1,0
.org 0x14CD
    LDI R1,0x00 ; dungeon_quest.c:695      LDI R1,0
.org 0x14D0
    PUSH16 RP0 ; dungeon_quest.c:696      PUSH16 RP0
.org 0x14D2
    CALL 0x1204 ; dungeon_quest.c:697      CALL c_74696C65
.org 0x14D5
    ADJSP +2 ; dungeon_quest.c:698      ADJSP +2
.org 0x14D7
    LDI16 RP0,0x0000 ; dungeon_quest.c:700      LDI16 RP0,0
.org 0x14DB
    LDI16 RP1,0x0008 ; dungeon_quest.c:702      LDI16 RP1,8
.org 0x14DF
    ADD16 RP3,RP1 ; dungeon_quest.c:703      ADD16 RP3,RP1
.org 0x14E1
    RET ; dungeon_quest.c:704      RET
.org 0x14E2
    LDI16 RP1,0x0008 ; dungeon_quest.c:708      LDI16 RP1,8
.org 0x14E6
    SUB16 RP3,RP1 ; dungeon_quest.c:709      SUB16 RP3,RP1
.org 0x14E8
    LDI16 RP1,0xA000 ; dungeon_quest.c:710      LDI16 RP1,0xA000
.org 0x14EC
    CMP16 RP3,RP1 ; dungeon_quest.c:711      CMP16 RP3,RP1
.org 0x14EE
    BHS +3 ; dungeon_quest.c:712      BHS +3
.org 0x14F0
    JMP 0x46CB ; dungeon_quest.c:713      JMP __frame_fault
.org 0x14F3
    LDS16 RP0,[SP+4] ; dungeon_quest.c:714      LDS16 RP0,[SP+4]
.org 0x14F6
    STXI [RP3+0],R0 ; dungeon_quest.c:715      STXI [RP3+0],R0
.org 0x14F9
    LDS16 RP0,[SP+2] ; dungeon_quest.c:716      LDS16 RP0,[SP+2]
.org 0x14FC
    STXI [RP3+1],R0 ; dungeon_quest.c:717      STXI [RP3+1],R0
.org 0x14FF
    LDXI R0,[RP3+1] ; dungeon_quest.c:719      LDXI R0,[RP3+1]
.org 0x1502
    LDI R1,0x00 ; dungeon_quest.c:720      LDI R1,0
.org 0x1505
    LDI16 RP1,0x0023 ; dungeon_quest.c:721      LDI16 RP1,0x0023
.org 0x1509
    CALL 0x46CE ; dungeon_quest.c:722      CALL __mul
.org 0x150C
    LDXI R2,[RP3+0] ; dungeon_quest.c:723      LDXI R2,[RP3+0]
.org 0x150F
    LDI R3,0x00 ; dungeon_quest.c:724      LDI R3,0
.org 0x1512
    ADD16 RP0,RP1 ; dungeon_quest.c:725      ADD16 RP0,RP1
.org 0x1514
    JR +4 ; dungeon_quest.c:726      JR L_47
.org 0x1516
    LDI16 RP0,0x0000 ; dungeon_quest.c:728      LDI16 RP0,0
.org 0x151A
    LDI16 RP1,0x0008 ; dungeon_quest.c:730      LDI16 RP1,8
.org 0x151E
    ADD16 RP3,RP1 ; dungeon_quest.c:731      ADD16 RP3,RP1
.org 0x1520
    RET ; dungeon_quest.c:732      RET
.org 0x1521
    LDI16 RP1,0x000C ; dungeon_quest.c:736      LDI16 RP1,12
.org 0x1525
    SUB16 RP3,RP1 ; dungeon_quest.c:737      SUB16 RP3,RP1
.org 0x1527
    LDI16 RP1,0xA000 ; dungeon_quest.c:738      LDI16 RP1,0xA000
.org 0x152B
    CMP16 RP3,RP1 ; dungeon_quest.c:739      CMP16 RP3,RP1
.org 0x152D
    BHS +3 ; dungeon_quest.c:740      BHS +3
.org 0x152F
    JMP 0x46CB ; dungeon_quest.c:741      JMP __frame_fault
.org 0x1532
    LDS16 RP0,[SP+4] ; dungeon_quest.c:742      LDS16 RP0,[SP+4]
.org 0x1535
    STXI [RP3+0],R0 ; dungeon_quest.c:743      STXI [RP3+0],R0
.org 0x1538
    LDS16 RP0,[SP+2] ; dungeon_quest.c:744      LDS16 RP0,[SP+2]
.org 0x153B
    STXI [RP3+1],R0 ; dungeon_quest.c:745      STXI [RP3+1],R0
.org 0x153E
    LDI16 RP0,0x8BFE ; dungeon_quest.c:747      LDI16 RP0,c_776F726C64
.org 0x1542
    PUSH16 RP0 ; dungeon_quest.c:748      PUSH16 RP0
.org 0x1544
    LDXI R0,[RP3+0] ; dungeon_quest.c:749      LDXI R0,[RP3+0]
.org 0x1547
    LDI R1,0x00 ; dungeon_quest.c:750      LDI R1,0
.org 0x154A
    LDI R1,0x00 ; dungeon_quest.c:751      LDI R1,0
.org 0x154D
    PUSH16 RP0 ; dungeon_quest.c:752      PUSH16 RP0
.org 0x154F
    LDXI R0,[RP3+1] ; dungeon_quest.c:753      LDXI R0,[RP3+1]
.org 0x1552
    LDI R1,0x00 ; dungeon_quest.c:754      LDI R1,0
.org 0x1555
    LDI R1,0x00 ; dungeon_quest.c:755      LDI R1,0
.org 0x1558
    PUSH16 RP0 ; dungeon_quest.c:756      PUSH16 RP0
.org 0x155A
    CALL 0x14E2 ; dungeon_quest.c:757      CALL c_706F73
.org 0x155D
    ADJSP +4 ; dungeon_quest.c:758      ADJSP +4
.org 0x155F
    MOV16 RP1,RP0 ; dungeon_quest.c:759      MOV16 RP1,RP0
.org 0x1561
    POP16 RP0 ; dungeon_quest.c:760      POP16 RP0
.org 0x1563
    ADD16 RP0,RP1 ; dungeon_quest.c:761      ADD16 RP0,RP1
.org 0x1565
    LDX R0,[RP0] ; dungeon_quest.c:762      LDX R0,[RP0]
.org 0x1567
    LDI R1,0x00 ; dungeon_quest.c:763      LDI R1,0
.org 0x156A
    LDI R1,0x00 ; dungeon_quest.c:764      LDI R1,0
.org 0x156D
    STXI [RP3+2],R0 ; dungeon_quest.c:765      STXI [RP3+2],R0
.org 0x1570
    LDXI R0,[RP3+2] ; dungeon_quest.c:767      LDXI R0,[RP3+2]
.org 0x1573
    LDI R1,0x00 ; dungeon_quest.c:768      LDI R1,0
.org 0x1576
    LDI16 RP1,0x0023 ; dungeon_quest.c:769      LDI16 RP1,0x0023
.org 0x157A
    CMP16 RP0,RP1 ; dungeon_quest.c:770      CMP16 RP0,RP1
.org 0x157C
    BNE +9 ; dungeon_quest.c:771      BNE L_54
.org 0x157E
    LDI16 RP0,0x0001 ; dungeon_quest.c:773      LDI16 RP0,0x0001
.org 0x1582
    LDI R1,0x00 ; dungeon_quest.c:774      LDI R1,0
.org 0x1585
    JR +105 ; dungeon_quest.c:775      JR L_50
.org 0x1587
    LDXI R0,[RP3+2] ; dungeon_quest.c:777      LDXI R0,[RP3+2]
.org 0x158A
    LDI R1,0x00 ; dungeon_quest.c:778      LDI R1,0
.org 0x158D
    LDI16 RP1,0x0045 ; dungeon_quest.c:779      LDI16 RP1,0x0045
.org 0x1591
    CMP16 RP0,RP1 ; dungeon_quest.c:780      CMP16 RP0,RP1
.org 0x1593
    BNE +9 ; dungeon_quest.c:781      BNE L_56
.org 0x1595
    LDI16 RP0,0x0002 ; dungeon_quest.c:783      LDI16 RP0,0x0002
.org 0x1599
    LDI R1,0x00 ; dungeon_quest.c:784      LDI R1,0
.org 0x159C
    JR +82 ; dungeon_quest.c:785      JR L_50
.org 0x159E
    LDXI R0,[RP3+2] ; dungeon_quest.c:787      LDXI R0,[RP3+2]
.org 0x15A1
    LDI R1,0x00 ; dungeon_quest.c:788      LDI R1,0
.org 0x15A4
    LDI16 RP1,0x0047 ; dungeon_quest.c:789      LDI16 RP1,0x0047
.org 0x15A8
    CMP16 RP0,RP1 ; dungeon_quest.c:790      CMP16 RP0,RP1
.org 0x15AA
    BNE +9 ; dungeon_quest.c:791      BNE L_58
.org 0x15AC
    LDI16 RP0,0x0003 ; dungeon_quest.c:793      LDI16 RP0,0x0003
.org 0x15B0
    LDI R1,0x00 ; dungeon_quest.c:794      LDI R1,0
.org 0x15B3
    JR +59 ; dungeon_quest.c:795      JR L_50
.org 0x15B5
    LDXI R0,[RP3+2] ; dungeon_quest.c:797      LDXI R0,[RP3+2]
.org 0x15B8
    LDI R1,0x00 ; dungeon_quest.c:798      LDI R1,0
.org 0x15BB
    LDI16 RP1,0x004B ; dungeon_quest.c:799      LDI16 RP1,0x004B
.org 0x15BF
    CMP16 RP0,RP1 ; dungeon_quest.c:800      CMP16 RP0,RP1
.org 0x15C1
    BNE +9 ; dungeon_quest.c:801      BNE L_60
.org 0x15C3
    LDI16 RP0,0x0004 ; dungeon_quest.c:803      LDI16 RP0,0x0004
.org 0x15C7
    LDI R1,0x00 ; dungeon_quest.c:804      LDI R1,0
.org 0x15CA
    JR +36 ; dungeon_quest.c:805      JR L_50
.org 0x15CC
    LDXI R0,[RP3+2] ; dungeon_quest.c:807      LDXI R0,[RP3+2]
.org 0x15CF
    LDI R1,0x00 ; dungeon_quest.c:808      LDI R1,0
.org 0x15D2
    LDI16 RP1,0x0048 ; dungeon_quest.c:809      LDI16 RP1,0x0048
.org 0x15D6
    CMP16 RP0,RP1 ; dungeon_quest.c:810      CMP16 RP0,RP1
.org 0x15D8
    BNE +9 ; dungeon_quest.c:811      BNE L_62
.org 0x15DA
    LDI16 RP0,0x0005 ; dungeon_quest.c:813      LDI16 RP0,0x0005
.org 0x15DE
    LDI R1,0x00 ; dungeon_quest.c:814      LDI R1,0
.org 0x15E1
    JR +13 ; dungeon_quest.c:815      JR L_50
.org 0x15E3
    LDI16 RP0,0x0000 ; dungeon_quest.c:817      LDI16 RP0,0x0000
.org 0x15E7
    LDI R1,0x00 ; dungeon_quest.c:818      LDI R1,0
.org 0x15EA
    JR +4 ; dungeon_quest.c:819      JR L_50
.org 0x15EC
    LDI16 RP0,0x0000 ; dungeon_quest.c:821      LDI16 RP0,0
.org 0x15F0
    LDI16 RP1,0x000C ; dungeon_quest.c:823      LDI16 RP1,12
.org 0x15F4
    ADD16 RP3,RP1 ; dungeon_quest.c:824      ADD16 RP3,RP1
.org 0x15F6
    RET ; dungeon_quest.c:825      RET
.org 0x15F7
    LDI16 RP1,0x000E ; dungeon_quest.c:829      LDI16 RP1,14
.org 0x15FB
    SUB16 RP3,RP1 ; dungeon_quest.c:830      SUB16 RP3,RP1
.org 0x15FD
    LDI16 RP1,0xA000 ; dungeon_quest.c:831      LDI16 RP1,0xA000
.org 0x1601
    CMP16 RP3,RP1 ; dungeon_quest.c:832      CMP16 RP3,RP1
.org 0x1603
    BHS +3 ; dungeon_quest.c:833      BHS +3
.org 0x1605
    JMP 0x46CB ; dungeon_quest.c:834      JMP __frame_fault
.org 0x1608
    LDS16 RP0,[SP+4] ; dungeon_quest.c:835      LDS16 RP0,[SP+4]
.org 0x160B
    STXI [RP3+0],R0 ; dungeon_quest.c:836      STXI [RP3+0],R0
.org 0x160E
    LDS16 RP0,[SP+2] ; dungeon_quest.c:837      LDS16 RP0,[SP+2]
.org 0x1611
    STXI [RP3+1],R0 ; dungeon_quest.c:838      STXI [RP3+1],R0
.org 0x1614
    LDXI R0,[RP3+0] ; dungeon_quest.c:841      LDXI R0,[RP3+0]
.org 0x1617
    LDI R1,0x00 ; dungeon_quest.c:842      LDI R1,0
.org 0x161A
    LD R2,[0x8F28] ; dungeon_quest.c:843      LD R2,[c_7078]
.org 0x161E
    LDI R3,0x00 ; dungeon_quest.c:844      LDI R3,0
.org 0x1621
    CMP16 RP0,RP1 ; dungeon_quest.c:845      CMP16 RP0,RP1
.org 0x1623
    BNE +37 ; dungeon_quest.c:846      BNE L_70
.org 0x1625
    LDXI R0,[RP3+1] ; dungeon_quest.c:848      LDXI R0,[RP3+1]
.org 0x1628
    LDI R1,0x00 ; dungeon_quest.c:849      LDI R1,0
.org 0x162B
    LD R2,[0x8F29] ; dungeon_quest.c:850      LD R2,[c_7079]
.org 0x162F
    LDI R3,0x00 ; dungeon_quest.c:851      LDI R3,0
.org 0x1632
    CMP16 RP0,RP1 ; dungeon_quest.c:852      CMP16 RP0,RP1
.org 0x1634
    LDI16 RP0,0x0001 ; dungeon_quest.c:853      LDI16 RP0,1
.org 0x1638
    BEQ +4 ; dungeon_quest.c:854      BEQ +4
.org 0x163A
    LDI16 RP0,0x0000 ; dungeon_quest.c:855      LDI16 RP0,0
.org 0x163E
    OR R0,R1 ; dungeon_quest.c:856      OR R0,R1
.org 0x1640
    LDI16 RP0,0x0000 ; dungeon_quest.c:857      LDI16 RP0,0
.org 0x1644
    BEQ +2 ; dungeon_quest.c:858      BEQ +2
.org 0x1646
    INC16 RP0 ; dungeon_quest.c:859      INC16 RP0
.org 0x1648
    JR +4 ; dungeon_quest.c:860      JR L_71
.org 0x164A
    LDI16 RP0,0x0000 ; dungeon_quest.c:862      LDI16 RP0,0
.org 0x164E
    OR R0,R1 ; dungeon_quest.c:864      OR R0,R1
.org 0x1650
    BEQ +43 ; dungeon_quest.c:865      BEQ L_68
.org 0x1652
    LDXI R0,[RP3+0] ; dungeon_quest.c:867      LDXI R0,[RP3+0]
.org 0x1655
    LDI R1,0x00 ; dungeon_quest.c:868      LDI R1,0
.org 0x1658
    LDI R1,0x00 ; dungeon_quest.c:869      LDI R1,0
.org 0x165B
    PUSH16 RP0 ; dungeon_quest.c:870      PUSH16 RP0
.org 0x165D
    LDXI R0,[RP3+1] ; dungeon_quest.c:871      LDXI R0,[RP3+1]
.org 0x1660
    LDI R1,0x00 ; dungeon_quest.c:872      LDI R1,0
.org 0x1663
    LDI R1,0x00 ; dungeon_quest.c:873      LDI R1,0
.org 0x1666
    PUSH16 RP0 ; dungeon_quest.c:874      PUSH16 RP0
.org 0x1668
    LDI16 RP0,0x0006 ; dungeon_quest.c:875      LDI16 RP0,0x0006
.org 0x166C
    LDI R1,0x00 ; dungeon_quest.c:876      LDI R1,0
.org 0x166F
    PUSH16 RP0 ; dungeon_quest.c:877      PUSH16 RP0
.org 0x1671
    CALL 0x1464 ; dungeon_quest.c:878      CALL c_707574
.org 0x1674
    ADJSP +6 ; dungeon_quest.c:879      ADJSP +6
.org 0x1676
    LDI16 RP0,0x0000 ; dungeon_quest.c:880      LDI16 RP0,0
.org 0x167A
    JMP 0x186F ; dungeon_quest.c:881      JMP L_64
.org 0x167D
    LDI16 RP0,0x0000 ; dungeon_quest.c:884      LDI16 RP0,0x0000
.org 0x1681
    LDI R1,0x00 ; dungeon_quest.c:885      LDI R1,0
.org 0x1684
    STXI [RP3+2],R0 ; dungeon_quest.c:886      STXI [RP3+2],R0
.org 0x1687
    LDXI R0,[RP3+2] ; dungeon_quest.c:888      LDXI R0,[RP3+2]
.org 0x168A
    LDI R1,0x00 ; dungeon_quest.c:889      LDI R1,0
.org 0x168D
    LDI16 RP1,0x0007 ; dungeon_quest.c:890      LDI16 RP1,0x0007
.org 0x1691
    CMP16 RP0,RP1 ; dungeon_quest.c:891      CMP16 RP0,RP1
.org 0x1693
    BLT +3 ; dungeon_quest.c:892      BLT +3
.org 0x1695
    JMP 0x1757 ; dungeon_quest.c:893      JMP L_76
.org 0x1698
    LDI16 RP0,0x8F3C ; dungeon_quest.c:894      LDI16 RP0,c_6568
.org 0x169C
    LDXI R2,[RP3+2] ; dungeon_quest.c:895      LDXI R2,[RP3+2]
.org 0x169F
    LDI R3,0x00 ; dungeon_quest.c:896      LDI R3,0
.org 0x16A2
    ADD16 RP0,RP1 ; dungeon_quest.c:897      ADD16 RP0,RP1
.org 0x16A4
    LDX R0,[RP0] ; dungeon_quest.c:898      LDX R0,[RP0]
.org 0x16A6
    LDI R1,0x00 ; dungeon_quest.c:899      LDI R1,0
.org 0x16A9
    OR R0,R1 ; dungeon_quest.c:900      OR R0,R1
.org 0x16AB
    BEQ +47 ; dungeon_quest.c:901      BEQ L_81
.org 0x16AD
    LDI16 RP0,0x8F2E ; dungeon_quest.c:903      LDI16 RP0,c_6578
.org 0x16B1
    LDXI R2,[RP3+2] ; dungeon_quest.c:904      LDXI R2,[RP3+2]
.org 0x16B4
    LDI R3,0x00 ; dungeon_quest.c:905      LDI R3,0
.org 0x16B7
    ADD16 RP0,RP1 ; dungeon_quest.c:906      ADD16 RP0,RP1
.org 0x16B9
    LDX R0,[RP0] ; dungeon_quest.c:907      LDX R0,[RP0]
.org 0x16BB
    LDI R1,0x00 ; dungeon_quest.c:908      LDI R1,0
.org 0x16BE
    LDXI R2,[RP3+0] ; dungeon_quest.c:909      LDXI R2,[RP3+0]
.org 0x16C1
    LDI R3,0x00 ; dungeon_quest.c:910      LDI R3,0
.org 0x16C4
    CMP16 RP0,RP1 ; dungeon_quest.c:911      CMP16 RP0,RP1
.org 0x16C6
    LDI16 RP0,0x0001 ; dungeon_quest.c:912      LDI16 RP0,1
.org 0x16CA
    BEQ +4 ; dungeon_quest.c:913      BEQ +4
.org 0x16CC
    LDI16 RP0,0x0000 ; dungeon_quest.c:914      LDI16 RP0,0
.org 0x16D0
    OR R0,R1 ; dungeon_quest.c:915      OR R0,R1
.org 0x16D2
    LDI16 RP0,0x0000 ; dungeon_quest.c:916      LDI16 RP0,0
.org 0x16D6
    BEQ +2 ; dungeon_quest.c:917      BEQ +2
.org 0x16D8
    INC16 RP0 ; dungeon_quest.c:918      INC16 RP0
.org 0x16DA
    JR +4 ; dungeon_quest.c:919      JR L_82
.org 0x16DC
    LDI16 RP0,0x0000 ; dungeon_quest.c:921      LDI16 RP0,0
.org 0x16E0
    OR R0,R1 ; dungeon_quest.c:923      OR R0,R1
.org 0x16E2
    BEQ +47 ; dungeon_quest.c:924      BEQ L_79
.org 0x16E4
    LDI16 RP0,0x8F35 ; dungeon_quest.c:926      LDI16 RP0,c_6579
.org 0x16E8
    LDXI R2,[RP3+2] ; dungeon_quest.c:927      LDXI R2,[RP3+2]
.org 0x16EB
    LDI R3,0x00 ; dungeon_quest.c:928      LDI R3,0
.org 0x16EE
    ADD16 RP0,RP1 ; dungeon_quest.c:929      ADD16 RP0,RP1
.org 0x16F0
    LDX R0,[RP0] ; dungeon_quest.c:930      LDX R0,[RP0]
.org 0x16F2
    LDI R1,0x00 ; dungeon_quest.c:931      LDI R1,0
.org 0x16F5
    LDXI R2,[RP3+1] ; dungeon_quest.c:932      LDXI R2,[RP3+1]
.org 0x16F8
    LDI R3,0x00 ; dungeon_quest.c:933      LDI R3,0
.org 0x16FB
    CMP16 RP0,RP1 ; dungeon_quest.c:934      CMP16 RP0,RP1
.org 0x16FD
    LDI16 RP0,0x0001 ; dungeon_quest.c:935      LDI16 RP0,1
.org 0x1701
    BEQ +4 ; dungeon_quest.c:936      BEQ +4
.org 0x1703
    LDI16 RP0,0x0000 ; dungeon_quest.c:937      LDI16 RP0,0
.org 0x1707
    OR R0,R1 ; dungeon_quest.c:938      OR R0,R1
.org 0x1709
    LDI16 RP0,0x0000 ; dungeon_quest.c:939      LDI16 RP0,0
.org 0x170D
    BEQ +2 ; dungeon_quest.c:940      BEQ +2
.org 0x170F
    INC16 RP0 ; dungeon_quest.c:941      INC16 RP0
.org 0x1711
    JR +4 ; dungeon_quest.c:942      JR L_80
.org 0x1713
    LDI16 RP0,0x0000 ; dungeon_quest.c:944      LDI16 RP0,0
.org 0x1717
    OR R0,R1 ; dungeon_quest.c:946      OR R0,R1
.org 0x1719
    BEQ +43 ; dungeon_quest.c:947      BEQ L_77
.org 0x171B
    LDXI R0,[RP3+0] ; dungeon_quest.c:949      LDXI R0,[RP3+0]
.org 0x171E
    LDI R1,0x00 ; dungeon_quest.c:950      LDI R1,0
.org 0x1721
    LDI R1,0x00 ; dungeon_quest.c:951      LDI R1,0
.org 0x1724
    PUSH16 RP0 ; dungeon_quest.c:952      PUSH16 RP0
.org 0x1726
    LDXI R0,[RP3+1] ; dungeon_quest.c:953      LDXI R0,[RP3+1]
.org 0x1729
    LDI R1,0x00 ; dungeon_quest.c:954      LDI R1,0
.org 0x172C
    LDI R1,0x00 ; dungeon_quest.c:955      LDI R1,0
.org 0x172F
    PUSH16 RP0 ; dungeon_quest.c:956      PUSH16 RP0
.org 0x1731
    LDI16 RP0,0x0007 ; dungeon_quest.c:957      LDI16 RP0,0x0007
.org 0x1735
    LDI R1,0x00 ; dungeon_quest.c:958      LDI R1,0
.org 0x1738
    PUSH16 RP0 ; dungeon_quest.c:959      PUSH16 RP0
.org 0x173A
    CALL 0x1464 ; dungeon_quest.c:960      CALL c_707574
.org 0x173D
    ADJSP +6 ; dungeon_quest.c:961      ADJSP +6
.org 0x173F
    LDI16 RP0,0x0000 ; dungeon_quest.c:962      LDI16 RP0,0
.org 0x1743
    JMP 0x186F ; dungeon_quest.c:963      JMP L_64
.org 0x1746
    LDXI R0,[RP3+2] ; dungeon_quest.c:967      LDXI R0,[RP3+2]
.org 0x1749
    LDI R1,0x00 ; dungeon_quest.c:968      LDI R1,0
.org 0x174C
    INC16 RP0 ; dungeon_quest.c:969      INC16 RP0
.org 0x174E
    LDI R1,0x00 ; dungeon_quest.c:970      LDI R1,0
.org 0x1751
    STXI [RP3+2],R0 ; dungeon_quest.c:971      STXI [RP3+2],R0
.org 0x1754
    JMP 0x1687 ; dungeon_quest.c:972      JMP L_74
.org 0x1757
    LDI16 RP0,0x0000 ; dungeon_quest.c:975      LDI16 RP0,0x0000
.org 0x175B
    LDI R1,0x00 ; dungeon_quest.c:976      LDI R1,0
.org 0x175E
    STXI [RP3+2],R0 ; dungeon_quest.c:977      STXI [RP3+2],R0
.org 0x1761
    LDXI R0,[RP3+2] ; dungeon_quest.c:979      LDXI R0,[RP3+2]
.org 0x1764
    LDI R1,0x00 ; dungeon_quest.c:980      LDI R1,0
.org 0x1767
    LDI16 RP1,0x0004 ; dungeon_quest.c:981      LDI16 RP1,0x0004
.org 0x176B
    CMP16 RP0,RP1 ; dungeon_quest.c:982      CMP16 RP0,RP1
.org 0x176D
    BLT +3 ; dungeon_quest.c:983      BLT +3
.org 0x176F
    JMP 0x1830 ; dungeon_quest.c:984      JMP L_87
.org 0x1772
    LDI16 RP0,0x8F50 ; dungeon_quest.c:985      LDI16 RP0,c_616374697665
.org 0x1776
    LDXI R2,[RP3+2] ; dungeon_quest.c:986      LDXI R2,[RP3+2]
.org 0x1779
    LDI R3,0x00 ; dungeon_quest.c:987      LDI R3,0
.org 0x177C
    ADD16 RP0,RP1 ; dungeon_quest.c:988      ADD16 RP0,RP1
.org 0x177E
    LDX R0,[RP0] ; dungeon_quest.c:989      LDX R0,[RP0]
.org 0x1780
    LDI R1,0x00 ; dungeon_quest.c:990      LDI R1,0
.org 0x1783
    OR R0,R1 ; dungeon_quest.c:991      OR R0,R1
.org 0x1785
    BEQ +47 ; dungeon_quest.c:992      BEQ L_92
.org 0x1787
    LDI16 RP0,0x8F44 ; dungeon_quest.c:994      LDI16 RP0,c_6278
.org 0x178B
    LDXI R2,[RP3+2] ; dungeon_quest.c:995      LDXI R2,[RP3+2]
.org 0x178E
    LDI R3,0x00 ; dungeon_quest.c:996      LDI R3,0
.org 0x1791
    ADD16 RP0,RP1 ; dungeon_quest.c:997      ADD16 RP0,RP1
.org 0x1793
    LDX R0,[RP0] ; dungeon_quest.c:998      LDX R0,[RP0]
.org 0x1795
    LDI R1,0x00 ; dungeon_quest.c:999      LDI R1,0
.org 0x1798
    LDXI R2,[RP3+0] ; dungeon_quest.c:1000      LDXI R2,[RP3+0]
.org 0x179B
    LDI R3,0x00 ; dungeon_quest.c:1001      LDI R3,0
.org 0x179E
    CMP16 RP0,RP1 ; dungeon_quest.c:1002      CMP16 RP0,RP1
.org 0x17A0
    LDI16 RP0,0x0001 ; dungeon_quest.c:1003      LDI16 RP0,1
.org 0x17A4
    BEQ +4 ; dungeon_quest.c:1004      BEQ +4
.org 0x17A6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1005      LDI16 RP0,0
.org 0x17AA
    OR R0,R1 ; dungeon_quest.c:1006      OR R0,R1
.org 0x17AC
    LDI16 RP0,0x0000 ; dungeon_quest.c:1007      LDI16 RP0,0
.org 0x17B0
    BEQ +2 ; dungeon_quest.c:1008      BEQ +2
.org 0x17B2
    INC16 RP0 ; dungeon_quest.c:1009      INC16 RP0
.org 0x17B4
    JR +4 ; dungeon_quest.c:1010      JR L_93
.org 0x17B6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1012      LDI16 RP0,0
.org 0x17BA
    OR R0,R1 ; dungeon_quest.c:1014      OR R0,R1
.org 0x17BC
    BEQ +47 ; dungeon_quest.c:1015      BEQ L_90
.org 0x17BE
    LDI16 RP0,0x8F48 ; dungeon_quest.c:1017      LDI16 RP0,c_6279
.org 0x17C2
    LDXI R2,[RP3+2] ; dungeon_quest.c:1018      LDXI R2,[RP3+2]
.org 0x17C5
    LDI R3,0x00 ; dungeon_quest.c:1019      LDI R3,0
.org 0x17C8
    ADD16 RP0,RP1 ; dungeon_quest.c:1020      ADD16 RP0,RP1
.org 0x17CA
    LDX R0,[RP0] ; dungeon_quest.c:1021      LDX R0,[RP0]
.org 0x17CC
    LDI R1,0x00 ; dungeon_quest.c:1022      LDI R1,0
.org 0x17CF
    LDXI R2,[RP3+1] ; dungeon_quest.c:1023      LDXI R2,[RP3+1]
.org 0x17D2
    LDI R3,0x00 ; dungeon_quest.c:1024      LDI R3,0
.org 0x17D5
    CMP16 RP0,RP1 ; dungeon_quest.c:1025      CMP16 RP0,RP1
.org 0x17D7
    LDI16 RP0,0x0001 ; dungeon_quest.c:1026      LDI16 RP0,1
.org 0x17DB
    BEQ +4 ; dungeon_quest.c:1027      BEQ +4
.org 0x17DD
    LDI16 RP0,0x0000 ; dungeon_quest.c:1028      LDI16 RP0,0
.org 0x17E1
    OR R0,R1 ; dungeon_quest.c:1029      OR R0,R1
.org 0x17E3
    LDI16 RP0,0x0000 ; dungeon_quest.c:1030      LDI16 RP0,0
.org 0x17E7
    BEQ +2 ; dungeon_quest.c:1031      BEQ +2
.org 0x17E9
    INC16 RP0 ; dungeon_quest.c:1032      INC16 RP0
.org 0x17EB
    JR +4 ; dungeon_quest.c:1033      JR L_91
.org 0x17ED
    LDI16 RP0,0x0000 ; dungeon_quest.c:1035      LDI16 RP0,0
.org 0x17F1
    OR R0,R1 ; dungeon_quest.c:1037      OR R0,R1
.org 0x17F3
    BEQ +42 ; dungeon_quest.c:1038      BEQ L_88
.org 0x17F5
    LDXI R0,[RP3+0] ; dungeon_quest.c:1040      LDXI R0,[RP3+0]
.org 0x17F8
    LDI R1,0x00 ; dungeon_quest.c:1041      LDI R1,0
.org 0x17FB
    LDI R1,0x00 ; dungeon_quest.c:1042      LDI R1,0
.org 0x17FE
    PUSH16 RP0 ; dungeon_quest.c:1043      PUSH16 RP0
.org 0x1800
    LDXI R0,[RP3+1] ; dungeon_quest.c:1044      LDXI R0,[RP3+1]
.org 0x1803
    LDI R1,0x00 ; dungeon_quest.c:1045      LDI R1,0
.org 0x1806
    LDI R1,0x00 ; dungeon_quest.c:1046      LDI R1,0
.org 0x1809
    PUSH16 RP0 ; dungeon_quest.c:1047      PUSH16 RP0
.org 0x180B
    LDI16 RP0,0x0008 ; dungeon_quest.c:1048      LDI16 RP0,0x0008
.org 0x180F
    LDI R1,0x00 ; dungeon_quest.c:1049      LDI R1,0
.org 0x1812
    PUSH16 RP0 ; dungeon_quest.c:1050      PUSH16 RP0
.org 0x1814
    CALL 0x1464 ; dungeon_quest.c:1051      CALL c_707574
.org 0x1817
    ADJSP +6 ; dungeon_quest.c:1052      ADJSP +6
.org 0x1819
    LDI16 RP0,0x0000 ; dungeon_quest.c:1053      LDI16 RP0,0
.org 0x181D
    JR +80 ; dungeon_quest.c:1054      JR L_64
.org 0x181F
    LDXI R0,[RP3+2] ; dungeon_quest.c:1058      LDXI R0,[RP3+2]
.org 0x1822
    LDI R1,0x00 ; dungeon_quest.c:1059      LDI R1,0
.org 0x1825
    INC16 RP0 ; dungeon_quest.c:1060      INC16 RP0
.org 0x1827
    LDI R1,0x00 ; dungeon_quest.c:1061      LDI R1,0
.org 0x182A
    STXI [RP3+2],R0 ; dungeon_quest.c:1062      STXI [RP3+2],R0
.org 0x182D
    JMP 0x1761 ; dungeon_quest.c:1063      JMP L_85
.org 0x1830
    LDXI R0,[RP3+0] ; dungeon_quest.c:1066      LDXI R0,[RP3+0]
.org 0x1833
    LDI R1,0x00 ; dungeon_quest.c:1067      LDI R1,0
.org 0x1836
    LDI R1,0x00 ; dungeon_quest.c:1068      LDI R1,0
.org 0x1839
    PUSH16 RP0 ; dungeon_quest.c:1069      PUSH16 RP0
.org 0x183B
    LDXI R0,[RP3+1] ; dungeon_quest.c:1070      LDXI R0,[RP3+1]
.org 0x183E
    LDI R1,0x00 ; dungeon_quest.c:1071      LDI R1,0
.org 0x1841
    LDI R1,0x00 ; dungeon_quest.c:1072      LDI R1,0
.org 0x1844
    PUSH16 RP0 ; dungeon_quest.c:1073      PUSH16 RP0
.org 0x1846
    LDXI R0,[RP3+0] ; dungeon_quest.c:1074      LDXI R0,[RP3+0]
.org 0x1849
    LDI R1,0x00 ; dungeon_quest.c:1075      LDI R1,0
.org 0x184C
    LDI R1,0x00 ; dungeon_quest.c:1076      LDI R1,0
.org 0x184F
    PUSH16 RP0 ; dungeon_quest.c:1077      PUSH16 RP0
.org 0x1851
    LDXI R0,[RP3+1] ; dungeon_quest.c:1078      LDXI R0,[RP3+1]
.org 0x1854
    LDI R1,0x00 ; dungeon_quest.c:1079      LDI R1,0
.org 0x1857
    LDI R1,0x00 ; dungeon_quest.c:1080      LDI R1,0
.org 0x185A
    PUSH16 RP0 ; dungeon_quest.c:1081      PUSH16 RP0
.org 0x185C
    CALL 0x1521 ; dungeon_quest.c:1082      CALL c_7465727261696E
.org 0x185F
    ADJSP +4 ; dungeon_quest.c:1083      ADJSP +4
.org 0x1861
    LDI R1,0x00 ; dungeon_quest.c:1084      LDI R1,0
.org 0x1864
    PUSH16 RP0 ; dungeon_quest.c:1085      PUSH16 RP0
.org 0x1866
    CALL 0x1464 ; dungeon_quest.c:1086      CALL c_707574
.org 0x1869
    ADJSP +6 ; dungeon_quest.c:1087      ADJSP +6
.org 0x186B
    LDI16 RP0,0x0000 ; dungeon_quest.c:1089      LDI16 RP0,0
.org 0x186F
    LDI16 RP1,0x000E ; dungeon_quest.c:1091      LDI16 RP1,14
.org 0x1873
    ADD16 RP3,RP1 ; dungeon_quest.c:1092      ADD16 RP3,RP1
.org 0x1875
    RET ; dungeon_quest.c:1093      RET
.org 0x1876
    LDI16 RP1,0x0008 ; dungeon_quest.c:1097      LDI16 RP1,8
.org 0x187A
    SUB16 RP3,RP1 ; dungeon_quest.c:1098      SUB16 RP3,RP1
.org 0x187C
    LDI16 RP1,0xA000 ; dungeon_quest.c:1099      LDI16 RP1,0xA000
.org 0x1880
    CMP16 RP3,RP1 ; dungeon_quest.c:1100      CMP16 RP3,RP1
.org 0x1882
    BHS +3 ; dungeon_quest.c:1101      BHS +3
.org 0x1884
    JMP 0x46CB ; dungeon_quest.c:1102      JMP __frame_fault
.org 0x1887
    LDI16 RP0,0xF100 ; dungeon_quest.c:1105      LDI16 RP0,0xF100
.org 0x188B
    PUSH16 RP0 ; dungeon_quest.c:1106      PUSH16 RP0
.org 0x188D
    LDI16 RP0,0x0000 ; dungeon_quest.c:1107      LDI16 RP0,0x0000
.org 0x1891
    LDI R1,0x00 ; dungeon_quest.c:1108      LDI R1,0
.org 0x1894
    POP16 RP1 ; dungeon_quest.c:1109      POP16 RP1
.org 0x1896
    STX [RP1],R0 ; dungeon_quest.c:1110      STX [RP1],R0
.org 0x1898
    LDI16 RP0,0xD600 ; dungeon_quest.c:1111      LDI16 RP0,0xD600
.org 0x189C
    PUSH16 RP0 ; dungeon_quest.c:1112      PUSH16 RP0
.org 0x189E
    CALL 0x11B7 ; dungeon_quest.c:1113      CALL c_61646472657373
.org 0x18A1
    ADJSP +2 ; dungeon_quest.c:1114      ADJSP +2
.org 0x18A3
    LDI16 RP0,0x0000 ; dungeon_quest.c:1115      LDI16 RP0,0x0000
.org 0x18A7
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1116      STXI16 [RP3+0],RP0
.org 0x18AA
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1118      LDXI16 RP0,[RP3+0]
.org 0x18AD
    LDI16 RP1,0x0780 ; dungeon_quest.c:1119      LDI16 RP1,0x0780
.org 0x18B1
    CMP16 RP0,RP1 ; dungeon_quest.c:1120      CMP16 RP0,RP1
.org 0x18B3
    BHS +24 ; dungeon_quest.c:1121      BHS L_102
.org 0x18B5
    LDI16 RP0,0x0000 ; dungeon_quest.c:1123      LDI16 RP0,0x0000
.org 0x18B9
    LDI R1,0x00 ; dungeon_quest.c:1124      LDI R1,0
.org 0x18BC
    PUSH16 RP0 ; dungeon_quest.c:1125      PUSH16 RP0
.org 0x18BE
    CALL 0x1204 ; dungeon_quest.c:1126      CALL c_74696C65
.org 0x18C1
    ADJSP +2 ; dungeon_quest.c:1127      ADJSP +2
.org 0x18C3
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1129      LDXI16 RP0,[RP3+0]
.org 0x18C6
    INC16 RP0 ; dungeon_quest.c:1130      INC16 RP0
.org 0x18C8
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1131      STXI16 [RP3+0],RP0
.org 0x18CB
    JR -35 ; dungeon_quest.c:1132      JR L_100
.org 0x18CD
    LDI16 RP0,0x0000 ; dungeon_quest.c:1136      LDI16 RP0,0
.org 0x18D1
    LDI16 RP1,0x0008 ; dungeon_quest.c:1138      LDI16 RP1,8
.org 0x18D5
    ADD16 RP3,RP1 ; dungeon_quest.c:1139      ADD16 RP3,RP1
.org 0x18D7
    RET ; dungeon_quest.c:1140      RET
.org 0x18D8
    LDI16 RP1,0x0008 ; dungeon_quest.c:1144      LDI16 RP1,8
.org 0x18DC
    SUB16 RP3,RP1 ; dungeon_quest.c:1145      SUB16 RP3,RP1
.org 0x18DE
    LDI16 RP1,0xA000 ; dungeon_quest.c:1146      LDI16 RP1,0xA000
.org 0x18E2
    CMP16 RP3,RP1 ; dungeon_quest.c:1147      CMP16 RP3,RP1
.org 0x18E4
    BHS +3 ; dungeon_quest.c:1148      BHS +3
.org 0x18E6
    JMP 0x46CB ; dungeon_quest.c:1149      JMP __frame_fault
.org 0x18E9
    LDI16 RP0,0x9600 ; dungeon_quest.c:1157      LDI16 RP0,0x9600
.org 0x18ED
    PUSH16 RP0 ; dungeon_quest.c:1158      PUSH16 RP0
.org 0x18EF
    CALL 0x11B7 ; dungeon_quest.c:1159      CALL c_61646472657373
.org 0x18F2
    ADJSP +2 ; dungeon_quest.c:1160      ADJSP +2
.org 0x18F4
    LDI16 RP0,0x0000 ; dungeon_quest.c:1161      LDI16 RP0,0x0000
.org 0x18F8
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1162      STXI16 [RP3+0],RP0
.org 0x18FB
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1164      LDXI16 RP0,[RP3+0]
.org 0x18FE
    LDI16 RP1,0x0120 ; dungeon_quest.c:1165      LDI16 RP1,0x0120
.org 0x1902
    CMP16 RP0,RP1 ; dungeon_quest.c:1166      CMP16 RP0,RP1
.org 0x1904
    BHS +37 ; dungeon_quest.c:1167      BHS L_115
.org 0x1906
    LDI16 RP0,0xF106 ; dungeon_quest.c:1169      LDI16 RP0,0xF106
.org 0x190A
    PUSH16 RP0 ; dungeon_quest.c:1170      PUSH16 RP0
.org 0x190C
    LDI16 RP0,0x8010 ; dungeon_quest.c:1171      LDI16 RP0,c_617274
.org 0x1910
    LDXI16 RP1,[RP3+0] ; dungeon_quest.c:1172      LDXI16 RP1,[RP3+0]
.org 0x1913
    ADD16 RP0,RP1 ; dungeon_quest.c:1173      ADD16 RP0,RP1
.org 0x1915
    LDX R0,[RP0] ; dungeon_quest.c:1174      LDX R0,[RP0]
.org 0x1917
    LDI R1,0x00 ; dungeon_quest.c:1175      LDI R1,0
.org 0x191A
    LDI R1,0x00 ; dungeon_quest.c:1176      LDI R1,0
.org 0x191D
    POP16 RP1 ; dungeon_quest.c:1177      POP16 RP1
.org 0x191F
    STX [RP1],R0 ; dungeon_quest.c:1178      STX [RP1],R0
.org 0x1921
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1180      LDXI16 RP0,[RP3+0]
.org 0x1924
    INC16 RP0 ; dungeon_quest.c:1181      INC16 RP0
.org 0x1926
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1182      STXI16 [RP3+0],RP0
.org 0x1929
    JR -48 ; dungeon_quest.c:1183      JR L_113
.org 0x192B
    LDI16 RP0,0x9A00 ; dungeon_quest.c:1186      LDI16 RP0,0x9A00
.org 0x192F
    PUSH16 RP0 ; dungeon_quest.c:1187      PUSH16 RP0
.org 0x1931
    CALL 0x11B7 ; dungeon_quest.c:1188      CALL c_61646472657373
.org 0x1934
    ADJSP +2 ; dungeon_quest.c:1189      ADJSP +2
.org 0x1936
    LDI16 RP0,0x0000 ; dungeon_quest.c:1190      LDI16 RP0,0x0000
.org 0x193A
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1191      STXI16 [RP3+0],RP0
.org 0x193D
    LDI16 RP0,0x0000 ; dungeon_quest.c:1192      LDI16 RP0,0x0000
.org 0x1941
    LDI R1,0x00 ; dungeon_quest.c:1193      LDI R1,0
.org 0x1944
    STXI [RP3+2],R0 ; dungeon_quest.c:1194      STXI [RP3+2],R0
.org 0x1947
    LDXI R0,[RP3+2] ; dungeon_quest.c:1196      LDXI R0,[RP3+2]
.org 0x194A
    LDI R1,0x00 ; dungeon_quest.c:1197      LDI R1,0
.org 0x194D
    LDI16 RP1,0x0024 ; dungeon_quest.c:1198      LDI16 RP1,0x0024
.org 0x1951
    CMP16 RP0,RP1 ; dungeon_quest.c:1199      CMP16 RP0,RP1
.org 0x1953
    BLT +3 ; dungeon_quest.c:1200      BLT +3
.org 0x1955
    JMP 0x1A83 ; dungeon_quest.c:1201      JMP L_119
.org 0x1958
    LDI16 RP0,0x0000 ; dungeon_quest.c:1202      LDI16 RP0,0x0000
.org 0x195C
    LDI R1,0x00 ; dungeon_quest.c:1203      LDI R1,0
.org 0x195F
    STXI [RP3+3],R0 ; dungeon_quest.c:1204      STXI [RP3+3],R0
.org 0x1962
    LDXI R0,[RP3+3] ; dungeon_quest.c:1206      LDXI R0,[RP3+3]
.org 0x1965
    LDI R1,0x00 ; dungeon_quest.c:1207      LDI R1,0
.org 0x1968
    LDI16 RP1,0x0008 ; dungeon_quest.c:1208      LDI16 RP1,0x0008
.org 0x196C
    CMP16 RP0,RP1 ; dungeon_quest.c:1209      CMP16 RP0,RP1
.org 0x196E
    BLT +3 ; dungeon_quest.c:1210      BLT +3
.org 0x1970
    JMP 0x1A72 ; dungeon_quest.c:1211      JMP L_124
.org 0x1973
    LDI16 RP0,0x0000 ; dungeon_quest.c:1212      LDI16 RP0,0x0000
.org 0x1977
    LDI R1,0x00 ; dungeon_quest.c:1213      LDI R1,0
.org 0x197A
    STXI [RP3+4],R0 ; dungeon_quest.c:1214      STXI [RP3+4],R0
.org 0x197D
    LDXI R0,[RP3+3] ; dungeon_quest.c:1215      LDXI R0,[RP3+3]
.org 0x1980
    LDI R1,0x00 ; dungeon_quest.c:1216      LDI R1,0
.org 0x1983
    LDI16 RP1,0x0007 ; dungeon_quest.c:1217      LDI16 RP1,0x0007
.org 0x1987
    CMP16 RP0,RP1 ; dungeon_quest.c:1218      CMP16 RP0,RP1
.org 0x1989
    BGE +35 ; dungeon_quest.c:1219      BGE L_126
.org 0x198B
    LDI16 RP0,0x8130 ; dungeon_quest.c:1221      LDI16 RP0,c_666F6E745F726F7773
.org 0x198F
    PUSH16 RP0 ; dungeon_quest.c:1222      PUSH16 RP0
.org 0x1991
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1223      LDXI16 RP0,[RP3+0]
.org 0x1994
    MOV16 RP2,RP0 ; dungeon_quest.c:1224      MOV16 RP2,RP0
.org 0x1996
    INC16 RP0 ; dungeon_quest.c:1225      INC16 RP0
.org 0x1998
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1226      STXI16 [RP3+0],RP0
.org 0x199B
    MOV16 RP0,RP2 ; dungeon_quest.c:1227      MOV16 RP0,RP2
.org 0x199D
    MOV16 RP1,RP0 ; dungeon_quest.c:1228      MOV16 RP1,RP0
.org 0x199F
    POP16 RP0 ; dungeon_quest.c:1229      POP16 RP0
.org 0x19A1
    ADD16 RP0,RP1 ; dungeon_quest.c:1230      ADD16 RP0,RP1
.org 0x19A3
    LDX R0,[RP0] ; dungeon_quest.c:1231      LDX R0,[RP0]
.org 0x19A5
    LDI R1,0x00 ; dungeon_quest.c:1232      LDI R1,0
.org 0x19A8
    LDI R1,0x00 ; dungeon_quest.c:1233      LDI R1,0
.org 0x19AB
    STXI [RP3+4],R0 ; dungeon_quest.c:1234      STXI [RP3+4],R0
.org 0x19AE
    LDXI R0,[RP3+4] ; dungeon_quest.c:1236      LDXI R0,[RP3+4]
.org 0x19B1
    LDI R1,0x00 ; dungeon_quest.c:1237      LDI R1,0
.org 0x19B4
    SHL R0 ; dungeon_quest.c:1238      SHL R0
.org 0x19B6
    RCL R1 ; dungeon_quest.c:1239      RCL R1
.org 0x19B8
    SHL R0 ; dungeon_quest.c:1240      SHL R0
.org 0x19BA
    RCL R1 ; dungeon_quest.c:1241      RCL R1
.org 0x19BC
    LDI R1,0x00 ; dungeon_quest.c:1242      LDI R1,0
.org 0x19BF
    LDI R1,0x00 ; dungeon_quest.c:1243      LDI R1,0
.org 0x19C2
    STXI [RP3+4],R0 ; dungeon_quest.c:1244      STXI [RP3+4],R0
.org 0x19C5
    LDI16 RP0,0x0000 ; dungeon_quest.c:1245      LDI16 RP0,0x0000
.org 0x19C9
    LDI R1,0x00 ; dungeon_quest.c:1246      LDI R1,0
.org 0x19CC
    STXI [RP3+5],R0 ; dungeon_quest.c:1247      STXI [RP3+5],R0
.org 0x19CF
    LDXI R0,[RP3+5] ; dungeon_quest.c:1249      LDXI R0,[RP3+5]
.org 0x19D2
    LDI R1,0x00 ; dungeon_quest.c:1250      LDI R1,0
.org 0x19D5
    LDI16 RP1,0x0004 ; dungeon_quest.c:1251      LDI16 RP1,0x0004
.org 0x19D9
    CMP16 RP0,RP1 ; dungeon_quest.c:1252      CMP16 RP0,RP1
.org 0x19DB
    BLT +3 ; dungeon_quest.c:1253      BLT +3
.org 0x19DD
    JMP 0x1A61 ; dungeon_quest.c:1254      JMP L_131
.org 0x19E0
    LDI16 RP0,0x0000 ; dungeon_quest.c:1255      LDI16 RP0,0x0000
.org 0x19E4
    LDI R1,0x00 ; dungeon_quest.c:1256      LDI R1,0
.org 0x19E7
    STXI [RP3+6],R0 ; dungeon_quest.c:1257      STXI [RP3+6],R0
.org 0x19EA
    LDXI R0,[RP3+4] ; dungeon_quest.c:1258      LDXI R0,[RP3+4]
.org 0x19ED
    LDI R1,0x00 ; dungeon_quest.c:1259      LDI R1,0
.org 0x19F0
    ANDI R0,0x80 ; dungeon_quest.c:1260      ANDI R0,128
.org 0x19F3
    LDI R1,0x00 ; dungeon_quest.c:1261      LDI R1,0
.org 0x19F6
    OR R0,R1 ; dungeon_quest.c:1262      OR R0,R1
.org 0x19F8
    BEQ +10 ; dungeon_quest.c:1263      BEQ L_133
.org 0x19FA
    LDI16 RP0,0x00F0 ; dungeon_quest.c:1265      LDI16 RP0,0x00F0
.org 0x19FE
    LDI R1,0x00 ; dungeon_quest.c:1266      LDI R1,0
.org 0x1A01
    STXI [RP3+6],R0 ; dungeon_quest.c:1267      STXI [RP3+6],R0
.org 0x1A04
    LDXI R0,[RP3+4] ; dungeon_quest.c:1269      LDXI R0,[RP3+4]
.org 0x1A07
    LDI R1,0x00 ; dungeon_quest.c:1270      LDI R1,0
.org 0x1A0A
    ANDI R0,0x40 ; dungeon_quest.c:1271      ANDI R0,64
.org 0x1A0D
    LDI R1,0x00 ; dungeon_quest.c:1272      LDI R1,0
.org 0x1A10
    OR R0,R1 ; dungeon_quest.c:1273      OR R0,R1
.org 0x1A12
    BEQ +18 ; dungeon_quest.c:1274      BEQ L_135
.org 0x1A14
    LDXI R0,[RP3+6] ; dungeon_quest.c:1276      LDXI R0,[RP3+6]
.org 0x1A17
    LDI R1,0x00 ; dungeon_quest.c:1277      LDI R1,0
.org 0x1A1A
    ORI R0,0x0F ; dungeon_quest.c:1278      ORI R0,15
.org 0x1A1D
    LDI R1,0x00 ; dungeon_quest.c:1279      LDI R1,0
.org 0x1A20
    LDI R1,0x00 ; dungeon_quest.c:1280      LDI R1,0
.org 0x1A23
    STXI [RP3+6],R0 ; dungeon_quest.c:1281      STXI [RP3+6],R0
.org 0x1A26
    LDI16 RP0,0xF106 ; dungeon_quest.c:1283      LDI16 RP0,0xF106
.org 0x1A2A
    PUSH16 RP0 ; dungeon_quest.c:1284      PUSH16 RP0
.org 0x1A2C
    LDXI R0,[RP3+6] ; dungeon_quest.c:1285      LDXI R0,[RP3+6]
.org 0x1A2F
    LDI R1,0x00 ; dungeon_quest.c:1286      LDI R1,0
.org 0x1A32
    LDI R1,0x00 ; dungeon_quest.c:1287      LDI R1,0
.org 0x1A35
    POP16 RP1 ; dungeon_quest.c:1288      POP16 RP1
.org 0x1A37
    STX [RP1],R0 ; dungeon_quest.c:1289      STX [RP1],R0
.org 0x1A39
    LDXI R0,[RP3+4] ; dungeon_quest.c:1290      LDXI R0,[RP3+4]
.org 0x1A3C
    LDI R1,0x00 ; dungeon_quest.c:1291      LDI R1,0
.org 0x1A3F
    SHL R0 ; dungeon_quest.c:1292      SHL R0
.org 0x1A41
    RCL R1 ; dungeon_quest.c:1293      RCL R1
.org 0x1A43
    SHL R0 ; dungeon_quest.c:1294      SHL R0
.org 0x1A45
    RCL R1 ; dungeon_quest.c:1295      RCL R1
.org 0x1A47
    LDI R1,0x00 ; dungeon_quest.c:1296      LDI R1,0
.org 0x1A4A
    LDI R1,0x00 ; dungeon_quest.c:1297      LDI R1,0
.org 0x1A4D
    STXI [RP3+4],R0 ; dungeon_quest.c:1298      STXI [RP3+4],R0
.org 0x1A50
    LDXI R0,[RP3+5] ; dungeon_quest.c:1301      LDXI R0,[RP3+5]
.org 0x1A53
    LDI R1,0x00 ; dungeon_quest.c:1302      LDI R1,0
.org 0x1A56
    INC16 RP0 ; dungeon_quest.c:1303      INC16 RP0
.org 0x1A58
    LDI R1,0x00 ; dungeon_quest.c:1304      LDI R1,0
.org 0x1A5B
    STXI [RP3+5],R0 ; dungeon_quest.c:1305      STXI [RP3+5],R0
.org 0x1A5E
    JMP 0x19CF ; dungeon_quest.c:1306      JMP L_129
.org 0x1A61
    LDXI R0,[RP3+3] ; dungeon_quest.c:1311      LDXI R0,[RP3+3]
.org 0x1A64
    LDI R1,0x00 ; dungeon_quest.c:1312      LDI R1,0
.org 0x1A67
    INC16 RP0 ; dungeon_quest.c:1313      INC16 RP0
.org 0x1A69
    LDI R1,0x00 ; dungeon_quest.c:1314      LDI R1,0
.org 0x1A6C
    STXI [RP3+3],R0 ; dungeon_quest.c:1315      STXI [RP3+3],R0
.org 0x1A6F
    JMP 0x1962 ; dungeon_quest.c:1316      JMP L_122
.org 0x1A72
    LDXI R0,[RP3+2] ; dungeon_quest.c:1321      LDXI R0,[RP3+2]
.org 0x1A75
    LDI R1,0x00 ; dungeon_quest.c:1322      LDI R1,0
.org 0x1A78
    INC16 RP0 ; dungeon_quest.c:1323      INC16 RP0
.org 0x1A7A
    LDI R1,0x00 ; dungeon_quest.c:1324      LDI R1,0
.org 0x1A7D
    STXI [RP3+2],R0 ; dungeon_quest.c:1325      STXI [RP3+2],R0
.org 0x1A80
    JMP 0x1947 ; dungeon_quest.c:1326      JMP L_117
.org 0x1A83
    LDI16 RP0,0x0000 ; dungeon_quest.c:1330      LDI16 RP0,0
.org 0x1A87
    LDI16 RP1,0x0008 ; dungeon_quest.c:1332      LDI16 RP1,8
.org 0x1A8B
    ADD16 RP3,RP1 ; dungeon_quest.c:1333      ADD16 RP3,RP1
.org 0x1A8D
    RET ; dungeon_quest.c:1334      RET
.org 0x1A8E
    LDI16 RP1,0x0008 ; dungeon_quest.c:1338      LDI16 RP1,8
.org 0x1A92
    SUB16 RP3,RP1 ; dungeon_quest.c:1339      SUB16 RP3,RP1
.org 0x1A94
    LDI16 RP1,0xA000 ; dungeon_quest.c:1340      LDI16 RP1,0xA000
.org 0x1A98
    CMP16 RP3,RP1 ; dungeon_quest.c:1341      CMP16 RP3,RP1
.org 0x1A9A
    BHS +3 ; dungeon_quest.c:1342      BHS +3
.org 0x1A9C
    JMP 0x46CB ; dungeon_quest.c:1343      JMP __frame_fault
.org 0x1A9F
    LDS16 RP0,[SP+10] ; dungeon_quest.c:1344      LDS16 RP0,[SP+10]
.org 0x1AA2
    STXI [RP3+0],R0 ; dungeon_quest.c:1345      STXI [RP3+0],R0
.org 0x1AA5
    LDS16 RP0,[SP+8] ; dungeon_quest.c:1346      LDS16 RP0,[SP+8]
.org 0x1AA8
    STXI [RP3+1],R0 ; dungeon_quest.c:1347      STXI [RP3+1],R0
.org 0x1AAB
    LDS16 RP0,[SP+6] ; dungeon_quest.c:1348      LDS16 RP0,[SP+6]
.org 0x1AAE
    STXI [RP3+2],R0 ; dungeon_quest.c:1349      STXI [RP3+2],R0
.org 0x1AB1
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1350      LDS16 RP0,[SP+4]
.org 0x1AB4
    STXI [RP3+3],R0 ; dungeon_quest.c:1351      STXI [RP3+3],R0
.org 0x1AB7
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1352      LDS16 RP0,[SP+2]
.org 0x1ABA
    STXI [RP3+4],R0 ; dungeon_quest.c:1353      STXI [RP3+4],R0
.org 0x1ABD
    LDI16 RP0,0xF202 ; dungeon_quest.c:1356      LDI16 RP0,0xF202
.org 0x1AC1
    PUSH16 RP0 ; dungeon_quest.c:1357      PUSH16 RP0
.org 0x1AC3
    LDXI R0,[RP3+0] ; dungeon_quest.c:1358      LDXI R0,[RP3+0]
.org 0x1AC6
    LDI R1,0x00 ; dungeon_quest.c:1359      LDI R1,0
.org 0x1AC9
    LDI R1,0x00 ; dungeon_quest.c:1360      LDI R1,0
.org 0x1ACC
    POP16 RP1 ; dungeon_quest.c:1361      POP16 RP1
.org 0x1ACE
    STX [RP1],R0 ; dungeon_quest.c:1362      STX [RP1],R0
.org 0x1AD0
    LDI16 RP0,0xF214 ; dungeon_quest.c:1363      LDI16 RP0,0xF214
.org 0x1AD4
    PUSH16 RP0 ; dungeon_quest.c:1364      PUSH16 RP0
.org 0x1AD6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1365      LDI16 RP0,0x0000
.org 0x1ADA
    LDI R1,0x00 ; dungeon_quest.c:1366      LDI R1,0
.org 0x1ADD
    POP16 RP1 ; dungeon_quest.c:1367      POP16 RP1
.org 0x1ADF
    STX [RP1],R0 ; dungeon_quest.c:1368      STX [RP1],R0
.org 0x1AE1
    LDI16 RP0,0xF215 ; dungeon_quest.c:1369      LDI16 RP0,0xF215
.org 0x1AE5
    PUSH16 RP0 ; dungeon_quest.c:1370      PUSH16 RP0
.org 0x1AE7
    LDXI R0,[RP3+1] ; dungeon_quest.c:1371      LDXI R0,[RP3+1]
.org 0x1AEA
    LDI R1,0x00 ; dungeon_quest.c:1372      LDI R1,0
.org 0x1AED
    LDI R1,0x00 ; dungeon_quest.c:1373      LDI R1,0
.org 0x1AF0
    POP16 RP1 ; dungeon_quest.c:1374      POP16 RP1
.org 0x1AF2
    STX [RP1],R0 ; dungeon_quest.c:1375      STX [RP1],R0
.org 0x1AF4
    LDI16 RP0,0xF216 ; dungeon_quest.c:1376      LDI16 RP0,0xF216
.org 0x1AF8
    PUSH16 RP0 ; dungeon_quest.c:1377      PUSH16 RP0
.org 0x1AFA
    LDXI R0,[RP3+2] ; dungeon_quest.c:1378      LDXI R0,[RP3+2]
.org 0x1AFD
    LDI R1,0x00 ; dungeon_quest.c:1379      LDI R1,0
.org 0x1B00
    LDI R1,0x00 ; dungeon_quest.c:1380      LDI R1,0
.org 0x1B03
    POP16 RP1 ; dungeon_quest.c:1381      POP16 RP1
.org 0x1B05
    STX [RP1],R0 ; dungeon_quest.c:1382      STX [RP1],R0
.org 0x1B07
    LDI16 RP0,0xF217 ; dungeon_quest.c:1384      LDI16 RP0,0xF217
.org 0x1B0B
    PUSH16 RP0 ; dungeon_quest.c:1385      PUSH16 RP0
.org 0x1B0D
    LDXI R0,[RP3+3] ; dungeon_quest.c:1386      LDXI R0,[RP3+3]
.org 0x1B10
    LDI R1,0x00 ; dungeon_quest.c:1387      LDI R1,0
.org 0x1B13
    LDI R1,0x00 ; dungeon_quest.c:1388      LDI R1,0
.org 0x1B16
    POP16 RP1 ; dungeon_quest.c:1389      POP16 RP1
.org 0x1B18
    STX [RP1],R0 ; dungeon_quest.c:1390      STX [RP1],R0
.org 0x1B1A
    LDI16 RP0,0xF218 ; dungeon_quest.c:1391      LDI16 RP0,0xF218
.org 0x1B1E
    PUSH16 RP0 ; dungeon_quest.c:1392      PUSH16 RP0
.org 0x1B20
    LDXI R0,[RP3+4] ; dungeon_quest.c:1393      LDXI R0,[RP3+4]
.org 0x1B23
    LDI R1,0x00 ; dungeon_quest.c:1394      LDI R1,0
.org 0x1B26
    LDI R1,0x00 ; dungeon_quest.c:1395      LDI R1,0
.org 0x1B29
    POP16 RP1 ; dungeon_quest.c:1396      POP16 RP1
.org 0x1B2B
    STX [RP1],R0 ; dungeon_quest.c:1397      STX [RP1],R0
.org 0x1B2D
    LDI16 RP0,0xF219 ; dungeon_quest.c:1398      LDI16 RP0,0xF219
.org 0x1B31
    PUSH16 RP0 ; dungeon_quest.c:1399      PUSH16 RP0
.org 0x1B33
    LDI16 RP0,0x00A0 ; dungeon_quest.c:1400      LDI16 RP0,0x00A0
.org 0x1B37
    LDI R1,0x00 ; dungeon_quest.c:1401      LDI R1,0
.org 0x1B3A
    POP16 RP1 ; dungeon_quest.c:1402      POP16 RP1
.org 0x1B3C
    STX [RP1],R0 ; dungeon_quest.c:1403      STX [RP1],R0
.org 0x1B3E
    LDI16 RP0,0xF21A ; dungeon_quest.c:1405      LDI16 RP0,0xF21A
.org 0x1B42
    PUSH16 RP0 ; dungeon_quest.c:1406      PUSH16 RP0
.org 0x1B44
    LDI16 RP0,0x0000 ; dungeon_quest.c:1407      LDI16 RP0,0x0000
.org 0x1B48
    LDI R1,0x00 ; dungeon_quest.c:1408      LDI R1,0
.org 0x1B4B
    POP16 RP1 ; dungeon_quest.c:1409      POP16 RP1
.org 0x1B4D
    STX [RP1],R0 ; dungeon_quest.c:1410      STX [RP1],R0
.org 0x1B4F
    LDI16 RP0,0xF21B ; dungeon_quest.c:1411      LDI16 RP0,0xF21B
.org 0x1B53
    PUSH16 RP0 ; dungeon_quest.c:1412      PUSH16 RP0
.org 0x1B55
    LDI16 RP0,0x000C ; dungeon_quest.c:1413      LDI16 RP0,0x000C
.org 0x1B59
    LDI R1,0x00 ; dungeon_quest.c:1414      LDI R1,0
.org 0x1B5C
    POP16 RP1 ; dungeon_quest.c:1415      POP16 RP1
.org 0x1B5E
    STX [RP1],R0 ; dungeon_quest.c:1416      STX [RP1],R0
.org 0x1B60
    LDI16 RP0,0xF21C ; dungeon_quest.c:1417      LDI16 RP0,0xF21C
.org 0x1B64
    PUSH16 RP0 ; dungeon_quest.c:1418      PUSH16 RP0
.org 0x1B66
    LDI16 RP0,0x001E ; dungeon_quest.c:1419      LDI16 RP0,0x001E
.org 0x1B6A
    LDI R1,0x00 ; dungeon_quest.c:1420      LDI R1,0
.org 0x1B6D
    POP16 RP1 ; dungeon_quest.c:1421      POP16 RP1
.org 0x1B6F
    STX [RP1],R0 ; dungeon_quest.c:1422      STX [RP1],R0
.org 0x1B71
    LDI16 RP0,0xF21D ; dungeon_quest.c:1423      LDI16 RP0,0xF21D
.org 0x1B75
    PUSH16 RP0 ; dungeon_quest.c:1424      PUSH16 RP0
.org 0x1B77
    LDI16 RP0,0x0004 ; dungeon_quest.c:1425      LDI16 RP0,0x0004
.org 0x1B7B
    LDI R1,0x00 ; dungeon_quest.c:1426      LDI R1,0
.org 0x1B7E
    POP16 RP1 ; dungeon_quest.c:1427      POP16 RP1
.org 0x1B80
    STX [RP1],R0 ; dungeon_quest.c:1428      STX [RP1],R0
.org 0x1B82
    LDI16 RP0,0xF21E ; dungeon_quest.c:1430      LDI16 RP0,0xF21E
.org 0x1B86
    PUSH16 RP0 ; dungeon_quest.c:1431      PUSH16 RP0
.org 0x1B88
    LDI16 RP0,0x00FF ; dungeon_quest.c:1432      LDI16 RP0,0x00FF
.org 0x1B8C
    LDI R1,0x00 ; dungeon_quest.c:1433      LDI R1,0
.org 0x1B8F
    POP16 RP1 ; dungeon_quest.c:1434      POP16 RP1
.org 0x1B91
    STX [RP1],R0 ; dungeon_quest.c:1435      STX [RP1],R0
.org 0x1B93
    LDI16 RP0,0xF21F ; dungeon_quest.c:1436      LDI16 RP0,0xF21F
.org 0x1B97
    PUSH16 RP0 ; dungeon_quest.c:1437      PUSH16 RP0
.org 0x1B99
    LDI16 RP0,0x0001 ; dungeon_quest.c:1438      LDI16 RP0,0x0001
.org 0x1B9D
    LDI R1,0x00 ; dungeon_quest.c:1439      LDI R1,0
.org 0x1BA0
    POP16 RP1 ; dungeon_quest.c:1440      POP16 RP1
.org 0x1BA2
    STX [RP1],R0 ; dungeon_quest.c:1441      STX [RP1],R0
.org 0x1BA4
    LDI16 RP0,0xF220 ; dungeon_quest.c:1442      LDI16 RP0,0xF220
.org 0x1BA8
    PUSH16 RP0 ; dungeon_quest.c:1443      PUSH16 RP0
.org 0x1BAA
    LDI16 RP0,0x0012 ; dungeon_quest.c:1444      LDI16 RP0,0x0012
.org 0x1BAE
    LDI R1,0x00 ; dungeon_quest.c:1445      LDI R1,0
.org 0x1BB1
    POP16 RP1 ; dungeon_quest.c:1446      POP16 RP1
.org 0x1BB3
    STX [RP1],R0 ; dungeon_quest.c:1447      STX [RP1],R0
.org 0x1BB5
    LDI16 RP0,0xF221 ; dungeon_quest.c:1448      LDI16 RP0,0xF221
.org 0x1BB9
    PUSH16 RP0 ; dungeon_quest.c:1449      PUSH16 RP0
.org 0x1BBB
    LDI16 RP0,0x0078 ; dungeon_quest.c:1450      LDI16 RP0,0x0078
.org 0x1BBF
    LDI R1,0x00 ; dungeon_quest.c:1451      LDI R1,0
.org 0x1BC2
    POP16 RP1 ; dungeon_quest.c:1452      POP16 RP1
.org 0x1BC4
    STX [RP1],R0 ; dungeon_quest.c:1453      STX [RP1],R0
.org 0x1BC6
    LDI16 RP0,0xF222 ; dungeon_quest.c:1454      LDI16 RP0,0xF222
.org 0x1BCA
    PUSH16 RP0 ; dungeon_quest.c:1455      PUSH16 RP0
.org 0x1BCC
    LDI16 RP0,0x0005 ; dungeon_quest.c:1456      LDI16 RP0,0x0005
.org 0x1BD0
    LDI R1,0x00 ; dungeon_quest.c:1457      LDI R1,0
.org 0x1BD3
    POP16 RP1 ; dungeon_quest.c:1458      POP16 RP1
.org 0x1BD5
    STX [RP1],R0 ; dungeon_quest.c:1459      STX [RP1],R0
.org 0x1BD7
    LDI16 RP0,0x0000 ; dungeon_quest.c:1461      LDI16 RP0,0
.org 0x1BDB
    LDI16 RP1,0x0008 ; dungeon_quest.c:1463      LDI16 RP1,8
.org 0x1BDF
    ADD16 RP3,RP1 ; dungeon_quest.c:1464      ADD16 RP3,RP1
.org 0x1BE1
    RET ; dungeon_quest.c:1465      RET
.org 0x1BE2
    LDI16 RP1,0x000A ; dungeon_quest.c:1469      LDI16 RP1,10
.org 0x1BE6
    SUB16 RP3,RP1 ; dungeon_quest.c:1470      SUB16 RP3,RP1
.org 0x1BE8
    LDI16 RP1,0xA000 ; dungeon_quest.c:1471      LDI16 RP1,0xA000
.org 0x1BEC
    CMP16 RP3,RP1 ; dungeon_quest.c:1472      CMP16 RP3,RP1
.org 0x1BEE
    BHS +3 ; dungeon_quest.c:1473      BHS +3
.org 0x1BF0
    JMP 0x46CB ; dungeon_quest.c:1474      JMP __frame_fault
.org 0x1BF3
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1475      LDS16 RP0,[SP+4]
.org 0x1BF6
    STXI [RP3+0],R0 ; dungeon_quest.c:1476      STXI [RP3+0],R0
.org 0x1BF9
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1477      LDS16 RP0,[SP+2]
.org 0x1BFC
    STXI [RP3+1],R0 ; dungeon_quest.c:1478      STXI [RP3+1],R0
.org 0x1BFF
    LDXI R0,[RP3+1] ; dungeon_quest.c:1481      LDXI R0,[RP3+1]
.org 0x1C02
    LDI R1,0x00 ; dungeon_quest.c:1482      LDI R1,0
.org 0x1C05
    LDI16 RP1,0x0003 ; dungeon_quest.c:1483      LDI16 RP1,0x0003
.org 0x1C09
    CALL 0x46CE ; dungeon_quest.c:1484      CALL __mul
.org 0x1C0C
    LDI R1,0x00 ; dungeon_quest.c:1485      LDI R1,0
.org 0x1C0F
    LDI R1,0x00 ; dungeon_quest.c:1486      LDI R1,0
.org 0x1C12
    STXI [RP3+2],R0 ; dungeon_quest.c:1487      STXI [RP3+2],R0
.org 0x1C15
    LDI16 RP0,0xF202 ; dungeon_quest.c:1489      LDI16 RP0,0xF202
.org 0x1C19
    PUSH16 RP0 ; dungeon_quest.c:1490      PUSH16 RP0
.org 0x1C1B
    LDXI R0,[RP3+0] ; dungeon_quest.c:1491      LDXI R0,[RP3+0]
.org 0x1C1E
    LDI R1,0x00 ; dungeon_quest.c:1492      LDI R1,0
.org 0x1C21
    LDI R1,0x00 ; dungeon_quest.c:1493      LDI R1,0
.org 0x1C24
    POP16 RP1 ; dungeon_quest.c:1494      POP16 RP1
.org 0x1C26
    STX [RP1],R0 ; dungeon_quest.c:1495      STX [RP1],R0
.org 0x1C28
    LDXI R0,[RP3+1] ; dungeon_quest.c:1497      LDXI R0,[RP3+1]
.org 0x1C2B
    LDI R1,0x00 ; dungeon_quest.c:1498      LDI R1,0
.org 0x1C2E
    OR R0,R1 ; dungeon_quest.c:1499      OR R0,R1
.org 0x1C30
    LDI16 RP0,0x0000 ; dungeon_quest.c:1500      LDI16 RP0,0
.org 0x1C34
    BNE +2 ; dungeon_quest.c:1501      BNE +2
.org 0x1C36
    INC16 RP0 ; dungeon_quest.c:1502      INC16 RP0
.org 0x1C38
    OR R0,R1 ; dungeon_quest.c:1503      OR R0,R1
.org 0x1C3A
    BEQ +24 ; dungeon_quest.c:1504      BEQ L_144
.org 0x1C3C
    LDI16 RP0,0xF213 ; dungeon_quest.c:1506      LDI16 RP0,0xF213
.org 0x1C40
    PUSH16 RP0 ; dungeon_quest.c:1507      PUSH16 RP0
.org 0x1C42
    LDI16 RP0,0x0004 ; dungeon_quest.c:1508      LDI16 RP0,0x0004
.org 0x1C46
    LDI R1,0x00 ; dungeon_quest.c:1509      LDI R1,0
.org 0x1C49
    POP16 RP1 ; dungeon_quest.c:1510      POP16 RP1
.org 0x1C4B
    STX [RP1],R0 ; dungeon_quest.c:1511      STX [RP1],R0
.org 0x1C4D
    LDI16 RP0,0x0000 ; dungeon_quest.c:1512      LDI16 RP0,0
.org 0x1C51
    JMP 0x1CD5 ; dungeon_quest.c:1513      JMP L_140
.org 0x1C54
    LDI16 RP0,0xF210 ; dungeon_quest.c:1517      LDI16 RP0,0xF210
.org 0x1C58
    PUSH16 RP0 ; dungeon_quest.c:1518      PUSH16 RP0
.org 0x1C5A
    LDI16 RP0,0x822C ; dungeon_quest.c:1519      LDI16 RP0,c_6E6F746573
.org 0x1C5E
    LDXI R2,[RP3+2] ; dungeon_quest.c:1520      LDXI R2,[RP3+2]
.org 0x1C61
    LDI R3,0x00 ; dungeon_quest.c:1521      LDI R3,0
.org 0x1C64
    ADD16 RP0,RP1 ; dungeon_quest.c:1522      ADD16 RP0,RP1
.org 0x1C66
    LDX R0,[RP0] ; dungeon_quest.c:1523      LDX R0,[RP0]
.org 0x1C68
    LDI R1,0x00 ; dungeon_quest.c:1524      LDI R1,0
.org 0x1C6B
    LDI R1,0x00 ; dungeon_quest.c:1525      LDI R1,0
.org 0x1C6E
    POP16 RP1 ; dungeon_quest.c:1526      POP16 RP1
.org 0x1C70
    STX [RP1],R0 ; dungeon_quest.c:1527      STX [RP1],R0
.org 0x1C72
    LDI16 RP0,0xF211 ; dungeon_quest.c:1528      LDI16 RP0,0xF211
.org 0x1C76
    PUSH16 RP0 ; dungeon_quest.c:1529      PUSH16 RP0
.org 0x1C78
    LDI16 RP0,0x822C ; dungeon_quest.c:1530      LDI16 RP0,c_6E6F746573
.org 0x1C7C
    PUSH16 RP0 ; dungeon_quest.c:1531      PUSH16 RP0
.org 0x1C7E
    LDXI R0,[RP3+2] ; dungeon_quest.c:1532      LDXI R0,[RP3+2]
.org 0x1C81
    LDI R1,0x00 ; dungeon_quest.c:1533      LDI R1,0
.org 0x1C84
    INC16 RP0 ; dungeon_quest.c:1534      INC16 RP0
.org 0x1C86
    MOV16 RP1,RP0 ; dungeon_quest.c:1535      MOV16 RP1,RP0
.org 0x1C88
    POP16 RP0 ; dungeon_quest.c:1536      POP16 RP0
.org 0x1C8A
    ADD16 RP0,RP1 ; dungeon_quest.c:1537      ADD16 RP0,RP1
.org 0x1C8C
    LDX R0,[RP0] ; dungeon_quest.c:1538      LDX R0,[RP0]
.org 0x1C8E
    LDI R1,0x00 ; dungeon_quest.c:1539      LDI R1,0
.org 0x1C91
    LDI R1,0x00 ; dungeon_quest.c:1540      LDI R1,0
.org 0x1C94
    POP16 RP1 ; dungeon_quest.c:1541      POP16 RP1
.org 0x1C96
    STX [RP1],R0 ; dungeon_quest.c:1542      STX [RP1],R0
.org 0x1C98
    LDI16 RP0,0xF212 ; dungeon_quest.c:1543      LDI16 RP0,0xF212
.org 0x1C9C
    PUSH16 RP0 ; dungeon_quest.c:1544      PUSH16 RP0
.org 0x1C9E
    LDI16 RP0,0x822C ; dungeon_quest.c:1545      LDI16 RP0,c_6E6F746573
.org 0x1CA2
    PUSH16 RP0 ; dungeon_quest.c:1546      PUSH16 RP0
.org 0x1CA4
    LDXI R0,[RP3+2] ; dungeon_quest.c:1547      LDXI R0,[RP3+2]
.org 0x1CA7
    LDI R1,0x00 ; dungeon_quest.c:1548      LDI R1,0
.org 0x1CAA
    INC16 RP0 ; dungeon_quest.c:1549      INC16 RP0
.org 0x1CAC
    INC16 RP0 ; dungeon_quest.c:1550      INC16 RP0
.org 0x1CAE
    MOV16 RP1,RP0 ; dungeon_quest.c:1551      MOV16 RP1,RP0
.org 0x1CB0
    POP16 RP0 ; dungeon_quest.c:1552      POP16 RP0
.org 0x1CB2
    ADD16 RP0,RP1 ; dungeon_quest.c:1553      ADD16 RP0,RP1
.org 0x1CB4
    LDX R0,[RP0] ; dungeon_quest.c:1554      LDX R0,[RP0]
.org 0x1CB6
    LDI R1,0x00 ; dungeon_quest.c:1555      LDI R1,0
.org 0x1CB9
    LDI R1,0x00 ; dungeon_quest.c:1556      LDI R1,0
.org 0x1CBC
    POP16 RP1 ; dungeon_quest.c:1557      POP16 RP1
.org 0x1CBE
    STX [RP1],R0 ; dungeon_quest.c:1558      STX [RP1],R0
.org 0x1CC0
    LDI16 RP0,0xF213 ; dungeon_quest.c:1559      LDI16 RP0,0xF213
.org 0x1CC4
    PUSH16 RP0 ; dungeon_quest.c:1560      PUSH16 RP0
.org 0x1CC6
    LDI16 RP0,0x0003 ; dungeon_quest.c:1561      LDI16 RP0,0x0003
.org 0x1CCA
    LDI R1,0x00 ; dungeon_quest.c:1562      LDI R1,0
.org 0x1CCD
    POP16 RP1 ; dungeon_quest.c:1563      POP16 RP1
.org 0x1CCF
    STX [RP1],R0 ; dungeon_quest.c:1564      STX [RP1],R0
.org 0x1CD1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1566      LDI16 RP0,0
.org 0x1CD5
    LDI16 RP1,0x000A ; dungeon_quest.c:1568      LDI16 RP1,10
.org 0x1CD9
    ADD16 RP3,RP1 ; dungeon_quest.c:1569      ADD16 RP3,RP1
.org 0x1CDB
    RET ; dungeon_quest.c:1570      RET
.org 0x1CDC
    LDI16 RP1,0x000A ; dungeon_quest.c:1574      LDI16 RP1,10
.org 0x1CE0
    SUB16 RP3,RP1 ; dungeon_quest.c:1575      SUB16 RP3,RP1
.org 0x1CE2
    LDI16 RP1,0xA000 ; dungeon_quest.c:1576      LDI16 RP1,0xA000
.org 0x1CE6
    CMP16 RP3,RP1 ; dungeon_quest.c:1577      CMP16 RP3,RP1
.org 0x1CE8
    BHS +3 ; dungeon_quest.c:1578      BHS +3
.org 0x1CEA
    JMP 0x46CB ; dungeon_quest.c:1579      JMP __frame_fault
.org 0x1CED
    LD R0,[0x8F2A] ; dungeon_quest.c:1581      LD R0,[c_62656174]
.org 0x1CF1
    LDI R1,0x00 ; dungeon_quest.c:1582      LDI R1,0
.org 0x1CF4
    OR R0,R1 ; dungeon_quest.c:1583      OR R0,R1
.org 0x1CF6
    BEQ +23 ; dungeon_quest.c:1584      BEQ L_150
.org 0x1CF8
    LD R0,[0x8F2A] ; dungeon_quest.c:1586      LD R0,[c_62656174]
.org 0x1CFC
    LDI R1,0x00 ; dungeon_quest.c:1587      LDI R1,0
.org 0x1CFF
    DEC16 RP0 ; dungeon_quest.c:1588      DEC16 RP0
.org 0x1D01
    LDI R1,0x00 ; dungeon_quest.c:1589      LDI R1,0
.org 0x1D04
    ST [0x8F2A],R0 ; dungeon_quest.c:1590      ST [c_62656174+0],R0
.org 0x1D08
    LDI16 RP0,0x0000 ; dungeon_quest.c:1591      LDI16 RP0,0
.org 0x1D0C
    JMP 0x1DA8 ; dungeon_quest.c:1592      JMP L_147
.org 0x1D0F
    LDI16 RP0,0x000D ; dungeon_quest.c:1595      LDI16 RP0,0x000D
.org 0x1D13
    LDI R1,0x00 ; dungeon_quest.c:1596      LDI R1,0
.org 0x1D16
    ST [0x8F2A],R0 ; dungeon_quest.c:1597      ST [c_62656174+0],R0
.org 0x1D1A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1598      LDI16 RP0,0x0000
.org 0x1D1E
    LDI R1,0x00 ; dungeon_quest.c:1599      LDI R1,0
.org 0x1D21
    PUSH16 RP0 ; dungeon_quest.c:1600      PUSH16 RP0
.org 0x1D23
    LDI16 RP0,0x827C ; dungeon_quest.c:1601      LDI16 RP0,c_6D656C6F6479
.org 0x1D27
    LD R2,[0x8F2B] ; dungeon_quest.c:1602      LD R2,[c_6D69]
.org 0x1D2B
    LDI R3,0x00 ; dungeon_quest.c:1603      LDI R3,0
.org 0x1D2E
    ADD16 RP0,RP1 ; dungeon_quest.c:1604      ADD16 RP0,RP1
.org 0x1D30
    LDX R0,[RP0] ; dungeon_quest.c:1605      LDX R0,[RP0]
.org 0x1D32
    LDI R1,0x00 ; dungeon_quest.c:1606      LDI R1,0
.org 0x1D35
    LDI R1,0x00 ; dungeon_quest.c:1607      LDI R1,0
.org 0x1D38
    PUSH16 RP0 ; dungeon_quest.c:1608      PUSH16 RP0
.org 0x1D3A
    CALL 0x1BE2 ; dungeon_quest.c:1609      CALL c_736F756E64
.org 0x1D3D
    ADJSP +4 ; dungeon_quest.c:1610      ADJSP +4
.org 0x1D3F
    LD R0,[0x8F2B] ; dungeon_quest.c:1611      LD R0,[c_6D69]
.org 0x1D43
    LDI R1,0x00 ; dungeon_quest.c:1612      LDI R1,0
.org 0x1D46
    ANDI R0,0x03 ; dungeon_quest.c:1613      ANDI R0,3
.org 0x1D49
    LDI R1,0x00 ; dungeon_quest.c:1614      LDI R1,0
.org 0x1D4C
    OR R0,R1 ; dungeon_quest.c:1615      OR R0,R1
.org 0x1D4E
    LDI16 RP0,0x0000 ; dungeon_quest.c:1616      LDI16 RP0,0
.org 0x1D52
    BNE +2 ; dungeon_quest.c:1617      BNE +2
.org 0x1D54
    INC16 RP0 ; dungeon_quest.c:1618      INC16 RP0
.org 0x1D56
    OR R0,R1 ; dungeon_quest.c:1619      OR R0,R1
.org 0x1D58
    BEQ +49 ; dungeon_quest.c:1620      BEQ L_153
.org 0x1D5A
    LDI16 RP0,0x0001 ; dungeon_quest.c:1622      LDI16 RP0,0x0001
.org 0x1D5E
    LDI R1,0x00 ; dungeon_quest.c:1623      LDI R1,0
.org 0x1D61
    PUSH16 RP0 ; dungeon_quest.c:1624      PUSH16 RP0
.org 0x1D63
    LDI16 RP0,0x0001 ; dungeon_quest.c:1625      LDI16 RP0,0x0001
.org 0x1D67
    PUSH16 RP0 ; dungeon_quest.c:1626      PUSH16 RP0
.org 0x1D69
    LD R0,[0x8F2B] ; dungeon_quest.c:1627      LD R0,[c_6D69]
.org 0x1D6D
    LDI R1,0x00 ; dungeon_quest.c:1628      LDI R1,0
.org 0x1D70
    SAR R1 ; dungeon_quest.c:1629      SAR R1
.org 0x1D72
    RCR R0 ; dungeon_quest.c:1630      RCR R0
.org 0x1D74
    SAR R1 ; dungeon_quest.c:1631      SAR R1
.org 0x1D76
    RCR R0 ; dungeon_quest.c:1632      RCR R0
.org 0x1D78
    MOV16 RP1,RP0 ; dungeon_quest.c:1633      MOV16 RP1,RP0
.org 0x1D7A
    POP16 RP0 ; dungeon_quest.c:1634      POP16 RP0
.org 0x1D7C
    ADD16 RP0,RP1 ; dungeon_quest.c:1635      ADD16 RP0,RP1
.org 0x1D7E
    LDI R1,0x00 ; dungeon_quest.c:1636      LDI R1,0
.org 0x1D81
    LDI R1,0x00 ; dungeon_quest.c:1637      LDI R1,0
.org 0x1D84
    PUSH16 RP0 ; dungeon_quest.c:1638      PUSH16 RP0
.org 0x1D86
    CALL 0x1BE2 ; dungeon_quest.c:1639      CALL c_736F756E64
.org 0x1D89
    ADJSP +4 ; dungeon_quest.c:1640      ADJSP +4
.org 0x1D8B
    LD R0,[0x8F2B] ; dungeon_quest.c:1642      LD R0,[c_6D69]
.org 0x1D8F
    LDI R1,0x00 ; dungeon_quest.c:1643      LDI R1,0
.org 0x1D92
    INC16 RP0 ; dungeon_quest.c:1644      INC16 RP0
.org 0x1D94
    ANDI R0,0x0F ; dungeon_quest.c:1645      ANDI R0,15
.org 0x1D97
    LDI R1,0x00 ; dungeon_quest.c:1646      LDI R1,0
.org 0x1D9A
    LDI R1,0x00 ; dungeon_quest.c:1647      LDI R1,0
.org 0x1D9D
    LDI R1,0x00 ; dungeon_quest.c:1648      LDI R1,0
.org 0x1DA0
    ST [0x8F2B],R0 ; dungeon_quest.c:1649      ST [c_6D69+0],R0
.org 0x1DA4
    LDI16 RP0,0x0000 ; dungeon_quest.c:1651      LDI16 RP0,0
.org 0x1DA8
    LDI16 RP1,0x000A ; dungeon_quest.c:1653      LDI16 RP1,10
.org 0x1DAC
    ADD16 RP3,RP1 ; dungeon_quest.c:1654      ADD16 RP3,RP1
.org 0x1DAE
    RET ; dungeon_quest.c:1655      RET
.org 0x1DAF
    LDI16 RP1,0x0008 ; dungeon_quest.c:1659      LDI16 RP1,8
.org 0x1DB3
    SUB16 RP3,RP1 ; dungeon_quest.c:1660      SUB16 RP3,RP1
.org 0x1DB5
    LDI16 RP1,0xA000 ; dungeon_quest.c:1661      LDI16 RP1,0xA000
.org 0x1DB9
    CMP16 RP3,RP1 ; dungeon_quest.c:1662      CMP16 RP3,RP1
.org 0x1DBB
    BHS +3 ; dungeon_quest.c:1663      BHS +3
.org 0x1DBD
    JMP 0x46CB ; dungeon_quest.c:1664      JMP __frame_fault
.org 0x1DC0
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1665      LDS16 RP0,[SP+2]
.org 0x1DC3
    STXI [RP3+0],R0 ; dungeon_quest.c:1666      STXI [RP3+0],R0
.org 0x1DC6
    LDI16 RP0,0xF202 ; dungeon_quest.c:1668      LDI16 RP0,0xF202
.org 0x1DCA
    PUSH16 RP0 ; dungeon_quest.c:1669      PUSH16 RP0
.org 0x1DCC
    LDXI R0,[RP3+0] ; dungeon_quest.c:1670      LDXI R0,[RP3+0]
.org 0x1DCF
    LDI R1,0x00 ; dungeon_quest.c:1671      LDI R1,0
.org 0x1DD2
    LDI R1,0x00 ; dungeon_quest.c:1672      LDI R1,0
.org 0x1DD5
    POP16 RP1 ; dungeon_quest.c:1673      POP16 RP1
.org 0x1DD7
    STX [RP1],R0 ; dungeon_quest.c:1674      STX [RP1],R0
.org 0x1DD9
    LDI16 RP0,0xF213 ; dungeon_quest.c:1675      LDI16 RP0,0xF213
.org 0x1DDD
    PUSH16 RP0 ; dungeon_quest.c:1676      PUSH16 RP0
.org 0x1DDF
    LDI16 RP0,0x0008 ; dungeon_quest.c:1677      LDI16 RP0,0x0008
.org 0x1DE3
    LDI R1,0x00 ; dungeon_quest.c:1678      LDI R1,0
.org 0x1DE6
    POP16 RP1 ; dungeon_quest.c:1679      POP16 RP1
.org 0x1DE8
    STX [RP1],R0 ; dungeon_quest.c:1680      STX [RP1],R0
.org 0x1DEA
    LDI16 RP0,0x0000 ; dungeon_quest.c:1682      LDI16 RP0,0
.org 0x1DEE
    LDI16 RP1,0x0008 ; dungeon_quest.c:1684      LDI16 RP1,8
.org 0x1DF2
    ADD16 RP3,RP1 ; dungeon_quest.c:1685      ADD16 RP3,RP1
.org 0x1DF4
    RET ; dungeon_quest.c:1686      RET
.org 0x1DF5
    LDI16 RP1,0x000A ; dungeon_quest.c:1690      LDI16 RP1,10
.org 0x1DF9
    SUB16 RP3,RP1 ; dungeon_quest.c:1691      SUB16 RP3,RP1
.org 0x1DFB
    LDI16 RP1,0xA000 ; dungeon_quest.c:1692      LDI16 RP1,0xA000
.org 0x1DFF
    CMP16 RP3,RP1 ; dungeon_quest.c:1693      CMP16 RP3,RP1
.org 0x1E01
    BHS +3 ; dungeon_quest.c:1694      BHS +3
.org 0x1E03
    JMP 0x46CB ; dungeon_quest.c:1695      JMP __frame_fault
.org 0x1E06
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1696      LDS16 RP0,[SP+2]
.org 0x1E09
    STXI [RP3+0],R0 ; dungeon_quest.c:1697      STXI [RP3+0],R0
.org 0x1E0C
    LDI16 RP0,0x0002 ; dungeon_quest.c:1699      LDI16 RP0,0x0002
.org 0x1E10
    LDI R1,0x00 ; dungeon_quest.c:1700      LDI R1,0
.org 0x1E13
    PUSH16 RP0 ; dungeon_quest.c:1701      PUSH16 RP0
.org 0x1E15
    CALL 0x1DAF ; dungeon_quest.c:1702      CALL c_6B696C6C5F766F696365
.org 0x1E18
    ADJSP +2 ; dungeon_quest.c:1703      ADJSP +2
.org 0x1E1A
    LDI16 RP0,0x0002 ; dungeon_quest.c:1704      LDI16 RP0,0x0002
.org 0x1E1E
    LDI R1,0x00 ; dungeon_quest.c:1705      LDI R1,0
.org 0x1E21
    PUSH16 RP0 ; dungeon_quest.c:1706      PUSH16 RP0
.org 0x1E23
    LDXI R0,[RP3+0] ; dungeon_quest.c:1707      LDXI R0,[RP3+0]
.org 0x1E26
    LDI R1,0x00 ; dungeon_quest.c:1708      LDI R1,0
.org 0x1E29
    LDI R1,0x00 ; dungeon_quest.c:1709      LDI R1,0
.org 0x1E2C
    PUSH16 RP0 ; dungeon_quest.c:1710      PUSH16 RP0
.org 0x1E2E
    CALL 0x1BE2 ; dungeon_quest.c:1711      CALL c_736F756E64
.org 0x1E31
    ADJSP +4 ; dungeon_quest.c:1712      ADJSP +4
.org 0x1E33
    LDI16 RP0,0x0006 ; dungeon_quest.c:1713      LDI16 RP0,0x0006
.org 0x1E37
    LDI R1,0x00 ; dungeon_quest.c:1714      LDI R1,0
.org 0x1E3A
    ST [0x8F5A],R0 ; dungeon_quest.c:1715      ST [c_66785F6C656674+0],R0
.org 0x1E3E
    LDI16 RP0,0x0000 ; dungeon_quest.c:1717      LDI16 RP0,0
.org 0x1E42
    LDI16 RP1,0x000A ; dungeon_quest.c:1719      LDI16 RP1,10
.org 0x1E46
    ADD16 RP3,RP1 ; dungeon_quest.c:1720      ADD16 RP3,RP1
.org 0x1E48
    RET ; dungeon_quest.c:1721      RET
.org 0x1E49
    LDI16 RP1,0x000A ; dungeon_quest.c:1725      LDI16 RP1,10
.org 0x1E4D
    SUB16 RP3,RP1 ; dungeon_quest.c:1726      SUB16 RP3,RP1
.org 0x1E4F
    LDI16 RP1,0xA000 ; dungeon_quest.c:1727      LDI16 RP1,0xA000
.org 0x1E53
    CMP16 RP3,RP1 ; dungeon_quest.c:1728      CMP16 RP3,RP1
.org 0x1E55
    BHS +3 ; dungeon_quest.c:1729      BHS +3
.org 0x1E57
    JMP 0x46CB ; dungeon_quest.c:1730      JMP __frame_fault
.org 0x1E5A
    LD R0,[0x8F65] ; dungeon_quest.c:1734      LD R0,[c_73686F745F6C656674]
.org 0x1E5E
    LDI R1,0x00 ; dungeon_quest.c:1735      LDI R1,0
.org 0x1E61
    OR R0,R1 ; dungeon_quest.c:1736      OR R0,R1
.org 0x1E63
    LDI16 RP0,0x0000 ; dungeon_quest.c:1737      LDI16 RP0,0
.org 0x1E67
    BNE +2 ; dungeon_quest.c:1738      BNE +2
.org 0x1E69
    INC16 RP0 ; dungeon_quest.c:1739      INC16 RP0
.org 0x1E6B
    OR R0,R1 ; dungeon_quest.c:1740      OR R0,R1
.org 0x1E6D
    BEQ +7 ; dungeon_quest.c:1741      BEQ L_165
.org 0x1E6F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1743      LDI16 RP0,0
.org 0x1E73
    JMP 0x1F80 ; dungeon_quest.c:1744      JMP L_161
.org 0x1E76
    LDI16 RP0,0x0006 ; dungeon_quest.c:1747      LDI16 RP0,0x0006
.org 0x1E7A
    LD R2,[0x8F65] ; dungeon_quest.c:1748      LD R2,[c_73686F745F6C656674]
.org 0x1E7E
    LDI R3,0x00 ; dungeon_quest.c:1749      LDI R3,0
.org 0x1E81
    SUB16 RP0,RP1 ; dungeon_quest.c:1750      SUB16 RP0,RP1
.org 0x1E83
    LDI16 RP1,0x0003 ; dungeon_quest.c:1751      LDI16 RP1,0x0003
.org 0x1E87
    CALL 0x46CE ; dungeon_quest.c:1752      CALL __mul
.org 0x1E8A
    LDI R1,0x00 ; dungeon_quest.c:1753      LDI R1,0
.org 0x1E8D
    LDI R1,0x00 ; dungeon_quest.c:1754      LDI R1,0
.org 0x1E90
    STXI [RP3+0],R0 ; dungeon_quest.c:1755      STXI [RP3+0],R0
.org 0x1E93
    LDI16 RP0,0xF202 ; dungeon_quest.c:1757      LDI16 RP0,0xF202
.org 0x1E97
    PUSH16 RP0 ; dungeon_quest.c:1758      PUSH16 RP0
.org 0x1E99
    LDI16 RP0,0x0006 ; dungeon_quest.c:1759      LDI16 RP0,0x0006
.org 0x1E9D
    LDI R1,0x00 ; dungeon_quest.c:1760      LDI R1,0
.org 0x1EA0
    POP16 RP1 ; dungeon_quest.c:1761      POP16 RP1
.org 0x1EA2
    STX [RP1],R0 ; dungeon_quest.c:1762      STX [RP1],R0
.org 0x1EA4
    LDI16 RP0,0xF210 ; dungeon_quest.c:1764      LDI16 RP0,0xF210
.org 0x1EA8
    PUSH16 RP0 ; dungeon_quest.c:1765      PUSH16 RP0
.org 0x1EAA
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1766      LDI16 RP0,c_73686F745F7069746368
.org 0x1EAE
    LDXI R2,[RP3+0] ; dungeon_quest.c:1767      LDXI R2,[RP3+0]
.org 0x1EB1
    LDI R3,0x00 ; dungeon_quest.c:1768      LDI R3,0
.org 0x1EB4
    ADD16 RP0,RP1 ; dungeon_quest.c:1769      ADD16 RP0,RP1
.org 0x1EB6
    LDX R0,[RP0] ; dungeon_quest.c:1770      LDX R0,[RP0]
.org 0x1EB8
    LDI R1,0x00 ; dungeon_quest.c:1771      LDI R1,0
.org 0x1EBB
    LDI R1,0x00 ; dungeon_quest.c:1772      LDI R1,0
.org 0x1EBE
    POP16 RP1 ; dungeon_quest.c:1773      POP16 RP1
.org 0x1EC0
    STX [RP1],R0 ; dungeon_quest.c:1774      STX [RP1],R0
.org 0x1EC2
    LDI16 RP0,0xF211 ; dungeon_quest.c:1776      LDI16 RP0,0xF211
.org 0x1EC6
    PUSH16 RP0 ; dungeon_quest.c:1777      PUSH16 RP0
.org 0x1EC8
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1778      LDI16 RP0,c_73686F745F7069746368
.org 0x1ECC
    PUSH16 RP0 ; dungeon_quest.c:1779      PUSH16 RP0
.org 0x1ECE
    LDXI R0,[RP3+0] ; dungeon_quest.c:1780      LDXI R0,[RP3+0]
.org 0x1ED1
    LDI R1,0x00 ; dungeon_quest.c:1781      LDI R1,0
.org 0x1ED4
    INC16 RP0 ; dungeon_quest.c:1782      INC16 RP0
.org 0x1ED6
    MOV16 RP1,RP0 ; dungeon_quest.c:1783      MOV16 RP1,RP0
.org 0x1ED8
    POP16 RP0 ; dungeon_quest.c:1784      POP16 RP0
.org 0x1EDA
    ADD16 RP0,RP1 ; dungeon_quest.c:1785      ADD16 RP0,RP1
.org 0x1EDC
    LDX R0,[RP0] ; dungeon_quest.c:1786      LDX R0,[RP0]
.org 0x1EDE
    LDI R1,0x00 ; dungeon_quest.c:1787      LDI R1,0
.org 0x1EE1
    LDI R1,0x00 ; dungeon_quest.c:1788      LDI R1,0
.org 0x1EE4
    POP16 RP1 ; dungeon_quest.c:1789      POP16 RP1
.org 0x1EE6
    STX [RP1],R0 ; dungeon_quest.c:1790      STX [RP1],R0
.org 0x1EE8
    LDI16 RP0,0xF212 ; dungeon_quest.c:1792      LDI16 RP0,0xF212
.org 0x1EEC
    PUSH16 RP0 ; dungeon_quest.c:1793      PUSH16 RP0
.org 0x1EEE
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1794      LDI16 RP0,c_73686F745F7069746368
.org 0x1EF2
    PUSH16 RP0 ; dungeon_quest.c:1795      PUSH16 RP0
.org 0x1EF4
    LDXI R0,[RP3+0] ; dungeon_quest.c:1796      LDXI R0,[RP3+0]
.org 0x1EF7
    LDI R1,0x00 ; dungeon_quest.c:1797      LDI R1,0
.org 0x1EFA
    INC16 RP0 ; dungeon_quest.c:1798      INC16 RP0
.org 0x1EFC
    INC16 RP0 ; dungeon_quest.c:1799      INC16 RP0
.org 0x1EFE
    MOV16 RP1,RP0 ; dungeon_quest.c:1800      MOV16 RP1,RP0
.org 0x1F00
    POP16 RP0 ; dungeon_quest.c:1801      POP16 RP0
.org 0x1F02
    ADD16 RP0,RP1 ; dungeon_quest.c:1802      ADD16 RP0,RP1
.org 0x1F04
    LDX R0,[RP0] ; dungeon_quest.c:1803      LDX R0,[RP0]
.org 0x1F06
    LDI R1,0x00 ; dungeon_quest.c:1804      LDI R1,0
.org 0x1F09
    LDI R1,0x00 ; dungeon_quest.c:1805      LDI R1,0
.org 0x1F0C
    POP16 RP1 ; dungeon_quest.c:1806      POP16 RP1
.org 0x1F0E
    STX [RP1],R0 ; dungeon_quest.c:1807      STX [RP1],R0
.org 0x1F10
    LDI16 RP0,0xF215 ; dungeon_quest.c:1809      LDI16 RP0,0xF215
.org 0x1F14
    PUSH16 RP0 ; dungeon_quest.c:1810      PUSH16 RP0
.org 0x1F16
    LD R0,[0x8F65] ; dungeon_quest.c:1811      LD R0,[c_73686F745F6C656674]
.org 0x1F1A
    LDI R1,0x00 ; dungeon_quest.c:1812      LDI R1,0
.org 0x1F1D
    LDI16 RP1,0x0019 ; dungeon_quest.c:1813      LDI16 RP1,0x0019
.org 0x1F21
    CALL 0x46CE ; dungeon_quest.c:1814      CALL __mul
.org 0x1F24
    LDI R1,0x00 ; dungeon_quest.c:1815      LDI R1,0
.org 0x1F27
    LDI R1,0x00 ; dungeon_quest.c:1816      LDI R1,0
.org 0x1F2A
    POP16 RP1 ; dungeon_quest.c:1817      POP16 RP1
.org 0x1F2C
    STX [RP1],R0 ; dungeon_quest.c:1818      STX [RP1],R0
.org 0x1F2E
    LDI16 RP0,0xF218 ; dungeon_quest.c:1820      LDI16 RP0,0xF218
.org 0x1F32
    PUSH16 RP0 ; dungeon_quest.c:1821      PUSH16 RP0
.org 0x1F34
    LD R0,[0x8F65] ; dungeon_quest.c:1822      LD R0,[c_73686F745F6C656674]
.org 0x1F38
    LDI R1,0x00 ; dungeon_quest.c:1823      LDI R1,0
.org 0x1F3B
    LDI16 RP1,0x0018 ; dungeon_quest.c:1824      LDI16 RP1,0x0018
.org 0x1F3F
    CALL 0x46CE ; dungeon_quest.c:1825      CALL __mul
.org 0x1F42
    LDI R1,0x00 ; dungeon_quest.c:1826      LDI R1,0
.org 0x1F45
    LDI R1,0x00 ; dungeon_quest.c:1827      LDI R1,0
.org 0x1F48
    POP16 RP1 ; dungeon_quest.c:1828      POP16 RP1
.org 0x1F4A
    STX [RP1],R0 ; dungeon_quest.c:1829      STX [RP1],R0
.org 0x1F4C
    LD R0,[0x8F65] ; dungeon_quest.c:1831      LD R0,[c_73686F745F6C656674]
.org 0x1F50
    LDI R1,0x00 ; dungeon_quest.c:1832      LDI R1,0
.org 0x1F53
    LDI16 RP1,0x0006 ; dungeon_quest.c:1833      LDI16 RP1,0x0006
.org 0x1F57
    CMP16 RP0,RP1 ; dungeon_quest.c:1834      CMP16 RP0,RP1
.org 0x1F59
    BNE +17 ; dungeon_quest.c:1835      BNE L_167
.org 0x1F5B
    LDI16 RP0,0xF213 ; dungeon_quest.c:1837      LDI16 RP0,0xF213
.org 0x1F5F
    PUSH16 RP0 ; dungeon_quest.c:1838      PUSH16 RP0
.org 0x1F61
    LDI16 RP0,0x0003 ; dungeon_quest.c:1839      LDI16 RP0,0x0003
.org 0x1F65
    LDI R1,0x00 ; dungeon_quest.c:1840      LDI R1,0
.org 0x1F68
    POP16 RP1 ; dungeon_quest.c:1841      POP16 RP1
.org 0x1F6A
    STX [RP1],R0 ; dungeon_quest.c:1842      STX [RP1],R0
.org 0x1F6C
    LD R0,[0x8F65] ; dungeon_quest.c:1845      LD R0,[c_73686F745F6C656674]
.org 0x1F70
    LDI R1,0x00 ; dungeon_quest.c:1846      LDI R1,0
.org 0x1F73
    DEC16 RP0 ; dungeon_quest.c:1847      DEC16 RP0
.org 0x1F75
    LDI R1,0x00 ; dungeon_quest.c:1848      LDI R1,0
.org 0x1F78
    ST [0x8F65],R0 ; dungeon_quest.c:1849      ST [c_73686F745F6C656674+0],R0
.org 0x1F7C
    LDI16 RP0,0x0000 ; dungeon_quest.c:1851      LDI16 RP0,0
.org 0x1F80
    LDI16 RP1,0x000A ; dungeon_quest.c:1853      LDI16 RP1,10
.org 0x1F84
    ADD16 RP3,RP1 ; dungeon_quest.c:1854      ADD16 RP3,RP1
.org 0x1F86
    RET ; dungeon_quest.c:1855      RET
.org 0x1F87
    LDI16 RP1,0x0008 ; dungeon_quest.c:1859      LDI16 RP1,8
.org 0x1F8B
    SUB16 RP3,RP1 ; dungeon_quest.c:1860      SUB16 RP3,RP1
.org 0x1F8D
    LDI16 RP1,0xA000 ; dungeon_quest.c:1861      LDI16 RP1,0xA000
.org 0x1F91
    CMP16 RP3,RP1 ; dungeon_quest.c:1862      CMP16 RP3,RP1
.org 0x1F93
    BHS +3 ; dungeon_quest.c:1863      BHS +3
.org 0x1F95
    JMP 0x46CB ; dungeon_quest.c:1864      JMP __frame_fault
.org 0x1F98
    LDI16 RP0,0x0006 ; dungeon_quest.c:1866      LDI16 RP0,0x0006
.org 0x1F9C
    LDI R1,0x00 ; dungeon_quest.c:1867      LDI R1,0
.org 0x1F9F
    PUSH16 RP0 ; dungeon_quest.c:1868      PUSH16 RP0
.org 0x1FA1
    CALL 0x1DAF ; dungeon_quest.c:1869      CALL c_6B696C6C5F766F696365
.org 0x1FA4
    ADJSP +2 ; dungeon_quest.c:1870      ADJSP +2
.org 0x1FA6
    LDI16 RP0,0x0006 ; dungeon_quest.c:1871      LDI16 RP0,0x0006
.org 0x1FAA
    LDI R1,0x00 ; dungeon_quest.c:1872      LDI R1,0
.org 0x1FAD
    ST [0x8F65],R0 ; dungeon_quest.c:1873      ST [c_73686F745F6C656674+0],R0
.org 0x1FB1
    CALL 0x1E49 ; dungeon_quest.c:1874      CALL c_73686F745F757064617465
.org 0x1FB4
    LDI16 RP0,0x0000 ; dungeon_quest.c:1876      LDI16 RP0,0
.org 0x1FB8
    LDI16 RP1,0x0008 ; dungeon_quest.c:1878      LDI16 RP1,8
.org 0x1FBC
    ADD16 RP3,RP1 ; dungeon_quest.c:1879      ADD16 RP3,RP1
.org 0x1FBE
    RET ; dungeon_quest.c:1880      RET
.org 0x1FBF
    LDI16 RP1,0x0008 ; dungeon_quest.c:1884      LDI16 RP1,8
.org 0x1FC3
    SUB16 RP3,RP1 ; dungeon_quest.c:1885      SUB16 RP3,RP1
.org 0x1FC5
    LDI16 RP1,0xA000 ; dungeon_quest.c:1886      LDI16 RP1,0xA000
.org 0x1FC9
    CMP16 RP3,RP1 ; dungeon_quest.c:1887      CMP16 RP3,RP1
.org 0x1FCB
    BHS +3 ; dungeon_quest.c:1888      BHS +3
.org 0x1FCD
    JMP 0x46CB ; dungeon_quest.c:1889      JMP __frame_fault
.org 0x1FD0
    LDI16 RP0,0x0000 ; dungeon_quest.c:1892      LDI16 RP0,0x0000
.org 0x1FD4
    LDI R1,0x00 ; dungeon_quest.c:1893      LDI R1,0
.org 0x1FD7
    STXI [RP3+0],R0 ; dungeon_quest.c:1894      STXI [RP3+0],R0
.org 0x1FDA
    LDXI R0,[RP3+0] ; dungeon_quest.c:1896      LDXI R0,[RP3+0]
.org 0x1FDD
    LDI R1,0x00 ; dungeon_quest.c:1897      LDI R1,0
.org 0x1FE0
    LDI16 RP1,0x0008 ; dungeon_quest.c:1898      LDI16 RP1,0x0008
.org 0x1FE4
    CMP16 RP0,RP1 ; dungeon_quest.c:1899      CMP16 RP0,RP1
.org 0x1FE6
    BGE +32 ; dungeon_quest.c:1900      BGE L_179
.org 0x1FE8
    LDXI R0,[RP3+0] ; dungeon_quest.c:1902      LDXI R0,[RP3+0]
.org 0x1FEB
    LDI R1,0x00 ; dungeon_quest.c:1903      LDI R1,0
.org 0x1FEE
    LDI R1,0x00 ; dungeon_quest.c:1904      LDI R1,0
.org 0x1FF1
    PUSH16 RP0 ; dungeon_quest.c:1905      PUSH16 RP0
.org 0x1FF3
    CALL 0x1DAF ; dungeon_quest.c:1906      CALL c_6B696C6C5F766F696365
.org 0x1FF6
    ADJSP +2 ; dungeon_quest.c:1907      ADJSP +2
.org 0x1FF8
    LDXI R0,[RP3+0] ; dungeon_quest.c:1909      LDXI R0,[RP3+0]
.org 0x1FFB
    LDI R1,0x00 ; dungeon_quest.c:1910      LDI R1,0
.org 0x1FFE
    INC16 RP0 ; dungeon_quest.c:1911      INC16 RP0
.org 0x2000
    LDI R1,0x00 ; dungeon_quest.c:1912      LDI R1,0
.org 0x2003
    STXI [RP3+0],R0 ; dungeon_quest.c:1913      STXI [RP3+0],R0
.org 0x2006
    JR -46 ; dungeon_quest.c:1914      JR L_177
.org 0x2008
    LDI16 RP0,0x0000 ; dungeon_quest.c:1917      LDI16 RP0,0x0000
.org 0x200C
    LDI R1,0x00 ; dungeon_quest.c:1918      LDI R1,0
.org 0x200F
    ST [0x8F5A],R0 ; dungeon_quest.c:1919      ST [c_66785F6C656674+0],R0
.org 0x2013
    LDI16 RP0,0x0000 ; dungeon_quest.c:1920      LDI16 RP0,0x0000
.org 0x2017
    LDI R1,0x00 ; dungeon_quest.c:1921      LDI R1,0
.org 0x201A
    ST [0x8F65],R0 ; dungeon_quest.c:1922      ST [c_73686F745F6C656674+0],R0
.org 0x201E
    LDI16 RP0,0x0000 ; dungeon_quest.c:1923      LDI16 RP0,0x0000
.org 0x2022
    LDI R1,0x00 ; dungeon_quest.c:1924      LDI R1,0
.org 0x2025
    ST [0x8F66],R0 ; dungeon_quest.c:1925      ST [c_66616E666172655F73746570+0],R0
.org 0x2029
    LDI16 RP0,0x0000 ; dungeon_quest.c:1926      LDI16 RP0,0x0000
.org 0x202D
    LDI R1,0x00 ; dungeon_quest.c:1927      LDI R1,0
.org 0x2030
    ST [0x8F67],R0 ; dungeon_quest.c:1928      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x2034
    LDI16 RP0,0x0000 ; dungeon_quest.c:1929      LDI16 RP0,0x0000
.org 0x2038
    LDI R1,0x00 ; dungeon_quest.c:1930      LDI R1,0
.org 0x203B
    ST [0x8F2A],R0 ; dungeon_quest.c:1931      ST [c_62656174+0],R0
.org 0x203F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1932      LDI16 RP0,0x0000
.org 0x2043
    LDI R1,0x00 ; dungeon_quest.c:1933      LDI R1,0
.org 0x2046
    ST [0x8F2B],R0 ; dungeon_quest.c:1934      ST [c_6D69+0],R0
.org 0x204A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1935      LDI16 RP0,0x0000
.org 0x204E
    LDI R1,0x00 ; dungeon_quest.c:1936      LDI R1,0
.org 0x2051
    ST [0x8F5B],R0 ; dungeon_quest.c:1937      ST [c_7468656D655F73746570+0],R0
.org 0x2055
    LDI16 RP0,0x0000 ; dungeon_quest.c:1938      LDI16 RP0,0x0000
.org 0x2059
    LDI R1,0x00 ; dungeon_quest.c:1939      LDI R1,0
.org 0x205C
    ST [0x8F5C],R0 ; dungeon_quest.c:1940      ST [c_7468656D655F636C6F636B+0],R0
.org 0x2060
    LDI16 RP0,0x0000 ; dungeon_quest.c:1942      LDI16 RP0,0
.org 0x2064
    LDI16 RP1,0x0008 ; dungeon_quest.c:1944      LDI16 RP1,8
.org 0x2068
    ADD16 RP3,RP1 ; dungeon_quest.c:1945      ADD16 RP3,RP1
.org 0x206A
    RET ; dungeon_quest.c:1946      RET
.org 0x206B
    LDI16 RP1,0x000A ; dungeon_quest.c:1950      LDI16 RP1,10
.org 0x206F
    SUB16 RP3,RP1 ; dungeon_quest.c:1951      SUB16 RP3,RP1
.org 0x2071
    LDI16 RP1,0xA000 ; dungeon_quest.c:1952      LDI16 RP1,0xA000
.org 0x2075
    CMP16 RP3,RP1 ; dungeon_quest.c:1953      CMP16 RP3,RP1
.org 0x2077
    BHS +3 ; dungeon_quest.c:1954      BHS +3
.org 0x2079
    JMP 0x46CB ; dungeon_quest.c:1955      JMP __frame_fault
.org 0x207C
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1956      LDS16 RP0,[SP+4]
.org 0x207F
    STXI [RP3+0],R0 ; dungeon_quest.c:1957      STXI [RP3+0],R0
.org 0x2082
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1958      LDS16 RP0,[SP+2]
.org 0x2085
    STXI [RP3+1],R0 ; dungeon_quest.c:1959      STXI [RP3+1],R0
.org 0x2088
    LDXI R0,[RP3+1] ; dungeon_quest.c:1962      LDXI R0,[RP3+1]
.org 0x208B
    LDI R1,0x00 ; dungeon_quest.c:1963      LDI R1,0
.org 0x208E
    OR R0,R1 ; dungeon_quest.c:1964      OR R0,R1
.org 0x2090
    LDI16 RP0,0x0000 ; dungeon_quest.c:1965      LDI16 RP0,0
.org 0x2094
    BNE +2 ; dungeon_quest.c:1966      BNE +2
.org 0x2096
    INC16 RP0 ; dungeon_quest.c:1967      INC16 RP0
.org 0x2098
    OR R0,R1 ; dungeon_quest.c:1968      OR R0,R1
.org 0x209A
    BEQ +23 ; dungeon_quest.c:1969      BEQ L_184
.org 0x209C
    LDXI R0,[RP3+0] ; dungeon_quest.c:1971      LDXI R0,[RP3+0]
.org 0x209F
    LDI R1,0x00 ; dungeon_quest.c:1972      LDI R1,0
.org 0x20A2
    LDI R1,0x00 ; dungeon_quest.c:1973      LDI R1,0
.org 0x20A5
    PUSH16 RP0 ; dungeon_quest.c:1974      PUSH16 RP0
.org 0x20A7
    CALL 0x1DAF ; dungeon_quest.c:1975      CALL c_6B696C6C5F766F696365
.org 0x20AA
    ADJSP +2 ; dungeon_quest.c:1976      ADJSP +2
.org 0x20AC
    LDI16 RP0,0x0000 ; dungeon_quest.c:1977      LDI16 RP0,0
.org 0x20B0
    JMP 0x214E ; dungeon_quest.c:1978      JMP L_180
.org 0x20B3
    LDXI R0,[RP3+1] ; dungeon_quest.c:1981      LDXI R0,[RP3+1]
.org 0x20B6
    LDI R1,0x00 ; dungeon_quest.c:1982      LDI R1,0
.org 0x20B9
    LDI16 RP1,0x0003 ; dungeon_quest.c:1983      LDI16 RP1,0x0003
.org 0x20BD
    CALL 0x46CE ; dungeon_quest.c:1984      CALL __mul
.org 0x20C0
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:1985      STXI16 [RP3+2],RP0
.org 0x20C3
    LDI16 RP0,0xF202 ; dungeon_quest.c:1986      LDI16 RP0,0xF202
.org 0x20C7
    PUSH16 RP0 ; dungeon_quest.c:1987      PUSH16 RP0
.org 0x20C9
    LDXI R0,[RP3+0] ; dungeon_quest.c:1988      LDXI R0,[RP3+0]
.org 0x20CC
    LDI R1,0x00 ; dungeon_quest.c:1989      LDI R1,0
.org 0x20CF
    LDI R1,0x00 ; dungeon_quest.c:1990      LDI R1,0
.org 0x20D2
    POP16 RP1 ; dungeon_quest.c:1991      POP16 RP1
.org 0x20D4
    STX [RP1],R0 ; dungeon_quest.c:1992      STX [RP1],R0
.org 0x20D6
    LDI16 RP0,0xF210 ; dungeon_quest.c:1993      LDI16 RP0,0xF210
.org 0x20DA
    PUSH16 RP0 ; dungeon_quest.c:1994      PUSH16 RP0
.org 0x20DC
    LDI16 RP0,0x8F7A ; dungeon_quest.c:1995      LDI16 RP0,c_7468656D655F7069746368
.org 0x20E0
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:1996      LDXI16 RP1,[RP3+2]
.org 0x20E3
    ADD16 RP0,RP1 ; dungeon_quest.c:1997      ADD16 RP0,RP1
.org 0x20E5
    LDX R0,[RP0] ; dungeon_quest.c:1998      LDX R0,[RP0]
.org 0x20E7
    LDI R1,0x00 ; dungeon_quest.c:1999      LDI R1,0
.org 0x20EA
    LDI R1,0x00 ; dungeon_quest.c:2000      LDI R1,0
.org 0x20ED
    POP16 RP1 ; dungeon_quest.c:2001      POP16 RP1
.org 0x20EF
    STX [RP1],R0 ; dungeon_quest.c:2002      STX [RP1],R0
.org 0x20F1
    LDI16 RP0,0xF211 ; dungeon_quest.c:2003      LDI16 RP0,0xF211
.org 0x20F5
    PUSH16 RP0 ; dungeon_quest.c:2004      PUSH16 RP0
.org 0x20F7
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2005      LDI16 RP0,c_7468656D655F7069746368
.org 0x20FB
    PUSH16 RP0 ; dungeon_quest.c:2006      PUSH16 RP0
.org 0x20FD
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2007      LDXI16 RP0,[RP3+2]
.org 0x2100
    INC16 RP0 ; dungeon_quest.c:2008      INC16 RP0
.org 0x2102
    MOV16 RP1,RP0 ; dungeon_quest.c:2009      MOV16 RP1,RP0
.org 0x2104
    POP16 RP0 ; dungeon_quest.c:2010      POP16 RP0
.org 0x2106
    ADD16 RP0,RP1 ; dungeon_quest.c:2011      ADD16 RP0,RP1
.org 0x2108
    LDX R0,[RP0] ; dungeon_quest.c:2012      LDX R0,[RP0]
.org 0x210A
    LDI R1,0x00 ; dungeon_quest.c:2013      LDI R1,0
.org 0x210D
    LDI R1,0x00 ; dungeon_quest.c:2014      LDI R1,0
.org 0x2110
    POP16 RP1 ; dungeon_quest.c:2015      POP16 RP1
.org 0x2112
    STX [RP1],R0 ; dungeon_quest.c:2016      STX [RP1],R0
.org 0x2114
    LDI16 RP0,0xF212 ; dungeon_quest.c:2017      LDI16 RP0,0xF212
.org 0x2118
    PUSH16 RP0 ; dungeon_quest.c:2018      PUSH16 RP0
.org 0x211A
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2019      LDI16 RP0,c_7468656D655F7069746368
.org 0x211E
    PUSH16 RP0 ; dungeon_quest.c:2020      PUSH16 RP0
.org 0x2120
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2021      LDXI16 RP0,[RP3+2]
.org 0x2123
    INC16 RP0 ; dungeon_quest.c:2022      INC16 RP0
.org 0x2125
    INC16 RP0 ; dungeon_quest.c:2023      INC16 RP0
.org 0x2127
    MOV16 RP1,RP0 ; dungeon_quest.c:2024      MOV16 RP1,RP0
.org 0x2129
    POP16 RP0 ; dungeon_quest.c:2025      POP16 RP0
.org 0x212B
    ADD16 RP0,RP1 ; dungeon_quest.c:2026      ADD16 RP0,RP1
.org 0x212D
    LDX R0,[RP0] ; dungeon_quest.c:2027      LDX R0,[RP0]
.org 0x212F
    LDI R1,0x00 ; dungeon_quest.c:2028      LDI R1,0
.org 0x2132
    LDI R1,0x00 ; dungeon_quest.c:2029      LDI R1,0
.org 0x2135
    POP16 RP1 ; dungeon_quest.c:2030      POP16 RP1
.org 0x2137
    STX [RP1],R0 ; dungeon_quest.c:2031      STX [RP1],R0
.org 0x2139
    LDI16 RP0,0xF213 ; dungeon_quest.c:2032      LDI16 RP0,0xF213
.org 0x213D
    PUSH16 RP0 ; dungeon_quest.c:2033      PUSH16 RP0
.org 0x213F
    LDI16 RP0,0x0003 ; dungeon_quest.c:2034      LDI16 RP0,0x0003
.org 0x2143
    LDI R1,0x00 ; dungeon_quest.c:2035      LDI R1,0
.org 0x2146
    POP16 RP1 ; dungeon_quest.c:2036      POP16 RP1
.org 0x2148
    STX [RP1],R0 ; dungeon_quest.c:2037      STX [RP1],R0
.org 0x214A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2039      LDI16 RP0,0
.org 0x214E
    LDI16 RP1,0x000A ; dungeon_quest.c:2041      LDI16 RP1,10
.org 0x2152
    ADD16 RP3,RP1 ; dungeon_quest.c:2042      ADD16 RP3,RP1
.org 0x2154
    RET ; dungeon_quest.c:2043      RET
.org 0x2155
    LDI16 RP1,0x000A ; dungeon_quest.c:2047      LDI16 RP1,10
.org 0x2159
    SUB16 RP3,RP1 ; dungeon_quest.c:2048      SUB16 RP3,RP1
.org 0x215B
    LDI16 RP1,0xA000 ; dungeon_quest.c:2049      LDI16 RP1,0xA000
.org 0x215F
    CMP16 RP3,RP1 ; dungeon_quest.c:2050      CMP16 RP3,RP1
.org 0x2161
    BHS +3 ; dungeon_quest.c:2051      BHS +3
.org 0x2163
    JMP 0x46CB ; dungeon_quest.c:2052      JMP __frame_fault
.org 0x2166
    LD R0,[0x8F5C] ; dungeon_quest.c:2054      LD R0,[c_7468656D655F636C6F636B]
.org 0x216A
    LDI R1,0x00 ; dungeon_quest.c:2055      LDI R1,0
.org 0x216D
    OR R0,R1 ; dungeon_quest.c:2056      OR R0,R1
.org 0x216F
    BEQ +23 ; dungeon_quest.c:2057      BEQ L_190
.org 0x2171
    LD R0,[0x8F5C] ; dungeon_quest.c:2059      LD R0,[c_7468656D655F636C6F636B]
.org 0x2175
    LDI R1,0x00 ; dungeon_quest.c:2060      LDI R1,0
.org 0x2178
    DEC16 RP0 ; dungeon_quest.c:2061      DEC16 RP0
.org 0x217A
    LDI R1,0x00 ; dungeon_quest.c:2062      LDI R1,0
.org 0x217D
    ST [0x8F5C],R0 ; dungeon_quest.c:2063      ST [c_7468656D655F636C6F636B+0],R0
.org 0x2181
    LDI16 RP0,0x0000 ; dungeon_quest.c:2064      LDI16 RP0,0
.org 0x2185
    JMP 0x22B4 ; dungeon_quest.c:2065      JMP L_187
.org 0x2188
    LDI16 RP0,0x000E ; dungeon_quest.c:2068      LDI16 RP0,0x000E
.org 0x218C
    LDI R1,0x00 ; dungeon_quest.c:2069      LDI R1,0
.org 0x218F
    ST [0x8F5C],R0 ; dungeon_quest.c:2070      ST [c_7468656D655F636C6F636B+0],R0
.org 0x2193
    LDI16 RP0,0x0000 ; dungeon_quest.c:2071      LDI16 RP0,0x0000
.org 0x2197
    LDI R1,0x00 ; dungeon_quest.c:2072      LDI R1,0
.org 0x219A
    PUSH16 RP0 ; dungeon_quest.c:2073      PUSH16 RP0
.org 0x219C
    LDI16 RP0,0x9010 ; dungeon_quest.c:2074      LDI16 RP0,c_7468656D655F73636F7265
.org 0x21A0
    LD R2,[0x8F5B] ; dungeon_quest.c:2075      LD R2,[c_7468656D655F73746570]
.org 0x21A4
    LDI R3,0x00 ; dungeon_quest.c:2076      LDI R3,0
.org 0x21A7
    ADD16 RP0,RP1 ; dungeon_quest.c:2077      ADD16 RP0,RP1
.org 0x21A9
    LDX R0,[RP0] ; dungeon_quest.c:2078      LDX R0,[RP0]
.org 0x21AB
    LDI R1,0x00 ; dungeon_quest.c:2079      LDI R1,0
.org 0x21AE
    LDI R1,0x00 ; dungeon_quest.c:2080      LDI R1,0
.org 0x21B1
    PUSH16 RP0 ; dungeon_quest.c:2081      PUSH16 RP0
.org 0x21B3
    CALL 0x206B ; dungeon_quest.c:2082      CALL c_7468656D655F6E6F7465
.org 0x21B6
    ADJSP +4 ; dungeon_quest.c:2083      ADJSP +4
.org 0x21B8
    LDI16 RP0,0x0001 ; dungeon_quest.c:2084      LDI16 RP0,0x0001
.org 0x21BC
    LDI R1,0x00 ; dungeon_quest.c:2085      LDI R1,0
.org 0x21BF
    PUSH16 RP0 ; dungeon_quest.c:2086      PUSH16 RP0
.org 0x21C1
    LDI16 RP0,0x9010 ; dungeon_quest.c:2087      LDI16 RP0,c_7468656D655F73636F7265
.org 0x21C5
    PUSH16 RP0 ; dungeon_quest.c:2088      PUSH16 RP0
.org 0x21C7
    LDI16 RP0,0x0040 ; dungeon_quest.c:2089      LDI16 RP0,0x0040
.org 0x21CB
    LD R2,[0x8F5B] ; dungeon_quest.c:2090      LD R2,[c_7468656D655F73746570]
.org 0x21CF
    LDI R3,0x00 ; dungeon_quest.c:2091      LDI R3,0
.org 0x21D2
    ADD16 RP0,RP1 ; dungeon_quest.c:2092      ADD16 RP0,RP1
.org 0x21D4
    MOV16 RP1,RP0 ; dungeon_quest.c:2093      MOV16 RP1,RP0
.org 0x21D6
    POP16 RP0 ; dungeon_quest.c:2094      POP16 RP0
.org 0x21D8
    ADD16 RP0,RP1 ; dungeon_quest.c:2095      ADD16 RP0,RP1
.org 0x21DA
    LDX R0,[RP0] ; dungeon_quest.c:2096      LDX R0,[RP0]
.org 0x21DC
    LDI R1,0x00 ; dungeon_quest.c:2097      LDI R1,0
.org 0x21DF
    LDI R1,0x00 ; dungeon_quest.c:2098      LDI R1,0
.org 0x21E2
    PUSH16 RP0 ; dungeon_quest.c:2099      PUSH16 RP0
.org 0x21E4
    CALL 0x206B ; dungeon_quest.c:2100      CALL c_7468656D655F6E6F7465
.org 0x21E7
    ADJSP +4 ; dungeon_quest.c:2101      ADJSP +4
.org 0x21E9
    LDI16 RP0,0x0003 ; dungeon_quest.c:2102      LDI16 RP0,0x0003
.org 0x21ED
    LDI R1,0x00 ; dungeon_quest.c:2103      LDI R1,0
.org 0x21F0
    PUSH16 RP0 ; dungeon_quest.c:2104      PUSH16 RP0
.org 0x21F2
    LDI16 RP0,0x9010 ; dungeon_quest.c:2105      LDI16 RP0,c_7468656D655F73636F7265
.org 0x21F6
    PUSH16 RP0 ; dungeon_quest.c:2106      PUSH16 RP0
.org 0x21F8
    LDI16 RP0,0x0080 ; dungeon_quest.c:2107      LDI16 RP0,0x0080
.org 0x21FC
    LD R2,[0x8F5B] ; dungeon_quest.c:2108      LD R2,[c_7468656D655F73746570]
.org 0x2200
    LDI R3,0x00 ; dungeon_quest.c:2109      LDI R3,0
.org 0x2203
    ADD16 RP0,RP1 ; dungeon_quest.c:2110      ADD16 RP0,RP1
.org 0x2205
    MOV16 RP1,RP0 ; dungeon_quest.c:2111      MOV16 RP1,RP0
.org 0x2207
    POP16 RP0 ; dungeon_quest.c:2112      POP16 RP0
.org 0x2209
    ADD16 RP0,RP1 ; dungeon_quest.c:2113      ADD16 RP0,RP1
.org 0x220B
    LDX R0,[RP0] ; dungeon_quest.c:2114      LDX R0,[RP0]
.org 0x220D
    LDI R1,0x00 ; dungeon_quest.c:2115      LDI R1,0
.org 0x2210
    LDI R1,0x00 ; dungeon_quest.c:2116      LDI R1,0
.org 0x2213
    PUSH16 RP0 ; dungeon_quest.c:2117      PUSH16 RP0
.org 0x2215
    CALL 0x206B ; dungeon_quest.c:2118      CALL c_7468656D655F6E6F7465
.org 0x2218
    ADJSP +4 ; dungeon_quest.c:2119      ADJSP +4
.org 0x221A
    LD R0,[0x8F5B] ; dungeon_quest.c:2120      LD R0,[c_7468656D655F73746570]
.org 0x221E
    LDI R1,0x00 ; dungeon_quest.c:2121      LDI R1,0
.org 0x2221
    ANDI R0,0x03 ; dungeon_quest.c:2122      ANDI R0,3
.org 0x2224
    LDI R1,0x00 ; dungeon_quest.c:2123      LDI R1,0
.org 0x2227
    OR R0,R1 ; dungeon_quest.c:2124      OR R0,R1
.org 0x2229
    LDI16 RP0,0x0000 ; dungeon_quest.c:2125      LDI16 RP0,0
.org 0x222D
    BNE +2 ; dungeon_quest.c:2126      BNE +2
.org 0x222F
    INC16 RP0 ; dungeon_quest.c:2127      INC16 RP0
.org 0x2231
    OR R0,R1 ; dungeon_quest.c:2128      OR R0,R1
.org 0x2233
    BEQ +98 ; dungeon_quest.c:2129      BEQ L_193
.org 0x2235
    LDI16 RP0,0x0004 ; dungeon_quest.c:2131      LDI16 RP0,0x0004
.org 0x2239
    LDI R1,0x00 ; dungeon_quest.c:2132      LDI R1,0
.org 0x223C
    PUSH16 RP0 ; dungeon_quest.c:2133      PUSH16 RP0
.org 0x223E
    LDI16 RP0,0x9010 ; dungeon_quest.c:2134      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2242
    PUSH16 RP0 ; dungeon_quest.c:2135      PUSH16 RP0
.org 0x2244
    LDI16 RP0,0x00C0 ; dungeon_quest.c:2136      LDI16 RP0,0x00C0
.org 0x2248
    LD R2,[0x8F5B] ; dungeon_quest.c:2137      LD R2,[c_7468656D655F73746570]
.org 0x224C
    LDI R3,0x00 ; dungeon_quest.c:2138      LDI R3,0
.org 0x224F
    ADD16 RP0,RP1 ; dungeon_quest.c:2139      ADD16 RP0,RP1
.org 0x2251
    MOV16 RP1,RP0 ; dungeon_quest.c:2140      MOV16 RP1,RP0
.org 0x2253
    POP16 RP0 ; dungeon_quest.c:2141      POP16 RP0
.org 0x2255
    ADD16 RP0,RP1 ; dungeon_quest.c:2142      ADD16 RP0,RP1
.org 0x2257
    LDX R0,[RP0] ; dungeon_quest.c:2143      LDX R0,[RP0]
.org 0x2259
    LDI R1,0x00 ; dungeon_quest.c:2144      LDI R1,0
.org 0x225C
    LDI R1,0x00 ; dungeon_quest.c:2145      LDI R1,0
.org 0x225F
    PUSH16 RP0 ; dungeon_quest.c:2146      PUSH16 RP0
.org 0x2261
    CALL 0x206B ; dungeon_quest.c:2147      CALL c_7468656D655F6E6F7465
.org 0x2264
    ADJSP +4 ; dungeon_quest.c:2148      ADJSP +4
.org 0x2266
    LDI16 RP0,0x0005 ; dungeon_quest.c:2149      LDI16 RP0,0x0005
.org 0x226A
    LDI R1,0x00 ; dungeon_quest.c:2150      LDI R1,0
.org 0x226D
    PUSH16 RP0 ; dungeon_quest.c:2151      PUSH16 RP0
.org 0x226F
    LDI16 RP0,0x9010 ; dungeon_quest.c:2152      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2273
    PUSH16 RP0 ; dungeon_quest.c:2153      PUSH16 RP0
.org 0x2275
    LDI16 RP0,0x0100 ; dungeon_quest.c:2154      LDI16 RP0,0x0100
.org 0x2279
    LD R2,[0x8F5B] ; dungeon_quest.c:2155      LD R2,[c_7468656D655F73746570]
.org 0x227D
    LDI R3,0x00 ; dungeon_quest.c:2156      LDI R3,0
.org 0x2280
    ADD16 RP0,RP1 ; dungeon_quest.c:2157      ADD16 RP0,RP1
.org 0x2282
    MOV16 RP1,RP0 ; dungeon_quest.c:2158      MOV16 RP1,RP0
.org 0x2284
    POP16 RP0 ; dungeon_quest.c:2159      POP16 RP0
.org 0x2286
    ADD16 RP0,RP1 ; dungeon_quest.c:2160      ADD16 RP0,RP1
.org 0x2288
    LDX R0,[RP0] ; dungeon_quest.c:2161      LDX R0,[RP0]
.org 0x228A
    LDI R1,0x00 ; dungeon_quest.c:2162      LDI R1,0
.org 0x228D
    LDI R1,0x00 ; dungeon_quest.c:2163      LDI R1,0
.org 0x2290
    PUSH16 RP0 ; dungeon_quest.c:2164      PUSH16 RP0
.org 0x2292
    CALL 0x206B ; dungeon_quest.c:2165      CALL c_7468656D655F6E6F7465
.org 0x2295
    ADJSP +4 ; dungeon_quest.c:2166      ADJSP +4
.org 0x2297
    LD R0,[0x8F5B] ; dungeon_quest.c:2169      LD R0,[c_7468656D655F73746570]
.org 0x229B
    LDI R1,0x00 ; dungeon_quest.c:2170      LDI R1,0
.org 0x229E
    INC16 RP0 ; dungeon_quest.c:2171      INC16 RP0
.org 0x22A0
    ANDI R0,0x3F ; dungeon_quest.c:2172      ANDI R0,63
.org 0x22A3
    LDI R1,0x00 ; dungeon_quest.c:2173      LDI R1,0
.org 0x22A6
    LDI R1,0x00 ; dungeon_quest.c:2174      LDI R1,0
.org 0x22A9
    LDI R1,0x00 ; dungeon_quest.c:2175      LDI R1,0
.org 0x22AC
    ST [0x8F5B],R0 ; dungeon_quest.c:2176      ST [c_7468656D655F73746570+0],R0
.org 0x22B0
    LDI16 RP0,0x0000 ; dungeon_quest.c:2178      LDI16 RP0,0
.org 0x22B4
    LDI16 RP1,0x000A ; dungeon_quest.c:2180      LDI16 RP1,10
.org 0x22B8
    ADD16 RP3,RP1 ; dungeon_quest.c:2181      ADD16 RP3,RP1
.org 0x22BA
    RET ; dungeon_quest.c:2182      RET
.org 0x22BB
    LDI16 RP1,0x000C ; dungeon_quest.c:2186      LDI16 RP1,12
.org 0x22BF
    SUB16 RP3,RP1 ; dungeon_quest.c:2187      SUB16 RP3,RP1
.org 0x22C1
    LDI16 RP1,0xA000 ; dungeon_quest.c:2188      LDI16 RP1,0xA000
.org 0x22C5
    CMP16 RP3,RP1 ; dungeon_quest.c:2189      CMP16 RP3,RP1
.org 0x22C7
    BHS +3 ; dungeon_quest.c:2190      BHS +3
.org 0x22C9
    JMP 0x46CB ; dungeon_quest.c:2191      JMP __frame_fault
.org 0x22CC
    LDI16 RP0,0x828C ; dungeon_quest.c:2199      LDI16 RP0,c_666C6F6F7230
.org 0x22D0
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2200      STXI16 [RP3+0],RP0
.org 0x22D3
    LD R0,[0x8F23] ; dungeon_quest.c:2201      LD R0,[c_6C6576656C]
.org 0x22D7
    LDI R1,0x00 ; dungeon_quest.c:2202      LDI R1,0
.org 0x22DA
    LDI16 RP1,0x0001 ; dungeon_quest.c:2203      LDI16 RP1,0x0001
.org 0x22DE
    CMP16 RP0,RP1 ; dungeon_quest.c:2204      CMP16 RP0,RP1
.org 0x22E0
    BNE +7 ; dungeon_quest.c:2205      BNE L_204
.org 0x22E2
    LDI16 RP0,0x85B2 ; dungeon_quest.c:2207      LDI16 RP0,c_666C6F6F7231
.org 0x22E6
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2208      STXI16 [RP3+0],RP0
.org 0x22E9
    LD R0,[0x8F23] ; dungeon_quest.c:2210      LD R0,[c_6C6576656C]
.org 0x22ED
    LDI R1,0x00 ; dungeon_quest.c:2211      LDI R1,0
.org 0x22F0
    LDI16 RP1,0x0002 ; dungeon_quest.c:2212      LDI16 RP1,0x0002
.org 0x22F4
    CMP16 RP0,RP1 ; dungeon_quest.c:2213      CMP16 RP0,RP1
.org 0x22F6
    BNE +7 ; dungeon_quest.c:2214      BNE L_206
.org 0x22F8
    LDI16 RP0,0x88D8 ; dungeon_quest.c:2216      LDI16 RP0,c_666C6F6F7232
.org 0x22FC
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2217      STXI16 [RP3+0],RP0
.org 0x22FF
    LDI16 RP0,0x0000 ; dungeon_quest.c:2219      LDI16 RP0,0x0000
.org 0x2303
    LDI R1,0x00 ; dungeon_quest.c:2220      LDI R1,0
.org 0x2306
    STXI [RP3+6],R0 ; dungeon_quest.c:2221      STXI [RP3+6],R0
.org 0x2309
    LDI16 RP0,0x0000 ; dungeon_quest.c:2222      LDI16 RP0,0x0000
.org 0x230D
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2223      STXI16 [RP3+2],RP0
.org 0x2310
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2225      LDXI16 RP0,[RP3+2]
.org 0x2313
    LDI16 RP1,0x0325 ; dungeon_quest.c:2226      LDI16 RP1,0x0325
.org 0x2317
    CMP16 RP0,RP1 ; dungeon_quest.c:2227      CMP16 RP0,RP1
.org 0x2319
    BLO +3 ; dungeon_quest.c:2228      BLO +3
.org 0x231B
    JMP 0x23E7 ; dungeon_quest.c:2229      JMP L_211
.org 0x231E
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2230      LDI16 RP0,c_776F726C64
.org 0x2322
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2231      LDXI16 RP1,[RP3+2]
.org 0x2325
    ADD16 RP0,RP1 ; dungeon_quest.c:2232      ADD16 RP0,RP1
.org 0x2327
    PUSH16 RP0 ; dungeon_quest.c:2233      PUSH16 RP0
.org 0x2329
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2234      LDXI16 RP0,[RP3+0]
.org 0x232C
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2235      LDXI16 RP1,[RP3+2]
.org 0x232F
    ADD16 RP0,RP1 ; dungeon_quest.c:2236      ADD16 RP0,RP1
.org 0x2331
    LDX R0,[RP0] ; dungeon_quest.c:2237      LDX R0,[RP0]
.org 0x2333
    LDI R1,0x00 ; dungeon_quest.c:2238      LDI R1,0
.org 0x2336
    LDI R1,0x00 ; dungeon_quest.c:2239      LDI R1,0
.org 0x2339
    LDI R1,0x00 ; dungeon_quest.c:2240      LDI R1,0
.org 0x233C
    POP16 RP1 ; dungeon_quest.c:2241      POP16 RP1
.org 0x233E
    STX [RP1],R0 ; dungeon_quest.c:2242      STX [RP1],R0
.org 0x2340
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2243      LDI16 RP0,c_776F726C64
.org 0x2344
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2244      LDXI16 RP1,[RP3+2]
.org 0x2347
    ADD16 RP0,RP1 ; dungeon_quest.c:2245      ADD16 RP0,RP1
.org 0x2349
    LDX R0,[RP0] ; dungeon_quest.c:2246      LDX R0,[RP0]
.org 0x234B
    LDI R1,0x00 ; dungeon_quest.c:2247      LDI R1,0
.org 0x234E
    LDI16 RP1,0x004D ; dungeon_quest.c:2248      LDI16 RP1,0x004D
.org 0x2352
    CMP16 RP0,RP1 ; dungeon_quest.c:2249      CMP16 RP0,RP1
.org 0x2354
    BEQ +3 ; dungeon_quest.c:2250      BEQ +3
.org 0x2356
    JMP 0x23DC ; dungeon_quest.c:2251      JMP L_213
.org 0x2359
    LDI16 RP0,0x8F2E ; dungeon_quest.c:2252      LDI16 RP0,c_6578
.org 0x235D
    LDXI R2,[RP3+6] ; dungeon_quest.c:2253      LDXI R2,[RP3+6]
.org 0x2360
    LDI R3,0x00 ; dungeon_quest.c:2254      LDI R3,0
.org 0x2363
    ADD16 RP0,RP1 ; dungeon_quest.c:2255      ADD16 RP0,RP1
.org 0x2365
    PUSH16 RP0 ; dungeon_quest.c:2256      PUSH16 RP0
.org 0x2367
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2257      LDXI16 RP0,[RP3+2]
.org 0x236A
    LDI16 RP1,0x0023 ; dungeon_quest.c:2258      LDI16 RP1,0x0023
.org 0x236E
    CALL 0x4708 ; dungeon_quest.c:2259      CALL __udiv
.org 0x2371
    MOV16 RP0,RP2 ; dungeon_quest.c:2260      MOV16 RP0,RP2
.org 0x2373
    LDI R1,0x00 ; dungeon_quest.c:2261      LDI R1,0
.org 0x2376
    LDI R1,0x00 ; dungeon_quest.c:2262      LDI R1,0
.org 0x2379
    POP16 RP1 ; dungeon_quest.c:2263      POP16 RP1
.org 0x237B
    STX [RP1],R0 ; dungeon_quest.c:2264      STX [RP1],R0
.org 0x237D
    LDI16 RP0,0x8F35 ; dungeon_quest.c:2265      LDI16 RP0,c_6579
.org 0x2381
    LDXI R2,[RP3+6] ; dungeon_quest.c:2266      LDXI R2,[RP3+6]
.org 0x2384
    LDI R3,0x00 ; dungeon_quest.c:2267      LDI R3,0
.org 0x2387
    ADD16 RP0,RP1 ; dungeon_quest.c:2268      ADD16 RP0,RP1
.org 0x2389
    PUSH16 RP0 ; dungeon_quest.c:2269      PUSH16 RP0
.org 0x238B
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2270      LDXI16 RP0,[RP3+2]
.org 0x238E
    LDI16 RP1,0x0023 ; dungeon_quest.c:2271      LDI16 RP1,0x0023
.org 0x2392
    CALL 0x4708 ; dungeon_quest.c:2272      CALL __udiv
.org 0x2395
    LDI R1,0x00 ; dungeon_quest.c:2273      LDI R1,0
.org 0x2398
    LDI R1,0x00 ; dungeon_quest.c:2274      LDI R1,0
.org 0x239B
    POP16 RP1 ; dungeon_quest.c:2275      POP16 RP1
.org 0x239D
    STX [RP1],R0 ; dungeon_quest.c:2276      STX [RP1],R0
.org 0x239F
    LDI16 RP0,0x8F3C ; dungeon_quest.c:2277      LDI16 RP0,c_6568
.org 0x23A3
    LDXI R2,[RP3+6] ; dungeon_quest.c:2278      LDXI R2,[RP3+6]
.org 0x23A6
    LDI R3,0x00 ; dungeon_quest.c:2279      LDI R3,0
.org 0x23A9
    ADD16 RP0,RP1 ; dungeon_quest.c:2280      ADD16 RP0,RP1
.org 0x23AB
    PUSH16 RP0 ; dungeon_quest.c:2281      PUSH16 RP0
.org 0x23AD
    LDI16 RP0,0x0002 ; dungeon_quest.c:2282      LDI16 RP0,0x0002
.org 0x23B1
    LDI R1,0x00 ; dungeon_quest.c:2283      LDI R1,0
.org 0x23B4
    POP16 RP1 ; dungeon_quest.c:2284      POP16 RP1
.org 0x23B6
    STX [RP1],R0 ; dungeon_quest.c:2285      STX [RP1],R0
.org 0x23B8
    LDXI R0,[RP3+6] ; dungeon_quest.c:2286      LDXI R0,[RP3+6]
.org 0x23BB
    LDI R1,0x00 ; dungeon_quest.c:2287      LDI R1,0
.org 0x23BE
    INC16 RP0 ; dungeon_quest.c:2288      INC16 RP0
.org 0x23C0
    LDI R1,0x00 ; dungeon_quest.c:2289      LDI R1,0
.org 0x23C3
    STXI [RP3+6],R0 ; dungeon_quest.c:2290      STXI [RP3+6],R0
.org 0x23C6
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2291      LDI16 RP0,c_776F726C64
.org 0x23CA
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2292      LDXI16 RP1,[RP3+2]
.org 0x23CD
    ADD16 RP0,RP1 ; dungeon_quest.c:2293      ADD16 RP0,RP1
.org 0x23CF
    PUSH16 RP0 ; dungeon_quest.c:2294      PUSH16 RP0
.org 0x23D1
    LDI16 RP0,0x002E ; dungeon_quest.c:2295      LDI16 RP0,0x002E
.org 0x23D5
    LDI R1,0x00 ; dungeon_quest.c:2296      LDI R1,0
.org 0x23D8
    POP16 RP1 ; dungeon_quest.c:2297      POP16 RP1
.org 0x23DA
    STX [RP1],R0 ; dungeon_quest.c:2298      STX [RP1],R0
.org 0x23DC
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2303      LDXI16 RP0,[RP3+2]
.org 0x23DF
    INC16 RP0 ; dungeon_quest.c:2304      INC16 RP0
.org 0x23E1
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2305      STXI16 [RP3+2],RP0
.org 0x23E4
    JMP 0x2310 ; dungeon_quest.c:2306      JMP L_209
.org 0x23E7
    LDI16 RP0,0x0001 ; dungeon_quest.c:2309      LDI16 RP0,0x0001
.org 0x23EB
    LDI R1,0x00 ; dungeon_quest.c:2310      LDI R1,0
.org 0x23EE
    ST [0x8F28],R0 ; dungeon_quest.c:2311      ST [c_7078+0],R0
.org 0x23F2
    LDI16 RP0,0x0001 ; dungeon_quest.c:2312      LDI16 RP0,0x0001
.org 0x23F6
    LDI R1,0x00 ; dungeon_quest.c:2313      LDI R1,0
.org 0x23F9
    ST [0x8F29],R0 ; dungeon_quest.c:2314      ST [c_7079+0],R0
.org 0x23FD
    LDI16 RP0,0x0000 ; dungeon_quest.c:2315      LDI16 RP0,0x0000
.org 0x2401
    LDI R1,0x00 ; dungeon_quest.c:2316      LDI R1,0
.org 0x2404
    ST [0x8F26],R0 ; dungeon_quest.c:2317      ST [c_6B6579+0],R0
.org 0x2408
    LDI16 RP0,0x0000 ; dungeon_quest.c:2318      LDI16 RP0,0x0000
.org 0x240C
    LDI R1,0x00 ; dungeon_quest.c:2319      LDI R1,0
.org 0x240F
    ST [0x8F43],R0 ; dungeon_quest.c:2320      ST [c_7475726E73+0],R0
.org 0x2413
    LDI16 RP0,0x0080 ; dungeon_quest.c:2321      LDI16 RP0,0x0080
.org 0x2417
    LDI R1,0x00 ; dungeon_quest.c:2322      LDI R1,0
.org 0x241A
    ST [0x8F54],R0 ; dungeon_quest.c:2323      ST [c_666163696E67+0],R0
.org 0x241E
    LDI16 RP0,0x0000 ; dungeon_quest.c:2324      LDI16 RP0,0x0000
.org 0x2422
    LDI R1,0x00 ; dungeon_quest.c:2325      LDI R1,0
.org 0x2425
    ST [0x8F55],R0 ; dungeon_quest.c:2326      ST [c_666972655F64656C6179+0],R0
.org 0x2429
    LDI16 RP0,0x0000 ; dungeon_quest.c:2327      LDI16 RP0,0x0000
.org 0x242D
    LDI R1,0x00 ; dungeon_quest.c:2328      LDI R1,0
.org 0x2430
    ST [0x8F56],R0 ; dungeon_quest.c:2329      ST [c_656E656D795F636C6F636B+0],R0
.org 0x2434
    LDI16 RP0,0x0000 ; dungeon_quest.c:2330      LDI16 RP0,0x0000
.org 0x2438
    LDI R1,0x00 ; dungeon_quest.c:2331      LDI R1,0
.org 0x243B
    ST [0x8F57],R0 ; dungeon_quest.c:2332      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x243F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2333      LDI16 RP0,0x0000
.org 0x2443
    LDI R1,0x00 ; dungeon_quest.c:2334      LDI R1,0
.org 0x2446
    ST [0x8F58],R0 ; dungeon_quest.c:2335      ST [c_696E76756C+0],R0
.org 0x244A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2336      LDI16 RP0,0x0000
.org 0x244E
    LDI R1,0x00 ; dungeon_quest.c:2337      LDI R1,0
.org 0x2451
    ST [0x8F2D],R0 ; dungeon_quest.c:2338      ST [c_64656C6179+0],R0
.org 0x2455
    LDI16 RP0,0x0000 ; dungeon_quest.c:2339      LDI16 RP0,0x0000
.org 0x2459
    LDI R1,0x00 ; dungeon_quest.c:2340      LDI R1,0
.org 0x245C
    STXI [RP3+6],R0 ; dungeon_quest.c:2341      STXI [RP3+6],R0
.org 0x245F
    LDXI R0,[RP3+6] ; dungeon_quest.c:2343      LDXI R0,[RP3+6]
.org 0x2462
    LDI R1,0x00 ; dungeon_quest.c:2344      LDI R1,0
.org 0x2465
    LDI16 RP1,0x0004 ; dungeon_quest.c:2345      LDI16 RP1,0x0004
.org 0x2469
    CMP16 RP0,RP1 ; dungeon_quest.c:2346      CMP16 RP0,RP1
.org 0x246B
    BGE +41 ; dungeon_quest.c:2347      BGE L_219
.org 0x246D
    LDI16 RP0,0x8F50 ; dungeon_quest.c:2349      LDI16 RP0,c_616374697665
.org 0x2471
    LDXI R2,[RP3+6] ; dungeon_quest.c:2350      LDXI R2,[RP3+6]
.org 0x2474
    LDI R3,0x00 ; dungeon_quest.c:2351      LDI R3,0
.org 0x2477
    ADD16 RP0,RP1 ; dungeon_quest.c:2352      ADD16 RP0,RP1
.org 0x2479
    PUSH16 RP0 ; dungeon_quest.c:2353      PUSH16 RP0
.org 0x247B
    LDI16 RP0,0x0000 ; dungeon_quest.c:2354      LDI16 RP0,0x0000
.org 0x247F
    LDI R1,0x00 ; dungeon_quest.c:2355      LDI R1,0
.org 0x2482
    POP16 RP1 ; dungeon_quest.c:2356      POP16 RP1
.org 0x2484
    STX [RP1],R0 ; dungeon_quest.c:2357      STX [RP1],R0
.org 0x2486
    LDXI R0,[RP3+6] ; dungeon_quest.c:2359      LDXI R0,[RP3+6]
.org 0x2489
    LDI R1,0x00 ; dungeon_quest.c:2360      LDI R1,0
.org 0x248C
    INC16 RP0 ; dungeon_quest.c:2361      INC16 RP0
.org 0x248E
    LDI R1,0x00 ; dungeon_quest.c:2362      LDI R1,0
.org 0x2491
    STXI [RP3+6],R0 ; dungeon_quest.c:2363      STXI [RP3+6],R0
.org 0x2494
    JR -55 ; dungeon_quest.c:2364      JR L_217
.org 0x2496
    CALL 0x1876 ; dungeon_quest.c:2367      CALL c_626C616E6B
.org 0x2499
    LDI16 RP0,0x0000 ; dungeon_quest.c:2368      LDI16 RP0,0x0000
.org 0x249D
    LDI R1,0x00 ; dungeon_quest.c:2369      LDI R1,0
.org 0x24A0
    STXI [RP3+5],R0 ; dungeon_quest.c:2370      STXI [RP3+5],R0
.org 0x24A3
    LDXI R0,[RP3+5] ; dungeon_quest.c:2372      LDXI R0,[RP3+5]
.org 0x24A6
    LDI R1,0x00 ; dungeon_quest.c:2373      LDI R1,0
.org 0x24A9
    LDI16 RP1,0x0017 ; dungeon_quest.c:2374      LDI16 RP1,0x0017
.org 0x24AD
    CMP16 RP0,RP1 ; dungeon_quest.c:2375      CMP16 RP0,RP1
.org 0x24AF
    BGE +83 ; dungeon_quest.c:2376      BGE L_223
.org 0x24B1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2378      LDI16 RP0,0x0000
.org 0x24B5
    LDI R1,0x00 ; dungeon_quest.c:2379      LDI R1,0
.org 0x24B8
    STXI [RP3+4],R0 ; dungeon_quest.c:2380      STXI [RP3+4],R0
.org 0x24BB
    LDXI R0,[RP3+4] ; dungeon_quest.c:2382      LDXI R0,[RP3+4]
.org 0x24BE
    LDI R1,0x00 ; dungeon_quest.c:2383      LDI R1,0
.org 0x24C1
    LDI16 RP1,0x0023 ; dungeon_quest.c:2384      LDI16 RP1,0x0023
.org 0x24C5
    CMP16 RP0,RP1 ; dungeon_quest.c:2385      CMP16 RP0,RP1
.org 0x24C7
    BGE +43 ; dungeon_quest.c:2386      BGE L_227
.org 0x24C9
    LDXI R0,[RP3+4] ; dungeon_quest.c:2388      LDXI R0,[RP3+4]
.org 0x24CC
    LDI R1,0x00 ; dungeon_quest.c:2389      LDI R1,0
.org 0x24CF
    LDI R1,0x00 ; dungeon_quest.c:2390      LDI R1,0
.org 0x24D2
    PUSH16 RP0 ; dungeon_quest.c:2391      PUSH16 RP0
.org 0x24D4
    LDXI R0,[RP3+5] ; dungeon_quest.c:2392      LDXI R0,[RP3+5]
.org 0x24D7
    LDI R1,0x00 ; dungeon_quest.c:2393      LDI R1,0
.org 0x24DA
    LDI R1,0x00 ; dungeon_quest.c:2394      LDI R1,0
.org 0x24DD
    PUSH16 RP0 ; dungeon_quest.c:2395      PUSH16 RP0
.org 0x24DF
    CALL 0x15F7 ; dungeon_quest.c:2396      CALL c_63656C6C
.org 0x24E2
    ADJSP +4 ; dungeon_quest.c:2397      ADJSP +4
.org 0x24E4
    LDXI R0,[RP3+4] ; dungeon_quest.c:2399      LDXI R0,[RP3+4]
.org 0x24E7
    LDI R1,0x00 ; dungeon_quest.c:2400      LDI R1,0
.org 0x24EA
    INC16 RP0 ; dungeon_quest.c:2401      INC16 RP0
.org 0x24EC
    LDI R1,0x00 ; dungeon_quest.c:2402      LDI R1,0
.org 0x24EF
    STXI [RP3+4],R0 ; dungeon_quest.c:2403      STXI [RP3+4],R0
.org 0x24F2
    JR -57 ; dungeon_quest.c:2404      JR L_225
.org 0x24F4
    LDXI R0,[RP3+5] ; dungeon_quest.c:2408      LDXI R0,[RP3+5]
.org 0x24F7
    LDI R1,0x00 ; dungeon_quest.c:2409      LDI R1,0
.org 0x24FA
    INC16 RP0 ; dungeon_quest.c:2410      INC16 RP0
.org 0x24FC
    LDI R1,0x00 ; dungeon_quest.c:2411      LDI R1,0
.org 0x24FF
    STXI [RP3+5],R0 ; dungeon_quest.c:2412      STXI [RP3+5],R0
.org 0x2502
    JR -97 ; dungeon_quest.c:2413      JR L_221
.org 0x2504
    CALL 0x298A ; dungeon_quest.c:2416      CALL c_687564
.org 0x2507
    LDI16 RP0,0x0002 ; dungeon_quest.c:2417      LDI16 RP0,0x0002
.org 0x250B
    LDI R1,0x00 ; dungeon_quest.c:2418      LDI R1,0
.org 0x250E
    PUSH16 RP0 ; dungeon_quest.c:2419      PUSH16 RP0
.org 0x2510
    LDI16 RP0,0x001C ; dungeon_quest.c:2420      LDI16 RP0,0x001C
.org 0x2514
    LDI R1,0x00 ; dungeon_quest.c:2421      LDI R1,0
.org 0x2517
    PUSH16 RP0 ; dungeon_quest.c:2422      PUSH16 RP0
.org 0x2519
    LDI16 RP0,0x4756 ; dungeon_quest.c:2423      LDI16 RP0,str_4
.org 0x251D
    PUSH16 RP0 ; dungeon_quest.c:2424      PUSH16 RP0
.org 0x251F
    CALL 0x1319 ; dungeon_quest.c:2425      CALL c_746578745F6174
.org 0x2522
    ADJSP +6 ; dungeon_quest.c:2426      ADJSP +6
.org 0x2524
    LDI16 RP0,0xF100 ; dungeon_quest.c:2427      LDI16 RP0,0xF100
.org 0x2528
    PUSH16 RP0 ; dungeon_quest.c:2428      PUSH16 RP0
.org 0x252A
    LDI16 RP0,0x0005 ; dungeon_quest.c:2429      LDI16 RP0,0x0005
.org 0x252E
    LDI R1,0x00 ; dungeon_quest.c:2430      LDI R1,0
.org 0x2531
    POP16 RP1 ; dungeon_quest.c:2431      POP16 RP1
.org 0x2533
    STX [RP1],R0 ; dungeon_quest.c:2432      STX [RP1],R0
.org 0x2535
    LDI16 RP0,0x0000 ; dungeon_quest.c:2434      LDI16 RP0,0
.org 0x2539
    LDI16 RP1,0x000C ; dungeon_quest.c:2436      LDI16 RP1,12
.org 0x253D
    ADD16 RP3,RP1 ; dungeon_quest.c:2437      ADD16 RP3,RP1
.org 0x253F
    RET ; dungeon_quest.c:2438      RET
.org 0x2540
    LDI16 RP1,0x000A ; dungeon_quest.c:2442      LDI16 RP1,10
.org 0x2544
    SUB16 RP3,RP1 ; dungeon_quest.c:2443      SUB16 RP3,RP1
.org 0x2546
    LDI16 RP1,0xA000 ; dungeon_quest.c:2444      LDI16 RP1,0xA000
.org 0x254A
    CMP16 RP3,RP1 ; dungeon_quest.c:2445      CMP16 RP3,RP1
.org 0x254C
    BHS +3 ; dungeon_quest.c:2446      BHS +3
.org 0x254E
    JMP 0x46CB ; dungeon_quest.c:2447      JMP __frame_fault
.org 0x2551
    LD R0,[0x8F67] ; dungeon_quest.c:2450      LD R0,[c_66616E666172655F636C6F636B]
.org 0x2555
    LDI R1,0x00 ; dungeon_quest.c:2451      LDI R1,0
.org 0x2558
    OR R0,R1 ; dungeon_quest.c:2452      OR R0,R1
.org 0x255A
    BEQ +23 ; dungeon_quest.c:2453      BEQ L_231
.org 0x255C
    LD R0,[0x8F67] ; dungeon_quest.c:2455      LD R0,[c_66616E666172655F636C6F636B]
.org 0x2560
    LDI R1,0x00 ; dungeon_quest.c:2456      LDI R1,0
.org 0x2563
    DEC16 RP0 ; dungeon_quest.c:2457      DEC16 RP0
.org 0x2565
    LDI R1,0x00 ; dungeon_quest.c:2458      LDI R1,0
.org 0x2568
    ST [0x8F67],R0 ; dungeon_quest.c:2459      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x256C
    LDI16 RP0,0x0000 ; dungeon_quest.c:2460      LDI16 RP0,0
.org 0x2570
    JMP 0x2671 ; dungeon_quest.c:2461      JMP L_228
.org 0x2573
    LD R0,[0x8F66] ; dungeon_quest.c:2465      LD R0,[c_66616E666172655F73746570]
.org 0x2577
    LDI R1,0x00 ; dungeon_quest.c:2466      LDI R1,0
.org 0x257A
    LDI16 RP1,0x000C ; dungeon_quest.c:2467      LDI16 RP1,0x000C
.org 0x257E
    CMP16 RP0,RP1 ; dungeon_quest.c:2468      CMP16 RP0,RP1
.org 0x2580
    BNE +24 ; dungeon_quest.c:2469      BNE L_234
.org 0x2582
    CALL 0x1FBF ; dungeon_quest.c:2471      CALL c_73696C656E6365
.org 0x2585
    CALL 0x22BB ; dungeon_quest.c:2472      CALL c_7365747570
.org 0x2588
    LDI16 RP0,0x0001 ; dungeon_quest.c:2473      LDI16 RP0,0x0001
.org 0x258C
    LDI R1,0x00 ; dungeon_quest.c:2474      LDI R1,0
.org 0x258F
    ST [0x8F27],R0 ; dungeon_quest.c:2475      ST [c_7374617465+0],R0
.org 0x2593
    LDI16 RP0,0x0000 ; dungeon_quest.c:2476      LDI16 RP0,0
.org 0x2597
    JMP 0x2671 ; dungeon_quest.c:2477      JMP L_228
.org 0x259A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2481      LDI16 RP0,0x0000
.org 0x259E
    LDI R1,0x00 ; dungeon_quest.c:2482      LDI R1,0
.org 0x25A1
    PUSH16 RP0 ; dungeon_quest.c:2483      PUSH16 RP0
.org 0x25A3
    LDI16 RP0,0x9150 ; dungeon_quest.c:2484      LDI16 RP0,c_66616E66617265
.org 0x25A7
    LD R2,[0x8F66] ; dungeon_quest.c:2485      LD R2,[c_66616E666172655F73746570]
.org 0x25AB
    LDI R3,0x00 ; dungeon_quest.c:2486      LDI R3,0
.org 0x25AE
    ADD16 RP0,RP1 ; dungeon_quest.c:2487      ADD16 RP0,RP1
.org 0x25B0
    LDX R0,[RP0] ; dungeon_quest.c:2488      LDX R0,[RP0]
.org 0x25B2
    LDI R1,0x00 ; dungeon_quest.c:2489      LDI R1,0
.org 0x25B5
    LDI R1,0x00 ; dungeon_quest.c:2490      LDI R1,0
.org 0x25B8
    PUSH16 RP0 ; dungeon_quest.c:2491      PUSH16 RP0
.org 0x25BA
    CALL 0x206B ; dungeon_quest.c:2492      CALL c_7468656D655F6E6F7465
.org 0x25BD
    ADJSP +4 ; dungeon_quest.c:2493      ADJSP +4
.org 0x25BF
    LDI16 RP0,0x0001 ; dungeon_quest.c:2495      LDI16 RP0,0x0001
.org 0x25C3
    LDI R1,0x00 ; dungeon_quest.c:2496      LDI R1,0
.org 0x25C6
    PUSH16 RP0 ; dungeon_quest.c:2497      PUSH16 RP0
.org 0x25C8
    LDI16 RP0,0x9150 ; dungeon_quest.c:2498      LDI16 RP0,c_66616E66617265
.org 0x25CC
    PUSH16 RP0 ; dungeon_quest.c:2499      PUSH16 RP0
.org 0x25CE
    LDI16 RP0,0x000C ; dungeon_quest.c:2500      LDI16 RP0,0x000C
.org 0x25D2
    LD R2,[0x8F66] ; dungeon_quest.c:2501      LD R2,[c_66616E666172655F73746570]
.org 0x25D6
    LDI R3,0x00 ; dungeon_quest.c:2502      LDI R3,0
.org 0x25D9
    ADD16 RP0,RP1 ; dungeon_quest.c:2503      ADD16 RP0,RP1
.org 0x25DB
    MOV16 RP1,RP0 ; dungeon_quest.c:2504      MOV16 RP1,RP0
.org 0x25DD
    POP16 RP0 ; dungeon_quest.c:2505      POP16 RP0
.org 0x25DF
    ADD16 RP0,RP1 ; dungeon_quest.c:2506      ADD16 RP0,RP1
.org 0x25E1
    LDX R0,[RP0] ; dungeon_quest.c:2507      LDX R0,[RP0]
.org 0x25E3
    LDI R1,0x00 ; dungeon_quest.c:2508      LDI R1,0
.org 0x25E6
    LDI R1,0x00 ; dungeon_quest.c:2509      LDI R1,0
.org 0x25E9
    PUSH16 RP0 ; dungeon_quest.c:2510      PUSH16 RP0
.org 0x25EB
    CALL 0x206B ; dungeon_quest.c:2511      CALL c_7468656D655F6E6F7465
.org 0x25EE
    ADJSP +4 ; dungeon_quest.c:2512      ADJSP +4
.org 0x25F0
    LDI16 RP0,0x0003 ; dungeon_quest.c:2514      LDI16 RP0,0x0003
.org 0x25F4
    LDI R1,0x00 ; dungeon_quest.c:2515      LDI R1,0
.org 0x25F7
    PUSH16 RP0 ; dungeon_quest.c:2516      PUSH16 RP0
.org 0x25F9
    LDI16 RP0,0x9150 ; dungeon_quest.c:2517      LDI16 RP0,c_66616E66617265
.org 0x25FD
    PUSH16 RP0 ; dungeon_quest.c:2518      PUSH16 RP0
.org 0x25FF
    LDI16 RP0,0x0018 ; dungeon_quest.c:2519      LDI16 RP0,0x0018
.org 0x2603
    LD R2,[0x8F66] ; dungeon_quest.c:2520      LD R2,[c_66616E666172655F73746570]
.org 0x2607
    LDI R3,0x00 ; dungeon_quest.c:2521      LDI R3,0
.org 0x260A
    ADD16 RP0,RP1 ; dungeon_quest.c:2522      ADD16 RP0,RP1
.org 0x260C
    MOV16 RP1,RP0 ; dungeon_quest.c:2523      MOV16 RP1,RP0
.org 0x260E
    POP16 RP0 ; dungeon_quest.c:2524      POP16 RP0
.org 0x2610
    ADD16 RP0,RP1 ; dungeon_quest.c:2525      ADD16 RP0,RP1
.org 0x2612
    LDX R0,[RP0] ; dungeon_quest.c:2526      LDX R0,[RP0]
.org 0x2614
    LDI R1,0x00 ; dungeon_quest.c:2527      LDI R1,0
.org 0x2617
    LDI R1,0x00 ; dungeon_quest.c:2528      LDI R1,0
.org 0x261A
    PUSH16 RP0 ; dungeon_quest.c:2529      PUSH16 RP0
.org 0x261C
    CALL 0x206B ; dungeon_quest.c:2530      CALL c_7468656D655F6E6F7465
.org 0x261F
    ADJSP +4 ; dungeon_quest.c:2531      ADJSP +4
.org 0x2621
    LDI16 RP0,0x0004 ; dungeon_quest.c:2533      LDI16 RP0,0x0004
.org 0x2625
    LDI R1,0x00 ; dungeon_quest.c:2534      LDI R1,0
.org 0x2628
    PUSH16 RP0 ; dungeon_quest.c:2535      PUSH16 RP0
.org 0x262A
    LDI16 RP0,0x9150 ; dungeon_quest.c:2536      LDI16 RP0,c_66616E66617265
.org 0x262E
    PUSH16 RP0 ; dungeon_quest.c:2537      PUSH16 RP0
.org 0x2630
    LDI16 RP0,0x0024 ; dungeon_quest.c:2538      LDI16 RP0,0x0024
.org 0x2634
    LD R2,[0x8F66] ; dungeon_quest.c:2539      LD R2,[c_66616E666172655F73746570]
.org 0x2638
    LDI R3,0x00 ; dungeon_quest.c:2540      LDI R3,0
.org 0x263B
    ADD16 RP0,RP1 ; dungeon_quest.c:2541      ADD16 RP0,RP1
.org 0x263D
    MOV16 RP1,RP0 ; dungeon_quest.c:2542      MOV16 RP1,RP0
.org 0x263F
    POP16 RP0 ; dungeon_quest.c:2543      POP16 RP0
.org 0x2641
    ADD16 RP0,RP1 ; dungeon_quest.c:2544      ADD16 RP0,RP1
.org 0x2643
    LDX R0,[RP0] ; dungeon_quest.c:2545      LDX R0,[RP0]
.org 0x2645
    LDI R1,0x00 ; dungeon_quest.c:2546      LDI R1,0
.org 0x2648
    LDI R1,0x00 ; dungeon_quest.c:2547      LDI R1,0
.org 0x264B
    PUSH16 RP0 ; dungeon_quest.c:2548      PUSH16 RP0
.org 0x264D
    CALL 0x206B ; dungeon_quest.c:2549      CALL c_7468656D655F6E6F7465
.org 0x2650
    ADJSP +4 ; dungeon_quest.c:2550      ADJSP +4
.org 0x2652
    LD R0,[0x8F66] ; dungeon_quest.c:2552      LD R0,[c_66616E666172655F73746570]
.org 0x2656
    LDI R1,0x00 ; dungeon_quest.c:2553      LDI R1,0
.org 0x2659
    INC16 RP0 ; dungeon_quest.c:2554      INC16 RP0
.org 0x265B
    LDI R1,0x00 ; dungeon_quest.c:2555      LDI R1,0
.org 0x265E
    ST [0x8F66],R0 ; dungeon_quest.c:2556      ST [c_66616E666172655F73746570+0],R0
.org 0x2662
    LDI16 RP0,0x0008 ; dungeon_quest.c:2557      LDI16 RP0,0x0008
.org 0x2666
    LDI R1,0x00 ; dungeon_quest.c:2558      LDI R1,0
.org 0x2669
    ST [0x8F67],R0 ; dungeon_quest.c:2559      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x266D
    LDI16 RP0,0x0000 ; dungeon_quest.c:2561      LDI16 RP0,0
.org 0x2671
    LDI16 RP1,0x000A ; dungeon_quest.c:2563      LDI16 RP1,10
.org 0x2675
    ADD16 RP3,RP1 ; dungeon_quest.c:2564      ADD16 RP3,RP1
.org 0x2677
    RET ; dungeon_quest.c:2565      RET
.org 0x2678
    LDI16 RP1,0x0008 ; dungeon_quest.c:2569      LDI16 RP1,8
.org 0x267C
    SUB16 RP3,RP1 ; dungeon_quest.c:2570      SUB16 RP3,RP1
.org 0x267E
    LDI16 RP1,0xA000 ; dungeon_quest.c:2571      LDI16 RP1,0xA000
.org 0x2682
    CMP16 RP3,RP1 ; dungeon_quest.c:2572      CMP16 RP3,RP1
.org 0x2684
    BHS +3 ; dungeon_quest.c:2573      BHS +3
.org 0x2686
    JMP 0x46CB ; dungeon_quest.c:2574      JMP __frame_fault
.org 0x2689
    LD R0,[0x8F65] ; dungeon_quest.c:2576      LD R0,[c_73686F745F6C656674]
.org 0x268D
    LDI R1,0x00 ; dungeon_quest.c:2577      LDI R1,0
.org 0x2690
    OR R0,R1 ; dungeon_quest.c:2578      OR R0,R1
.org 0x2692
    BEQ +5 ; dungeon_quest.c:2579      BEQ L_240
.org 0x2694
    CALL 0x1E49 ; dungeon_quest.c:2581      CALL c_73686F745F757064617465
.org 0x2697
    JR +14 ; dungeon_quest.c:2582      JR L_241
.org 0x2699
    LDI16 RP0,0x0006 ; dungeon_quest.c:2584      LDI16 RP0,0x0006
.org 0x269D
    LDI R1,0x00 ; dungeon_quest.c:2585      LDI R1,0
.org 0x26A0
    PUSH16 RP0 ; dungeon_quest.c:2586      PUSH16 RP0
.org 0x26A2
    CALL 0x1DAF ; dungeon_quest.c:2587      CALL c_6B696C6C5F766F696365
.org 0x26A5
    ADJSP +2 ; dungeon_quest.c:2588      ADJSP +2
.org 0x26A7
    LD R0,[0x8F5A] ; dungeon_quest.c:2590      LD R0,[c_66785F6C656674]
.org 0x26AB
    LDI R1,0x00 ; dungeon_quest.c:2591      LDI R1,0
.org 0x26AE
    OR R0,R1 ; dungeon_quest.c:2592      OR R0,R1
.org 0x26B0
    BEQ +51 ; dungeon_quest.c:2593      BEQ L_242
.org 0x26B2
    LD R0,[0x8F5A] ; dungeon_quest.c:2595      LD R0,[c_66785F6C656674]
.org 0x26B6
    LDI R1,0x00 ; dungeon_quest.c:2596      LDI R1,0
.org 0x26B9
    DEC16 RP0 ; dungeon_quest.c:2597      DEC16 RP0
.org 0x26BB
    LDI R1,0x00 ; dungeon_quest.c:2598      LDI R1,0
.org 0x26BE
    ST [0x8F5A],R0 ; dungeon_quest.c:2599      ST [c_66785F6C656674+0],R0
.org 0x26C2
    LD R0,[0x8F5A] ; dungeon_quest.c:2600      LD R0,[c_66785F6C656674]
.org 0x26C6
    LDI R1,0x00 ; dungeon_quest.c:2601      LDI R1,0
.org 0x26C9
    OR R0,R1 ; dungeon_quest.c:2602      OR R0,R1
.org 0x26CB
    LDI16 RP0,0x0000 ; dungeon_quest.c:2603      LDI16 RP0,0
.org 0x26CF
    BNE +2 ; dungeon_quest.c:2604      BNE +2
.org 0x26D1
    INC16 RP0 ; dungeon_quest.c:2605      INC16 RP0
.org 0x26D3
    OR R0,R1 ; dungeon_quest.c:2606      OR R0,R1
.org 0x26D5
    BEQ +14 ; dungeon_quest.c:2607      BEQ L_245
.org 0x26D7
    LDI16 RP0,0x0002 ; dungeon_quest.c:2609      LDI16 RP0,0x0002
.org 0x26DB
    LDI R1,0x00 ; dungeon_quest.c:2610      LDI R1,0
.org 0x26DE
    PUSH16 RP0 ; dungeon_quest.c:2611      PUSH16 RP0
.org 0x26E0
    CALL 0x1DAF ; dungeon_quest.c:2612      CALL c_6B696C6C5F766F696365
.org 0x26E3
    ADJSP +2 ; dungeon_quest.c:2613      ADJSP +2
.org 0x26E5
    LD R0,[0x8F27] ; dungeon_quest.c:2617      LD R0,[c_7374617465]
.org 0x26E9
    LDI R1,0x00 ; dungeon_quest.c:2618      LDI R1,0
.org 0x26EC
    OR R0,R1 ; dungeon_quest.c:2619      OR R0,R1
.org 0x26EE
    BNE +5 ; dungeon_quest.c:2620      BNE L_247
.org 0x26F0
    CALL 0x2155 ; dungeon_quest.c:2622      CALL c_7468656D655F6D75736963
.org 0x26F3
    JR +38 ; dungeon_quest.c:2623      JR L_248
.org 0x26F5
    LD R0,[0x8F27] ; dungeon_quest.c:2625      LD R0,[c_7374617465]
.org 0x26F9
    LDI R1,0x00 ; dungeon_quest.c:2626      LDI R1,0
.org 0x26FC
    LDI16 RP1,0x0001 ; dungeon_quest.c:2627      LDI16 RP1,0x0001
.org 0x2700
    CMP16 RP0,RP1 ; dungeon_quest.c:2628      CMP16 RP0,RP1
.org 0x2702
    BNE +5 ; dungeon_quest.c:2629      BNE L_249
.org 0x2704
    CALL 0x1CDC ; dungeon_quest.c:2631      CALL c_67616D65706C61795F6D75736963
.org 0x2707
    JR +18 ; dungeon_quest.c:2632      JR L_250
.org 0x2709
    LD R0,[0x8F27] ; dungeon_quest.c:2634      LD R0,[c_7374617465]
.org 0x270D
    LDI R1,0x00 ; dungeon_quest.c:2635      LDI R1,0
.org 0x2710
    LDI16 RP1,0x0004 ; dungeon_quest.c:2636      LDI16 RP1,0x0004
.org 0x2714
    CMP16 RP0,RP1 ; dungeon_quest.c:2637      CMP16 RP0,RP1
.org 0x2716
    BNE +3 ; dungeon_quest.c:2638      BNE L_251
.org 0x2718
    CALL 0x2540 ; dungeon_quest.c:2640      CALL c_66616E666172655F6D75736963
.org 0x271B
    LDI16 RP0,0x0000 ; dungeon_quest.c:2645      LDI16 RP0,0
.org 0x271F
    LDI16 RP1,0x0008 ; dungeon_quest.c:2647      LDI16 RP1,8
.org 0x2723
    ADD16 RP3,RP1 ; dungeon_quest.c:2648      ADD16 RP3,RP1
.org 0x2725
    RET ; dungeon_quest.c:2649      RET
.org 0x2726
    LDI16 RP1,0x0008 ; dungeon_quest.c:2653      LDI16 RP1,8
.org 0x272A
    SUB16 RP3,RP1 ; dungeon_quest.c:2654      SUB16 RP3,RP1
.org 0x272C
    LDI16 RP1,0xA000 ; dungeon_quest.c:2655      LDI16 RP1,0xA000
.org 0x2730
    CMP16 RP3,RP1 ; dungeon_quest.c:2656      CMP16 RP3,RP1
.org 0x2732
    BHS +3 ; dungeon_quest.c:2657      BHS +3
.org 0x2734
    JMP 0x46CB ; dungeon_quest.c:2658      JMP __frame_fault
.org 0x2737
    LDI16 RP0,0x0000 ; dungeon_quest.c:2662      LDI16 RP0,0x0000
.org 0x273B
    LDI R1,0x00 ; dungeon_quest.c:2663      LDI R1,0
.org 0x273E
    STXI [RP3+2],R0 ; dungeon_quest.c:2664      STXI [RP3+2],R0
.org 0x2741
    LDXI R0,[RP3+2] ; dungeon_quest.c:2666      LDXI R0,[RP3+2]
.org 0x2744
    LDI R1,0x00 ; dungeon_quest.c:2667      LDI R1,0
.org 0x2747
    LDI16 RP1,0x0008 ; dungeon_quest.c:2668      LDI16 RP1,0x0008
.org 0x274B
    CMP16 RP0,RP1 ; dungeon_quest.c:2669      CMP16 RP0,RP1
.org 0x274D
    BLT +3 ; dungeon_quest.c:2670      BLT +3
.org 0x274F
    JMP 0x280D ; dungeon_quest.c:2671      JMP L_261
.org 0x2752
    CALL 0x0F9A ; dungeon_quest.c:2672      CALL c_61686E385F6B6579
.org 0x2755
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2673      STXI16 [RP3+0],RP0
.org 0x2758
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2674      LDXI16 RP0,[RP3+0]
.org 0x275B
    LDI16 RP1,0xFFFF ; dungeon_quest.c:2675      LDI16 RP1,0xFFFF
.org 0x275F
    CMP16 RP0,RP1 ; dungeon_quest.c:2676      CMP16 RP0,RP1
.org 0x2761
    BNE +7 ; dungeon_quest.c:2677      BNE L_263
.org 0x2763
    LDI16 RP0,0x0000 ; dungeon_quest.c:2679      LDI16 RP0,0
.org 0x2767
    JMP 0x2811 ; dungeon_quest.c:2680      JMP L_253
.org 0x276A
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2682      LDXI16 RP0,[RP3+0]
.org 0x276D
    LDI16 RP1,0x00F0 ; dungeon_quest.c:2683      LDI16 RP1,0x00F0
.org 0x2771
    CMP16 RP0,RP1 ; dungeon_quest.c:2684      CMP16 RP0,RP1
.org 0x2773
    BNE +14 ; dungeon_quest.c:2685      BNE L_265
.org 0x2775
    LDI16 RP0,0x0001 ; dungeon_quest.c:2687      LDI16 RP0,0x0001
.org 0x2779
    LDI R1,0x00 ; dungeon_quest.c:2688      LDI R1,0
.org 0x277C
    ST [0x8F5F],R0 ; dungeon_quest.c:2689      ST [c_6B65795F627265616B+0],R0
.org 0x2780
    JMP 0x27FC ; dungeon_quest.c:2690      JMP L_266
.org 0x2783
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2692      LDXI16 RP0,[RP3+0]
.org 0x2786
    LDI16 RP1,0x00E0 ; dungeon_quest.c:2693      LDI16 RP1,0x00E0
.org 0x278A
    CMP16 RP0,RP1 ; dungeon_quest.c:2694      CMP16 RP0,RP1
.org 0x278C
    BNE +13 ; dungeon_quest.c:2695      BNE L_267
.org 0x278E
    LDI16 RP0,0x0001 ; dungeon_quest.c:2697      LDI16 RP0,0x0001
.org 0x2792
    LDI R1,0x00 ; dungeon_quest.c:2698      LDI R1,0
.org 0x2795
    ST [0x8F60],R0 ; dungeon_quest.c:2699      ST [c_6B65795F657874+0],R0
.org 0x2799
    JR +97 ; dungeon_quest.c:2700      JR L_268
.org 0x279B
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2702      LDXI16 RP0,[RP3+0]
.org 0x279E
    LDI16 RP1,0x0029 ; dungeon_quest.c:2703      LDI16 RP1,0x0029
.org 0x27A2
    CMP16 RP0,RP1 ; dungeon_quest.c:2704      CMP16 RP0,RP1
.org 0x27A4
    BNE +29 ; dungeon_quest.c:2705      BNE L_272
.org 0x27A6
    LD R0,[0x8F60] ; dungeon_quest.c:2707      LD R0,[c_6B65795F657874]
.org 0x27AA
    LDI R1,0x00 ; dungeon_quest.c:2708      LDI R1,0
.org 0x27AD
    OR R0,R1 ; dungeon_quest.c:2709      OR R0,R1
.org 0x27AF
    LDI16 RP0,0x0000 ; dungeon_quest.c:2710      LDI16 RP0,0
.org 0x27B3
    BNE +2 ; dungeon_quest.c:2711      BNE +2
.org 0x27B5
    INC16 RP0 ; dungeon_quest.c:2712      INC16 RP0
.org 0x27B7
    OR R0,R1 ; dungeon_quest.c:2713      OR R0,R1
.org 0x27B9
    LDI16 RP0,0x0000 ; dungeon_quest.c:2714      LDI16 RP0,0
.org 0x27BD
    BEQ +2 ; dungeon_quest.c:2715      BEQ +2
.org 0x27BF
    INC16 RP0 ; dungeon_quest.c:2716      INC16 RP0
.org 0x27C1
    JR +4 ; dungeon_quest.c:2717      JR L_273
.org 0x27C3
    LDI16 RP0,0x0000 ; dungeon_quest.c:2719      LDI16 RP0,0
.org 0x27C7
    OR R0,R1 ; dungeon_quest.c:2721      OR R0,R1
.org 0x27C9
    BEQ +27 ; dungeon_quest.c:2722      BEQ L_270
.org 0x27CB
    LD R0,[0x8F5F] ; dungeon_quest.c:2724      LD R0,[c_6B65795F627265616B]
.org 0x27CF
    LDI R1,0x00 ; dungeon_quest.c:2725      LDI R1,0
.org 0x27D2
    OR R0,R1 ; dungeon_quest.c:2726      OR R0,R1
.org 0x27D4
    LDI16 RP0,0x0000 ; dungeon_quest.c:2727      LDI16 RP0,0
.org 0x27D8
    BNE +2 ; dungeon_quest.c:2728      BNE +2
.org 0x27DA
    INC16 RP0 ; dungeon_quest.c:2729      INC16 RP0
.org 0x27DC
    LDI R1,0x00 ; dungeon_quest.c:2730      LDI R1,0
.org 0x27DF
    LDI R1,0x00 ; dungeon_quest.c:2731      LDI R1,0
.org 0x27E2
    ST [0x8F5E],R0 ; dungeon_quest.c:2732      ST [c_73706163655F646F776E+0],R0
.org 0x27E6
    LDI16 RP0,0x0000 ; dungeon_quest.c:2734      LDI16 RP0,0x0000
.org 0x27EA
    LDI R1,0x00 ; dungeon_quest.c:2735      LDI R1,0
.org 0x27ED
    ST [0x8F5F],R0 ; dungeon_quest.c:2736      ST [c_6B65795F627265616B+0],R0
.org 0x27F1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2737      LDI16 RP0,0x0000
.org 0x27F5
    LDI R1,0x00 ; dungeon_quest.c:2738      LDI R1,0
.org 0x27F8
    ST [0x8F60],R0 ; dungeon_quest.c:2739      ST [c_6B65795F657874+0],R0
.org 0x27FC
    LDXI R0,[RP3+2] ; dungeon_quest.c:2745      LDXI R0,[RP3+2]
.org 0x27FF
    LDI R1,0x00 ; dungeon_quest.c:2746      LDI R1,0
.org 0x2802
    INC16 RP0 ; dungeon_quest.c:2747      INC16 RP0
.org 0x2804
    LDI R1,0x00 ; dungeon_quest.c:2748      LDI R1,0
.org 0x2807
    STXI [RP3+2],R0 ; dungeon_quest.c:2749      STXI [RP3+2],R0
.org 0x280A
    JMP 0x2741 ; dungeon_quest.c:2750      JMP L_259
.org 0x280D
    LDI16 RP0,0x0000 ; dungeon_quest.c:2754      LDI16 RP0,0
.org 0x2811
    LDI16 RP1,0x0008 ; dungeon_quest.c:2756      LDI16 RP1,8
.org 0x2815
    ADD16 RP3,RP1 ; dungeon_quest.c:2757      ADD16 RP3,RP1
.org 0x2817
    RET ; dungeon_quest.c:2758      RET
.org 0x2818
    LDI16 RP1,0x000C ; dungeon_quest.c:2762      LDI16 RP1,12
.org 0x281C
    SUB16 RP3,RP1 ; dungeon_quest.c:2763      SUB16 RP3,RP1
.org 0x281E
    LDI16 RP1,0xA000 ; dungeon_quest.c:2764      LDI16 RP1,0xA000
.org 0x2822
    CMP16 RP3,RP1 ; dungeon_quest.c:2765      CMP16 RP3,RP1
.org 0x2824
    BHS +3 ; dungeon_quest.c:2766      BHS +3
.org 0x2826
    JMP 0x46CB ; dungeon_quest.c:2767      JMP __frame_fault
.org 0x2829
    LD R0,[0x8F5D] ; dungeon_quest.c:2770      LD R0,[c_696E74726F5F7469636B]
.org 0x282D
    LDI R1,0x00 ; dungeon_quest.c:2771      LDI R1,0
.org 0x2830
    INC16 RP0 ; dungeon_quest.c:2772      INC16 RP0
.org 0x2832
    LDI R1,0x00 ; dungeon_quest.c:2773      LDI R1,0
.org 0x2835
    ST [0x8F5D],R0 ; dungeon_quest.c:2774      ST [c_696E74726F5F7469636B+0],R0
.org 0x2839
    LD R0,[0x8F5D] ; dungeon_quest.c:2775      LD R0,[c_696E74726F5F7469636B]
.org 0x283D
    LDI R1,0x00 ; dungeon_quest.c:2776      LDI R1,0
.org 0x2840
    ANDI R0,0x07 ; dungeon_quest.c:2777      ANDI R0,7
.org 0x2843
    LDI R1,0x00 ; dungeon_quest.c:2778      LDI R1,0
.org 0x2846
    OR R0,R1 ; dungeon_quest.c:2779      OR R0,R1
.org 0x2848
    BEQ +7 ; dungeon_quest.c:2780      BEQ L_278
.org 0x284A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2782      LDI16 RP0,0
.org 0x284E
    JMP 0x2983 ; dungeon_quest.c:2783      JMP L_274
.org 0x2851
    LD R0,[0x8F5D] ; dungeon_quest.c:2785      LD R0,[c_696E74726F5F7469636B]
.org 0x2855
    LDI R1,0x00 ; dungeon_quest.c:2786      LDI R1,0
.org 0x2858
    SAR R1 ; dungeon_quest.c:2787      SAR R1
.org 0x285A
    RCR R0 ; dungeon_quest.c:2788      RCR R0
.org 0x285C
    SAR R1 ; dungeon_quest.c:2789      SAR R1
.org 0x285E
    RCR R0 ; dungeon_quest.c:2790      RCR R0
.org 0x2860
    SAR R1 ; dungeon_quest.c:2791      SAR R1
.org 0x2862
    RCR R0 ; dungeon_quest.c:2792      RCR R0
.org 0x2864
    ANDI R0,0x0F ; dungeon_quest.c:2793      ANDI R0,15
.org 0x2867
    LDI R1,0x00 ; dungeon_quest.c:2794      LDI R1,0
.org 0x286A
    LDI R1,0x00 ; dungeon_quest.c:2795      LDI R1,0
.org 0x286D
    LDI R1,0x00 ; dungeon_quest.c:2796      LDI R1,0
.org 0x2870
    STXI [RP3+0],R0 ; dungeon_quest.c:2797      STXI [RP3+0],R0
.org 0x2873
    LDI16 RP0,0xD780 ; dungeon_quest.c:2798      LDI16 RP0,0xD780
.org 0x2877
    PUSH16 RP0 ; dungeon_quest.c:2799      PUSH16 RP0
.org 0x2879
    LDI16 RP0,0x0002 ; dungeon_quest.c:2800      LDI16 RP0,0x0002
.org 0x287D
    PUSH16 RP0 ; dungeon_quest.c:2801      PUSH16 RP0
.org 0x287F
    LDI16 RP0,0x000C ; dungeon_quest.c:2802      LDI16 RP0,0x000C
.org 0x2883
    LDXI R2,[RP3+0] ; dungeon_quest.c:2803      LDXI R2,[RP3+0]
.org 0x2886
    LDI R3,0x00 ; dungeon_quest.c:2804      LDI R3,0
.org 0x2889
    ADD16 RP0,RP1 ; dungeon_quest.c:2805      ADD16 RP0,RP1
.org 0x288B
    MOV16 RP1,RP0 ; dungeon_quest.c:2806      MOV16 RP1,RP0
.org 0x288D
    POP16 RP0 ; dungeon_quest.c:2807      POP16 RP0
.org 0x288F
    CALL 0x46CE ; dungeon_quest.c:2808      CALL __mul
.org 0x2892
    MOV16 RP1,RP0 ; dungeon_quest.c:2809      MOV16 RP1,RP0
.org 0x2894
    POP16 RP0 ; dungeon_quest.c:2810      POP16 RP0
.org 0x2896
    ADD16 RP0,RP1 ; dungeon_quest.c:2811      ADD16 RP0,RP1
.org 0x2898
    PUSH16 RP0 ; dungeon_quest.c:2812      PUSH16 RP0
.org 0x289A
    CALL 0x11B7 ; dungeon_quest.c:2813      CALL c_61646472657373
.org 0x289D
    ADJSP +2 ; dungeon_quest.c:2814      ADJSP +2
.org 0x289F
    LDI16 RP0,0x0003 ; dungeon_quest.c:2815      LDI16 RP0,0x0003
.org 0x28A3
    LDI R1,0x00 ; dungeon_quest.c:2816      LDI R1,0
.org 0x28A6
    PUSH16 RP0 ; dungeon_quest.c:2817      PUSH16 RP0
.org 0x28A8
    CALL 0x1204 ; dungeon_quest.c:2818      CALL c_74696C65
.org 0x28AB
    ADJSP +2 ; dungeon_quest.c:2819      ADJSP +2
.org 0x28AD
    LDI16 RP0,0xD780 ; dungeon_quest.c:2820      LDI16 RP0,0xD780
.org 0x28B1
    PUSH16 RP0 ; dungeon_quest.c:2821      PUSH16 RP0
.org 0x28B3
    LDI16 RP0,0x0002 ; dungeon_quest.c:2822      LDI16 RP0,0x0002
.org 0x28B7
    PUSH16 RP0 ; dungeon_quest.c:2823      PUSH16 RP0
.org 0x28B9
    LDI16 RP0,0x000C ; dungeon_quest.c:2824      LDI16 RP0,0x000C
.org 0x28BD
    PUSH16 RP0 ; dungeon_quest.c:2825      PUSH16 RP0
.org 0x28BF
    LDXI R0,[RP3+0] ; dungeon_quest.c:2826      LDXI R0,[RP3+0]
.org 0x28C2
    LDI R1,0x00 ; dungeon_quest.c:2827      LDI R1,0
.org 0x28C5
    LDI16 RP1,0x000F ; dungeon_quest.c:2828      LDI16 RP1,0x000F
.org 0x28C9
    ADD16 RP0,RP1 ; dungeon_quest.c:2829      ADD16 RP0,RP1
.org 0x28CB
    ANDI R0,0x0F ; dungeon_quest.c:2830      ANDI R0,15
.org 0x28CE
    LDI R1,0x00 ; dungeon_quest.c:2831      LDI R1,0
.org 0x28D1
    MOV16 RP1,RP0 ; dungeon_quest.c:2832      MOV16 RP1,RP0
.org 0x28D3
    POP16 RP0 ; dungeon_quest.c:2833      POP16 RP0
.org 0x28D5
    ADD16 RP0,RP1 ; dungeon_quest.c:2834      ADD16 RP0,RP1
.org 0x28D7
    MOV16 RP1,RP0 ; dungeon_quest.c:2835      MOV16 RP1,RP0
.org 0x28D9
    POP16 RP0 ; dungeon_quest.c:2836      POP16 RP0
.org 0x28DB
    CALL 0x46CE ; dungeon_quest.c:2837      CALL __mul
.org 0x28DE
    MOV16 RP1,RP0 ; dungeon_quest.c:2838      MOV16 RP1,RP0
.org 0x28E0
    POP16 RP0 ; dungeon_quest.c:2839      POP16 RP0
.org 0x28E2
    ADD16 RP0,RP1 ; dungeon_quest.c:2840      ADD16 RP0,RP1
.org 0x28E4
    PUSH16 RP0 ; dungeon_quest.c:2841      PUSH16 RP0
.org 0x28E6
    CALL 0x11B7 ; dungeon_quest.c:2842      CALL c_61646472657373
.org 0x28E9
    ADJSP +2 ; dungeon_quest.c:2843      ADJSP +2
.org 0x28EB
    LDI16 RP0,0x0000 ; dungeon_quest.c:2844      LDI16 RP0,0x0000
.org 0x28EF
    LDI R1,0x00 ; dungeon_quest.c:2845      LDI R1,0
.org 0x28F2
    PUSH16 RP0 ; dungeon_quest.c:2846      PUSH16 RP0
.org 0x28F4
    CALL 0x1204 ; dungeon_quest.c:2847      CALL c_74696C65
.org 0x28F7
    ADJSP +2 ; dungeon_quest.c:2848      ADJSP +2
.org 0x28F9
    LDI16 RP0,0xE100 ; dungeon_quest.c:2849      LDI16 RP0,0xE100
.org 0x28FD
    PUSH16 RP0 ; dungeon_quest.c:2850      PUSH16 RP0
.org 0x28FF
    LDI16 RP0,0x0002 ; dungeon_quest.c:2851      LDI16 RP0,0x0002
.org 0x2903
    PUSH16 RP0 ; dungeon_quest.c:2852      PUSH16 RP0
.org 0x2905
    LDI16 RP0,0x001B ; dungeon_quest.c:2853      LDI16 RP0,0x001B
.org 0x2909
    LDXI R2,[RP3+0] ; dungeon_quest.c:2854      LDXI R2,[RP3+0]
.org 0x290C
    LDI R3,0x00 ; dungeon_quest.c:2855      LDI R3,0
.org 0x290F
    SUB16 RP0,RP1 ; dungeon_quest.c:2856      SUB16 RP0,RP1
.org 0x2911
    MOV16 RP1,RP0 ; dungeon_quest.c:2857      MOV16 RP1,RP0
.org 0x2913
    POP16 RP0 ; dungeon_quest.c:2858      POP16 RP0
.org 0x2915
    CALL 0x46CE ; dungeon_quest.c:2859      CALL __mul
.org 0x2918
    MOV16 RP1,RP0 ; dungeon_quest.c:2860      MOV16 RP1,RP0
.org 0x291A
    POP16 RP0 ; dungeon_quest.c:2861      POP16 RP0
.org 0x291C
    ADD16 RP0,RP1 ; dungeon_quest.c:2862      ADD16 RP0,RP1
.org 0x291E
    PUSH16 RP0 ; dungeon_quest.c:2863      PUSH16 RP0
.org 0x2920
    CALL 0x11B7 ; dungeon_quest.c:2864      CALL c_61646472657373
.org 0x2923
    ADJSP +2 ; dungeon_quest.c:2865      ADJSP +2
.org 0x2925
    LDI16 RP0,0x0007 ; dungeon_quest.c:2866      LDI16 RP0,0x0007
.org 0x2929
    LDI R1,0x00 ; dungeon_quest.c:2867      LDI R1,0
.org 0x292C
    PUSH16 RP0 ; dungeon_quest.c:2868      PUSH16 RP0
.org 0x292E
    CALL 0x1204 ; dungeon_quest.c:2869      CALL c_74696C65
.org 0x2931
    ADJSP +2 ; dungeon_quest.c:2870      ADJSP +2
.org 0x2933
    LDI16 RP0,0xE100 ; dungeon_quest.c:2871      LDI16 RP0,0xE100
.org 0x2937
    PUSH16 RP0 ; dungeon_quest.c:2872      PUSH16 RP0
.org 0x2939
    LDI16 RP0,0x0002 ; dungeon_quest.c:2873      LDI16 RP0,0x0002
.org 0x293D
    PUSH16 RP0 ; dungeon_quest.c:2874      PUSH16 RP0
.org 0x293F
    LDI16 RP0,0x001B ; dungeon_quest.c:2875      LDI16 RP0,0x001B
.org 0x2943
    PUSH16 RP0 ; dungeon_quest.c:2876      PUSH16 RP0
.org 0x2945
    LDXI R0,[RP3+0] ; dungeon_quest.c:2877      LDXI R0,[RP3+0]
.org 0x2948
    LDI R1,0x00 ; dungeon_quest.c:2878      LDI R1,0
.org 0x294B
    LDI16 RP1,0x000F ; dungeon_quest.c:2879      LDI16 RP1,0x000F
.org 0x294F
    ADD16 RP0,RP1 ; dungeon_quest.c:2880      ADD16 RP0,RP1
.org 0x2951
    ANDI R0,0x0F ; dungeon_quest.c:2881      ANDI R0,15
.org 0x2954
    LDI R1,0x00 ; dungeon_quest.c:2882      LDI R1,0
.org 0x2957
    MOV16 RP1,RP0 ; dungeon_quest.c:2883      MOV16 RP1,RP0
.org 0x2959
    POP16 RP0 ; dungeon_quest.c:2884      POP16 RP0
.org 0x295B
    SUB16 RP0,RP1 ; dungeon_quest.c:2885      SUB16 RP0,RP1
.org 0x295D
    MOV16 RP1,RP0 ; dungeon_quest.c:2886      MOV16 RP1,RP0
.org 0x295F
    POP16 RP0 ; dungeon_quest.c:2887      POP16 RP0
.org 0x2961
    CALL 0x46CE ; dungeon_quest.c:2888      CALL __mul
.org 0x2964
    MOV16 RP1,RP0 ; dungeon_quest.c:2889      MOV16 RP1,RP0
.org 0x2966
    POP16 RP0 ; dungeon_quest.c:2890      POP16 RP0
.org 0x2968
    ADD16 RP0,RP1 ; dungeon_quest.c:2891      ADD16 RP0,RP1
.org 0x296A
    PUSH16 RP0 ; dungeon_quest.c:2892      PUSH16 RP0
.org 0x296C
    CALL 0x11B7 ; dungeon_quest.c:2893      CALL c_61646472657373
.org 0x296F
    ADJSP +2 ; dungeon_quest.c:2894      ADJSP +2
.org 0x2971
    LDI16 RP0,0x0000 ; dungeon_quest.c:2895      LDI16 RP0,0x0000
.org 0x2975
    LDI R1,0x00 ; dungeon_quest.c:2896      LDI R1,0
.org 0x2978
    PUSH16 RP0 ; dungeon_quest.c:2897      PUSH16 RP0
.org 0x297A
    CALL 0x1204 ; dungeon_quest.c:2898      CALL c_74696C65
.org 0x297D
    ADJSP +2 ; dungeon_quest.c:2899      ADJSP +2
.org 0x297F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2901      LDI16 RP0,0
.org 0x2983
    LDI16 RP1,0x000C ; dungeon_quest.c:2903      LDI16 RP1,12
.org 0x2987
    ADD16 RP3,RP1 ; dungeon_quest.c:2904      ADD16 RP3,RP1
.org 0x2989
    RET ; dungeon_quest.c:2905      RET
.org 0x298A
    LDI16 RP1,0x000C ; dungeon_quest.c:2909      LDI16 RP1,12
.org 0x298E
    SUB16 RP3,RP1 ; dungeon_quest.c:2910      SUB16 RP3,RP1
.org 0x2990
    LDI16 RP1,0xA000 ; dungeon_quest.c:2911      LDI16 RP1,0xA000
.org 0x2994
    CMP16 RP3,RP1 ; dungeon_quest.c:2912      CMP16 RP3,RP1
.org 0x2996
    BHS +3 ; dungeon_quest.c:2913      BHS +3
.org 0x2998
    JMP 0x46CB ; dungeon_quest.c:2914      JMP __frame_fault
.org 0x299B
    LDI16 RP0,0x0002 ; dungeon_quest.c:2916      LDI16 RP0,0x0002
.org 0x299F
    LDI R1,0x00 ; dungeon_quest.c:2917      LDI R1,0
.org 0x29A2
    PUSH16 RP0 ; dungeon_quest.c:2918      PUSH16 RP0
.org 0x29A4
    LDI16 RP0,0x0001 ; dungeon_quest.c:2919      LDI16 RP0,0x0001
.org 0x29A8
    LDI R1,0x00 ; dungeon_quest.c:2920      LDI R1,0
.org 0x29AB
    PUSH16 RP0 ; dungeon_quest.c:2921      PUSH16 RP0
.org 0x29AD
    LDI16 RP0,0x4744 ; dungeon_quest.c:2922      LDI16 RP0,str_0
.org 0x29B1
    PUSH16 RP0 ; dungeon_quest.c:2923      PUSH16 RP0
.org 0x29B3
    CALL 0x1319 ; dungeon_quest.c:2924      CALL c_746578745F6174
.org 0x29B6
    ADJSP +6 ; dungeon_quest.c:2925      ADJSP +6
.org 0x29B8
    LDI16 RP0,0x0008 ; dungeon_quest.c:2926      LDI16 RP0,0x0008
.org 0x29BC
    LDI R1,0x00 ; dungeon_quest.c:2927      LDI R1,0
.org 0x29BF
    PUSH16 RP0 ; dungeon_quest.c:2928      PUSH16 RP0
.org 0x29C1
    LDI16 RP0,0x0001 ; dungeon_quest.c:2929      LDI16 RP0,0x0001
.org 0x29C5
    LDI R1,0x00 ; dungeon_quest.c:2930      LDI R1,0
.org 0x29C8
    PUSH16 RP0 ; dungeon_quest.c:2931      PUSH16 RP0
.org 0x29CA
    LD R0,[0x8F23] ; dungeon_quest.c:2932      LD R0,[c_6C6576656C]
.org 0x29CE
    LDI R1,0x00 ; dungeon_quest.c:2933      LDI R1,0
.org 0x29D1
    INC16 RP0 ; dungeon_quest.c:2934      INC16 RP0
.org 0x29D3
    LDI R1,0x00 ; dungeon_quest.c:2935      LDI R1,0
.org 0x29D6
    LDI R1,0x00 ; dungeon_quest.c:2936      LDI R1,0
.org 0x29D9
    PUSH16 RP0 ; dungeon_quest.c:2937      PUSH16 RP0
.org 0x29DB
    CALL 0x13B2 ; dungeon_quest.c:2938      CALL c_6E756D626572
.org 0x29DE
    ADJSP +6 ; dungeon_quest.c:2939      ADJSP +6
.org 0x29E0
    LDI16 RP0,0x000C ; dungeon_quest.c:2940      LDI16 RP0,0x000C
.org 0x29E4
    LDI R1,0x00 ; dungeon_quest.c:2941      LDI R1,0
.org 0x29E7
    PUSH16 RP0 ; dungeon_quest.c:2942      PUSH16 RP0
.org 0x29E9
    LDI16 RP0,0x0001 ; dungeon_quest.c:2943      LDI16 RP0,0x0001
.org 0x29ED
    LDI R1,0x00 ; dungeon_quest.c:2944      LDI R1,0
.org 0x29F0
    PUSH16 RP0 ; dungeon_quest.c:2945      PUSH16 RP0
.org 0x29F2
    LDI16 RP0,0x474A ; dungeon_quest.c:2946      LDI16 RP0,str_1
.org 0x29F6
    PUSH16 RP0 ; dungeon_quest.c:2947      PUSH16 RP0
.org 0x29F8
    CALL 0x1319 ; dungeon_quest.c:2948      CALL c_746578745F6174
.org 0x29FB
    ADJSP +6 ; dungeon_quest.c:2949      ADJSP +6
.org 0x29FD
    LDI16 RP0,0x000F ; dungeon_quest.c:2950      LDI16 RP0,0x000F
.org 0x2A01
    LDI R1,0x00 ; dungeon_quest.c:2951      LDI R1,0
.org 0x2A04
    PUSH16 RP0 ; dungeon_quest.c:2952      PUSH16 RP0
.org 0x2A06
    LDI16 RP0,0x0001 ; dungeon_quest.c:2953      LDI16 RP0,0x0001
.org 0x2A0A
    LDI R1,0x00 ; dungeon_quest.c:2954      LDI R1,0
.org 0x2A0D
    PUSH16 RP0 ; dungeon_quest.c:2955      PUSH16 RP0
.org 0x2A0F
    LD R0,[0x8F24] ; dungeon_quest.c:2956      LD R0,[c_6870]
.org 0x2A13
    LDI R1,0x00 ; dungeon_quest.c:2957      LDI R1,0
.org 0x2A16
    LDI R1,0x00 ; dungeon_quest.c:2958      LDI R1,0
.org 0x2A19
    PUSH16 RP0 ; dungeon_quest.c:2959      PUSH16 RP0
.org 0x2A1B
    CALL 0x13B2 ; dungeon_quest.c:2960      CALL c_6E756D626572
.org 0x2A1E
    ADJSP +6 ; dungeon_quest.c:2961      ADJSP +6
.org 0x2A20
    LDI16 RP0,0x0014 ; dungeon_quest.c:2962      LDI16 RP0,0x0014
.org 0x2A24
    LDI R1,0x00 ; dungeon_quest.c:2963      LDI R1,0
.org 0x2A27
    PUSH16 RP0 ; dungeon_quest.c:2964      PUSH16 RP0
.org 0x2A29
    LDI16 RP0,0x0001 ; dungeon_quest.c:2965      LDI16 RP0,0x0001
.org 0x2A2D
    LDI R1,0x00 ; dungeon_quest.c:2966      LDI R1,0
.org 0x2A30
    PUSH16 RP0 ; dungeon_quest.c:2967      PUSH16 RP0
.org 0x2A32
    LDI16 RP0,0x474D ; dungeon_quest.c:2968      LDI16 RP0,str_2
.org 0x2A36
    PUSH16 RP0 ; dungeon_quest.c:2969      PUSH16 RP0
.org 0x2A38
    CALL 0x1319 ; dungeon_quest.c:2970      CALL c_746578745F6174
.org 0x2A3B
    ADJSP +6 ; dungeon_quest.c:2971      ADJSP +6
.org 0x2A3D
    LDI16 RP0,0x0019 ; dungeon_quest.c:2972      LDI16 RP0,0x0019
.org 0x2A41
    LDI R1,0x00 ; dungeon_quest.c:2973      LDI R1,0
.org 0x2A44
    PUSH16 RP0 ; dungeon_quest.c:2974      PUSH16 RP0
.org 0x2A46
    LDI16 RP0,0x0001 ; dungeon_quest.c:2975      LDI16 RP0,0x0001
.org 0x2A4A
    LDI R1,0x00 ; dungeon_quest.c:2976      LDI R1,0
.org 0x2A4D
    PUSH16 RP0 ; dungeon_quest.c:2977      PUSH16 RP0
.org 0x2A4F
    LD R0,[0x8F25] ; dungeon_quest.c:2978      LD R0,[c_67656D73]
.org 0x2A53
    LDI R1,0x00 ; dungeon_quest.c:2979      LDI R1,0
.org 0x2A56
    LDI R1,0x00 ; dungeon_quest.c:2980      LDI R1,0
.org 0x2A59
    PUSH16 RP0 ; dungeon_quest.c:2981      PUSH16 RP0
.org 0x2A5B
    CALL 0x13B2 ; dungeon_quest.c:2982      CALL c_6E756D626572
.org 0x2A5E
    ADJSP +6 ; dungeon_quest.c:2983      ADJSP +6
.org 0x2A60
    LDI16 RP0,0x001E ; dungeon_quest.c:2984      LDI16 RP0,0x001E
.org 0x2A64
    LDI R1,0x00 ; dungeon_quest.c:2985      LDI R1,0
.org 0x2A67
    PUSH16 RP0 ; dungeon_quest.c:2986      PUSH16 RP0
.org 0x2A69
    LDI16 RP0,0x0001 ; dungeon_quest.c:2987      LDI16 RP0,0x0001
.org 0x2A6D
    LDI R1,0x00 ; dungeon_quest.c:2988      LDI R1,0
.org 0x2A70
    PUSH16 RP0 ; dungeon_quest.c:2989      PUSH16 RP0
.org 0x2A72
    LDI16 RP0,0x4752 ; dungeon_quest.c:2990      LDI16 RP0,str_3
.org 0x2A76
    PUSH16 RP0 ; dungeon_quest.c:2991      PUSH16 RP0
.org 0x2A78
    CALL 0x1319 ; dungeon_quest.c:2992      CALL c_746578745F6174
.org 0x2A7B
    ADJSP +6 ; dungeon_quest.c:2993      ADJSP +6
.org 0x2A7D
    LDI16 RP0,0x0022 ; dungeon_quest.c:2994      LDI16 RP0,0x0022
.org 0x2A81
    LDI R1,0x00 ; dungeon_quest.c:2995      LDI R1,0
.org 0x2A84
    PUSH16 RP0 ; dungeon_quest.c:2996      PUSH16 RP0
.org 0x2A86
    LDI16 RP0,0x0001 ; dungeon_quest.c:2997      LDI16 RP0,0x0001
.org 0x2A8A
    LDI R1,0x00 ; dungeon_quest.c:2998      LDI R1,0
.org 0x2A8D
    PUSH16 RP0 ; dungeon_quest.c:2999      PUSH16 RP0
.org 0x2A8F
    LD R0,[0x8F26] ; dungeon_quest.c:3000      LD R0,[c_6B6579]
.org 0x2A93
    LDI R1,0x00 ; dungeon_quest.c:3001      LDI R1,0
.org 0x2A96
    LDI R1,0x00 ; dungeon_quest.c:3002      LDI R1,0
.org 0x2A99
    PUSH16 RP0 ; dungeon_quest.c:3003      PUSH16 RP0
.org 0x2A9B
    CALL 0x13B2 ; dungeon_quest.c:3004      CALL c_6E756D626572
.org 0x2A9E
    ADJSP +6 ; dungeon_quest.c:3005      ADJSP +6
.org 0x2AA0
    LDI16 RP0,0x0000 ; dungeon_quest.c:3007      LDI16 RP0,0
.org 0x2AA4
    LDI16 RP1,0x000C ; dungeon_quest.c:3009      LDI16 RP1,12
.org 0x2AA8
    ADD16 RP3,RP1 ; dungeon_quest.c:3010      ADD16 RP3,RP1
.org 0x2AAA
    RET ; dungeon_quest.c:3011      RET
.org 0x2AAB
    LDI16 RP1,0x000C ; dungeon_quest.c:3015      LDI16 RP1,12
.org 0x2AAF
    SUB16 RP3,RP1 ; dungeon_quest.c:3016      SUB16 RP3,RP1
.org 0x2AB1
    LDI16 RP1,0xA000 ; dungeon_quest.c:3017      LDI16 RP1,0xA000
.org 0x2AB5
    CMP16 RP3,RP1 ; dungeon_quest.c:3018      CMP16 RP3,RP1
.org 0x2AB7
    BHS +3 ; dungeon_quest.c:3019      BHS +3
.org 0x2AB9
    JMP 0x46CB ; dungeon_quest.c:3020      JMP __frame_fault
.org 0x2ABC
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3021      LDS16 RP0,[SP+2]
.org 0x2ABF
    STXI [RP3+0],R0 ; dungeon_quest.c:3022      STXI [RP3+0],R0
.org 0x2AC2
    LDXI R0,[RP3+0] ; dungeon_quest.c:3024      LDXI R0,[RP3+0]
.org 0x2AC5
    LDI R1,0x00 ; dungeon_quest.c:3025      LDI R1,0
.org 0x2AC8
    LDI R1,0x00 ; dungeon_quest.c:3026      LDI R1,0
.org 0x2ACB
    ST [0x8F27],R0 ; dungeon_quest.c:3027      ST [c_7374617465+0],R0
.org 0x2ACF
    CALL 0x1FBF ; dungeon_quest.c:3028      CALL c_73696C656E6365
.org 0x2AD2
    LDI16 RP0,0x0000 ; dungeon_quest.c:3029      LDI16 RP0,0x0000
.org 0x2AD6
    LDI R1,0x00 ; dungeon_quest.c:3030      LDI R1,0
.org 0x2AD9
    ST [0x8F5D],R0 ; dungeon_quest.c:3031      ST [c_696E74726F5F7469636B+0],R0
.org 0x2ADD
    CALL 0x1876 ; dungeon_quest.c:3032      CALL c_626C616E6B
.org 0x2AE0
    LDXI R0,[RP3+0] ; dungeon_quest.c:3033      LDXI R0,[RP3+0]
.org 0x2AE3
    LDI R1,0x00 ; dungeon_quest.c:3034      LDI R1,0
.org 0x2AE6
    OR R0,R1 ; dungeon_quest.c:3035      OR R0,R1
.org 0x2AE8
    BEQ +3 ; dungeon_quest.c:3036      BEQ +3
.org 0x2AEA
    JMP 0x2B9E ; dungeon_quest.c:3037      JMP L_286
.org 0x2AED
    LDI16 RP0,0x000D ; dungeon_quest.c:3038      LDI16 RP0,0x000D
.org 0x2AF1
    LDI R1,0x00 ; dungeon_quest.c:3039      LDI R1,0
.org 0x2AF4
    PUSH16 RP0 ; dungeon_quest.c:3040      PUSH16 RP0
.org 0x2AF6
    LDI16 RP0,0x0005 ; dungeon_quest.c:3041      LDI16 RP0,0x0005
.org 0x2AFA
    LDI R1,0x00 ; dungeon_quest.c:3042      LDI R1,0
.org 0x2AFD
    PUSH16 RP0 ; dungeon_quest.c:3043      PUSH16 RP0
.org 0x2AFF
    LDI16 RP0,0x476E ; dungeon_quest.c:3044      LDI16 RP0,str_5
.org 0x2B03
    PUSH16 RP0 ; dungeon_quest.c:3045      PUSH16 RP0
.org 0x2B05
    CALL 0x1319 ; dungeon_quest.c:3046      CALL c_746578745F6174
.org 0x2B08
    ADJSP +6 ; dungeon_quest.c:3047      ADJSP +6
.org 0x2B0A
    LDI16 RP0,0x0007 ; dungeon_quest.c:3048      LDI16 RP0,0x0007
.org 0x2B0E
    LDI R1,0x00 ; dungeon_quest.c:3049      LDI R1,0
.org 0x2B11
    PUSH16 RP0 ; dungeon_quest.c:3050      PUSH16 RP0
.org 0x2B13
    LDI16 RP0,0x0009 ; dungeon_quest.c:3051      LDI16 RP0,0x0009
.org 0x2B17
    LDI R1,0x00 ; dungeon_quest.c:3052      LDI R1,0
.org 0x2B1A
    PUSH16 RP0 ; dungeon_quest.c:3053      PUSH16 RP0
.org 0x2B1C
    LDI16 RP0,0x477C ; dungeon_quest.c:3054      LDI16 RP0,str_6
.org 0x2B20
    PUSH16 RP0 ; dungeon_quest.c:3055      PUSH16 RP0
.org 0x2B22
    CALL 0x1319 ; dungeon_quest.c:3056      CALL c_746578745F6174
.org 0x2B25
    ADJSP +6 ; dungeon_quest.c:3057      ADJSP +6
.org 0x2B27
    LDI16 RP0,0x0005 ; dungeon_quest.c:3058      LDI16 RP0,0x0005
.org 0x2B2B
    LDI R1,0x00 ; dungeon_quest.c:3059      LDI R1,0
.org 0x2B2E
    PUSH16 RP0 ; dungeon_quest.c:3060      PUSH16 RP0
.org 0x2B30
    LDI16 RP0,0x000C ; dungeon_quest.c:3061      LDI16 RP0,0x000C
.org 0x2B34
    LDI R1,0x00 ; dungeon_quest.c:3062      LDI R1,0
.org 0x2B37
    PUSH16 RP0 ; dungeon_quest.c:3063      PUSH16 RP0
.org 0x2B39
    LDI16 RP0,0x4794 ; dungeon_quest.c:3064      LDI16 RP0,str_7
.org 0x2B3D
    PUSH16 RP0 ; dungeon_quest.c:3065      PUSH16 RP0
.org 0x2B3F
    CALL 0x1319 ; dungeon_quest.c:3066      CALL c_746578745F6174
.org 0x2B42
    ADJSP +6 ; dungeon_quest.c:3067      ADJSP +6
.org 0x2B44
    LDI16 RP0,0x0005 ; dungeon_quest.c:3068      LDI16 RP0,0x0005
.org 0x2B48
    LDI R1,0x00 ; dungeon_quest.c:3069      LDI R1,0
.org 0x2B4B
    PUSH16 RP0 ; dungeon_quest.c:3070      PUSH16 RP0
.org 0x2B4D
    LDI16 RP0,0x000E ; dungeon_quest.c:3071      LDI16 RP0,0x000E
.org 0x2B51
    LDI R1,0x00 ; dungeon_quest.c:3072      LDI R1,0
.org 0x2B54
    PUSH16 RP0 ; dungeon_quest.c:3073      PUSH16 RP0
.org 0x2B56
    LDI16 RP0,0x47AF ; dungeon_quest.c:3074      LDI16 RP0,str_8
.org 0x2B5A
    PUSH16 RP0 ; dungeon_quest.c:3075      PUSH16 RP0
.org 0x2B5C
    CALL 0x1319 ; dungeon_quest.c:3076      CALL c_746578745F6174
.org 0x2B5F
    ADJSP +6 ; dungeon_quest.c:3077      ADJSP +6
.org 0x2B61
    LDI16 RP0,0x0005 ; dungeon_quest.c:3078      LDI16 RP0,0x0005
.org 0x2B65
    LDI R1,0x00 ; dungeon_quest.c:3079      LDI R1,0
.org 0x2B68
    PUSH16 RP0 ; dungeon_quest.c:3080      PUSH16 RP0
.org 0x2B6A
    LDI16 RP0,0x0010 ; dungeon_quest.c:3081      LDI16 RP0,0x0010
.org 0x2B6E
    LDI R1,0x00 ; dungeon_quest.c:3082      LDI R1,0
.org 0x2B71
    PUSH16 RP0 ; dungeon_quest.c:3083      PUSH16 RP0
.org 0x2B73
    LDI16 RP0,0x47CA ; dungeon_quest.c:3084      LDI16 RP0,str_9
.org 0x2B77
    PUSH16 RP0 ; dungeon_quest.c:3085      PUSH16 RP0
.org 0x2B79
    CALL 0x1319 ; dungeon_quest.c:3086      CALL c_746578745F6174
.org 0x2B7C
    ADJSP +6 ; dungeon_quest.c:3087      ADJSP +6
.org 0x2B7E
    LDI16 RP0,0x0009 ; dungeon_quest.c:3088      LDI16 RP0,0x0009
.org 0x2B82
    LDI R1,0x00 ; dungeon_quest.c:3089      LDI R1,0
.org 0x2B85
    PUSH16 RP0 ; dungeon_quest.c:3090      PUSH16 RP0
.org 0x2B87
    LDI16 RP0,0x0014 ; dungeon_quest.c:3091      LDI16 RP0,0x0014
.org 0x2B8B
    LDI R1,0x00 ; dungeon_quest.c:3092      LDI R1,0
.org 0x2B8E
    PUSH16 RP0 ; dungeon_quest.c:3093      PUSH16 RP0
.org 0x2B90
    LDI16 RP0,0x47E3 ; dungeon_quest.c:3094      LDI16 RP0,str_10
.org 0x2B94
    PUSH16 RP0 ; dungeon_quest.c:3095      PUSH16 RP0
.org 0x2B96
    CALL 0x1319 ; dungeon_quest.c:3096      CALL c_746578745F6174
.org 0x2B99
    ADJSP +6 ; dungeon_quest.c:3097      ADJSP +6
.org 0x2B9B
    JMP 0x2C45 ; dungeon_quest.c:3099      JMP L_287
.org 0x2B9E
    LDXI R0,[RP3+0] ; dungeon_quest.c:3101      LDXI R0,[RP3+0]
.org 0x2BA1
    LDI R1,0x00 ; dungeon_quest.c:3102      LDI R1,0
.org 0x2BA4
    LDI16 RP1,0x0002 ; dungeon_quest.c:3103      LDI16 RP1,0x0002
.org 0x2BA8
    CMP16 RP0,RP1 ; dungeon_quest.c:3104      CMP16 RP0,RP1
.org 0x2BAA
    BNE +31 ; dungeon_quest.c:3105      BNE L_290
.org 0x2BAC
    LDI16 RP0,0x0009 ; dungeon_quest.c:3107      LDI16 RP0,0x0009
.org 0x2BB0
    LDI R1,0x00 ; dungeon_quest.c:3108      LDI R1,0
.org 0x2BB3
    PUSH16 RP0 ; dungeon_quest.c:3109      PUSH16 RP0
.org 0x2BB5
    LDI16 RP0,0x0008 ; dungeon_quest.c:3110      LDI16 RP0,0x0008
.org 0x2BB9
    LDI R1,0x00 ; dungeon_quest.c:3111      LDI R1,0
.org 0x2BBC
    PUSH16 RP0 ; dungeon_quest.c:3112      PUSH16 RP0
.org 0x2BBE
    LDI16 RP0,0x47F8 ; dungeon_quest.c:3113      LDI16 RP0,str_11
.org 0x2BC2
    PUSH16 RP0 ; dungeon_quest.c:3114      PUSH16 RP0
.org 0x2BC4
    CALL 0x1319 ; dungeon_quest.c:3115      CALL c_746578745F6174
.org 0x2BC7
    ADJSP +6 ; dungeon_quest.c:3116      ADJSP +6
.org 0x2BC9
    JR +29 ; dungeon_quest.c:3117      JR L_291
.org 0x2BCB
    LDI16 RP0,0x000C ; dungeon_quest.c:3119      LDI16 RP0,0x000C
.org 0x2BCF
    LDI R1,0x00 ; dungeon_quest.c:3120      LDI R1,0
.org 0x2BD2
    PUSH16 RP0 ; dungeon_quest.c:3121      PUSH16 RP0
.org 0x2BD4
    LDI16 RP0,0x0008 ; dungeon_quest.c:3122      LDI16 RP0,0x0008
.org 0x2BD8
    LDI R1,0x00 ; dungeon_quest.c:3123      LDI R1,0
.org 0x2BDB
    PUSH16 RP0 ; dungeon_quest.c:3124      PUSH16 RP0
.org 0x2BDD
    LDI16 RP0,0x4811 ; dungeon_quest.c:3125      LDI16 RP0,str_12
.org 0x2BE1
    PUSH16 RP0 ; dungeon_quest.c:3126      PUSH16 RP0
.org 0x2BE3
    CALL 0x1319 ; dungeon_quest.c:3127      CALL c_746578745F6174
.org 0x2BE6
    ADJSP +6 ; dungeon_quest.c:3128      ADJSP +6
.org 0x2BE8
    LDI16 RP0,0x000C ; dungeon_quest.c:3130      LDI16 RP0,0x000C
.org 0x2BEC
    LDI R1,0x00 ; dungeon_quest.c:3131      LDI R1,0
.org 0x2BEF
    PUSH16 RP0 ; dungeon_quest.c:3132      PUSH16 RP0
.org 0x2BF1
    LDI16 RP0,0x000C ; dungeon_quest.c:3133      LDI16 RP0,0x000C
.org 0x2BF5
    LDI R1,0x00 ; dungeon_quest.c:3134      LDI R1,0
.org 0x2BF8
    PUSH16 RP0 ; dungeon_quest.c:3135      PUSH16 RP0
.org 0x2BFA
    LDI16 RP0,0x4822 ; dungeon_quest.c:3136      LDI16 RP0,str_13
.org 0x2BFE
    PUSH16 RP0 ; dungeon_quest.c:3137      PUSH16 RP0
.org 0x2C00
    CALL 0x1319 ; dungeon_quest.c:3138      CALL c_746578745F6174
.org 0x2C03
    ADJSP +6 ; dungeon_quest.c:3139      ADJSP +6
.org 0x2C05
    LDI16 RP0,0x0018 ; dungeon_quest.c:3140      LDI16 RP0,0x0018
.org 0x2C09
    LDI R1,0x00 ; dungeon_quest.c:3141      LDI R1,0
.org 0x2C0C
    PUSH16 RP0 ; dungeon_quest.c:3142      PUSH16 RP0
.org 0x2C0E
    LDI16 RP0,0x000C ; dungeon_quest.c:3143      LDI16 RP0,0x000C
.org 0x2C12
    LDI R1,0x00 ; dungeon_quest.c:3144      LDI R1,0
.org 0x2C15
    PUSH16 RP0 ; dungeon_quest.c:3145      PUSH16 RP0
.org 0x2C17
    LD R0,[0x8F25] ; dungeon_quest.c:3146      LD R0,[c_67656D73]
.org 0x2C1B
    LDI R1,0x00 ; dungeon_quest.c:3147      LDI R1,0
.org 0x2C1E
    LDI R1,0x00 ; dungeon_quest.c:3148      LDI R1,0
.org 0x2C21
    PUSH16 RP0 ; dungeon_quest.c:3149      PUSH16 RP0
.org 0x2C23
    CALL 0x13B2 ; dungeon_quest.c:3150      CALL c_6E756D626572
.org 0x2C26
    ADJSP +6 ; dungeon_quest.c:3151      ADJSP +6
.org 0x2C28
    LDI16 RP0,0x0009 ; dungeon_quest.c:3152      LDI16 RP0,0x0009
.org 0x2C2C
    LDI R1,0x00 ; dungeon_quest.c:3153      LDI R1,0
.org 0x2C2F
    PUSH16 RP0 ; dungeon_quest.c:3154      PUSH16 RP0
.org 0x2C31
    LDI16 RP0,0x0012 ; dungeon_quest.c:3155      LDI16 RP0,0x0012
.org 0x2C35
    LDI R1,0x00 ; dungeon_quest.c:3156      LDI R1,0
.org 0x2C38
    PUSH16 RP0 ; dungeon_quest.c:3157      PUSH16 RP0
.org 0x2C3A
    LDI16 RP0,0x482D ; dungeon_quest.c:3158      LDI16 RP0,str_14
.org 0x2C3E
    PUSH16 RP0 ; dungeon_quest.c:3159      PUSH16 RP0
.org 0x2C40
    CALL 0x1319 ; dungeon_quest.c:3160      CALL c_746578745F6174
.org 0x2C43
    ADJSP +6 ; dungeon_quest.c:3161      ADJSP +6
.org 0x2C45
    LDI16 RP0,0xF100 ; dungeon_quest.c:3164      LDI16 RP0,0xF100
.org 0x2C49
    PUSH16 RP0 ; dungeon_quest.c:3165      PUSH16 RP0
.org 0x2C4B
    LDI16 RP0,0x0005 ; dungeon_quest.c:3166      LDI16 RP0,0x0005
.org 0x2C4F
    LDI R1,0x00 ; dungeon_quest.c:3167      LDI R1,0
.org 0x2C52
    POP16 RP1 ; dungeon_quest.c:3168      POP16 RP1
.org 0x2C54
    STX [RP1],R0 ; dungeon_quest.c:3169      STX [RP1],R0
.org 0x2C56
    LDI16 RP0,0x0000 ; dungeon_quest.c:3171      LDI16 RP0,0
.org 0x2C5A
    LDI16 RP1,0x000C ; dungeon_quest.c:3173      LDI16 RP1,12
.org 0x2C5E
    ADD16 RP3,RP1 ; dungeon_quest.c:3174      ADD16 RP3,RP1
.org 0x2C60
    RET ; dungeon_quest.c:3175      RET
.org 0x2C61
    LDI16 RP1,0x0008 ; dungeon_quest.c:3179      LDI16 RP1,8
.org 0x2C65
    SUB16 RP3,RP1 ; dungeon_quest.c:3180      SUB16 RP3,RP1
.org 0x2C67
    LDI16 RP1,0xA000 ; dungeon_quest.c:3181      LDI16 RP1,0xA000
.org 0x2C6B
    CMP16 RP3,RP1 ; dungeon_quest.c:3182      CMP16 RP3,RP1
.org 0x2C6D
    BHS +3 ; dungeon_quest.c:3183      BHS +3
.org 0x2C6F
    JMP 0x46CB ; dungeon_quest.c:3184      JMP __frame_fault
.org 0x2C72
    LDS16 RP0,[SP+4] ; dungeon_quest.c:3185      LDS16 RP0,[SP+4]
.org 0x2C75
    STXI [RP3+0],R0 ; dungeon_quest.c:3186      STXI [RP3+0],R0
.org 0x2C78
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3187      LDS16 RP0,[SP+2]
.org 0x2C7B
    STXI [RP3+1],R0 ; dungeon_quest.c:3188      STXI [RP3+1],R0
.org 0x2C7E
    LDI16 RP0,0x0000 ; dungeon_quest.c:3191      LDI16 RP0,0x0000
.org 0x2C82
    LDI R1,0x00 ; dungeon_quest.c:3192      LDI R1,0
.org 0x2C85
    STXI [RP3+2],R0 ; dungeon_quest.c:3193      STXI [RP3+2],R0
.org 0x2C88
    LDXI R0,[RP3+2] ; dungeon_quest.c:3195      LDXI R0,[RP3+2]
.org 0x2C8B
    LDI R1,0x00 ; dungeon_quest.c:3196      LDI R1,0
.org 0x2C8E
    LDI16 RP1,0x0007 ; dungeon_quest.c:3197      LDI16 RP1,0x0007
.org 0x2C92
    CMP16 RP0,RP1 ; dungeon_quest.c:3198      CMP16 RP0,RP1
.org 0x2C94
    BLT +3 ; dungeon_quest.c:3199      BLT +3
.org 0x2C96
    JMP 0x2D38 ; dungeon_quest.c:3200      JMP L_299
.org 0x2C99
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3201      LDI16 RP0,c_6568
.org 0x2C9D
    LDXI R2,[RP3+2] ; dungeon_quest.c:3202      LDXI R2,[RP3+2]
.org 0x2CA0
    LDI R3,0x00 ; dungeon_quest.c:3203      LDI R3,0
.org 0x2CA3
    ADD16 RP0,RP1 ; dungeon_quest.c:3204      ADD16 RP0,RP1
.org 0x2CA5
    LDX R0,[RP0] ; dungeon_quest.c:3205      LDX R0,[RP0]
.org 0x2CA7
    LDI R1,0x00 ; dungeon_quest.c:3206      LDI R1,0
.org 0x2CAA
    OR R0,R1 ; dungeon_quest.c:3207      OR R0,R1
.org 0x2CAC
    BEQ +47 ; dungeon_quest.c:3208      BEQ L_304
.org 0x2CAE
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3210      LDI16 RP0,c_6578
.org 0x2CB2
    LDXI R2,[RP3+2] ; dungeon_quest.c:3211      LDXI R2,[RP3+2]
.org 0x2CB5
    LDI R3,0x00 ; dungeon_quest.c:3212      LDI R3,0
.org 0x2CB8
    ADD16 RP0,RP1 ; dungeon_quest.c:3213      ADD16 RP0,RP1
.org 0x2CBA
    LDX R0,[RP0] ; dungeon_quest.c:3214      LDX R0,[RP0]
.org 0x2CBC
    LDI R1,0x00 ; dungeon_quest.c:3215      LDI R1,0
.org 0x2CBF
    LDXI R2,[RP3+0] ; dungeon_quest.c:3216      LDXI R2,[RP3+0]
.org 0x2CC2
    LDI R3,0x00 ; dungeon_quest.c:3217      LDI R3,0
.org 0x2CC5
    CMP16 RP0,RP1 ; dungeon_quest.c:3218      CMP16 RP0,RP1
.org 0x2CC7
    LDI16 RP0,0x0001 ; dungeon_quest.c:3219      LDI16 RP0,1
.org 0x2CCB
    BEQ +4 ; dungeon_quest.c:3220      BEQ +4
.org 0x2CCD
    LDI16 RP0,0x0000 ; dungeon_quest.c:3221      LDI16 RP0,0
.org 0x2CD1
    OR R0,R1 ; dungeon_quest.c:3222      OR R0,R1
.org 0x2CD3
    LDI16 RP0,0x0000 ; dungeon_quest.c:3223      LDI16 RP0,0
.org 0x2CD7
    BEQ +2 ; dungeon_quest.c:3224      BEQ +2
.org 0x2CD9
    INC16 RP0 ; dungeon_quest.c:3225      INC16 RP0
.org 0x2CDB
    JR +4 ; dungeon_quest.c:3226      JR L_305
.org 0x2CDD
    LDI16 RP0,0x0000 ; dungeon_quest.c:3228      LDI16 RP0,0
.org 0x2CE1
    OR R0,R1 ; dungeon_quest.c:3230      OR R0,R1
.org 0x2CE3
    BEQ +47 ; dungeon_quest.c:3231      BEQ L_302
.org 0x2CE5
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3233      LDI16 RP0,c_6579
.org 0x2CE9
    LDXI R2,[RP3+2] ; dungeon_quest.c:3234      LDXI R2,[RP3+2]
.org 0x2CEC
    LDI R3,0x00 ; dungeon_quest.c:3235      LDI R3,0
.org 0x2CEF
    ADD16 RP0,RP1 ; dungeon_quest.c:3236      ADD16 RP0,RP1
.org 0x2CF1
    LDX R0,[RP0] ; dungeon_quest.c:3237      LDX R0,[RP0]
.org 0x2CF3
    LDI R1,0x00 ; dungeon_quest.c:3238      LDI R1,0
.org 0x2CF6
    LDXI R2,[RP3+1] ; dungeon_quest.c:3239      LDXI R2,[RP3+1]
.org 0x2CF9
    LDI R3,0x00 ; dungeon_quest.c:3240      LDI R3,0
.org 0x2CFC
    CMP16 RP0,RP1 ; dungeon_quest.c:3241      CMP16 RP0,RP1
.org 0x2CFE
    LDI16 RP0,0x0001 ; dungeon_quest.c:3242      LDI16 RP0,1
.org 0x2D02
    BEQ +4 ; dungeon_quest.c:3243      BEQ +4
.org 0x2D04
    LDI16 RP0,0x0000 ; dungeon_quest.c:3244      LDI16 RP0,0
.org 0x2D08
    OR R0,R1 ; dungeon_quest.c:3245      OR R0,R1
.org 0x2D0A
    LDI16 RP0,0x0000 ; dungeon_quest.c:3246      LDI16 RP0,0
.org 0x2D0E
    BEQ +2 ; dungeon_quest.c:3247      BEQ +2
.org 0x2D10
    INC16 RP0 ; dungeon_quest.c:3248      INC16 RP0
.org 0x2D12
    JR +4 ; dungeon_quest.c:3249      JR L_303
.org 0x2D14
    LDI16 RP0,0x0000 ; dungeon_quest.c:3251      LDI16 RP0,0
.org 0x2D18
    OR R0,R1 ; dungeon_quest.c:3253      OR R0,R1
.org 0x2D1A
    BEQ +11 ; dungeon_quest.c:3254      BEQ L_300
.org 0x2D1C
    LDXI R0,[RP3+2] ; dungeon_quest.c:3256      LDXI R0,[RP3+2]
.org 0x2D1F
    LDI R1,0x00 ; dungeon_quest.c:3257      LDI R1,0
.org 0x2D22
    LDI R1,0x00 ; dungeon_quest.c:3258      LDI R1,0
.org 0x2D25
    JR +30 ; dungeon_quest.c:3259      JR L_292
.org 0x2D27
    LDXI R0,[RP3+2] ; dungeon_quest.c:3262      LDXI R0,[RP3+2]
.org 0x2D2A
    LDI R1,0x00 ; dungeon_quest.c:3263      LDI R1,0
.org 0x2D2D
    INC16 RP0 ; dungeon_quest.c:3264      INC16 RP0
.org 0x2D2F
    LDI R1,0x00 ; dungeon_quest.c:3265      LDI R1,0
.org 0x2D32
    STXI [RP3+2],R0 ; dungeon_quest.c:3266      STXI [RP3+2],R0
.org 0x2D35
    JMP 0x2C88 ; dungeon_quest.c:3267      JMP L_297
.org 0x2D38
    LDI16 RP0,0x00FF ; dungeon_quest.c:3270      LDI16 RP0,0x00FF
.org 0x2D3C
    LDI R1,0x00 ; dungeon_quest.c:3271      LDI R1,0
.org 0x2D3F
    JR +4 ; dungeon_quest.c:3272      JR L_292
.org 0x2D41
    LDI16 RP0,0x0000 ; dungeon_quest.c:3274      LDI16 RP0,0
.org 0x2D45
    LDI16 RP1,0x0008 ; dungeon_quest.c:3276      LDI16 RP1,8
.org 0x2D49
    ADD16 RP3,RP1 ; dungeon_quest.c:3277      ADD16 RP3,RP1
.org 0x2D4B
    RET ; dungeon_quest.c:3278      RET
.org 0x2D4C
    LDI16 RP1,0x0008 ; dungeon_quest.c:3282      LDI16 RP1,8
.org 0x2D50
    SUB16 RP3,RP1 ; dungeon_quest.c:3283      SUB16 RP3,RP1
.org 0x2D52
    LDI16 RP1,0xA000 ; dungeon_quest.c:3284      LDI16 RP1,0xA000
.org 0x2D56
    CMP16 RP3,RP1 ; dungeon_quest.c:3285      CMP16 RP3,RP1
.org 0x2D58
    BHS +3 ; dungeon_quest.c:3286      BHS +3
.org 0x2D5A
    JMP 0x46CB ; dungeon_quest.c:3287      JMP __frame_fault
.org 0x2D5D
    LD R0,[0x8F58] ; dungeon_quest.c:3289      LD R0,[c_696E76756C]
.org 0x2D61
    LDI R1,0x00 ; dungeon_quest.c:3290      LDI R1,0
.org 0x2D64
    OR R0,R1 ; dungeon_quest.c:3291      OR R0,R1
.org 0x2D66
    BEQ +6 ; dungeon_quest.c:3292      BEQ L_309
.org 0x2D68
    LDI16 RP0,0x0000 ; dungeon_quest.c:3294      LDI16 RP0,0
.org 0x2D6C
    JR +96 ; dungeon_quest.c:3295      JR L_306
.org 0x2D6E
    LDI16 RP0,0x002D ; dungeon_quest.c:3297      LDI16 RP0,0x002D
.org 0x2D72
    LDI R1,0x00 ; dungeon_quest.c:3298      LDI R1,0
.org 0x2D75
    ST [0x8F58],R0 ; dungeon_quest.c:3299      ST [c_696E76756C+0],R0
.org 0x2D79
    LD R0,[0x8F24] ; dungeon_quest.c:3300      LD R0,[c_6870]
.org 0x2D7D
    LDI R1,0x00 ; dungeon_quest.c:3301      LDI R1,0
.org 0x2D80
    OR R0,R1 ; dungeon_quest.c:3302      OR R0,R1
.org 0x2D82
    BEQ +16 ; dungeon_quest.c:3303      BEQ L_311
.org 0x2D84
    LD R0,[0x8F24] ; dungeon_quest.c:3305      LD R0,[c_6870]
.org 0x2D88
    LDI R1,0x00 ; dungeon_quest.c:3306      LDI R1,0
.org 0x2D8B
    DEC16 RP0 ; dungeon_quest.c:3307      DEC16 RP0
.org 0x2D8D
    LDI R1,0x00 ; dungeon_quest.c:3308      LDI R1,0
.org 0x2D90
    ST [0x8F24],R0 ; dungeon_quest.c:3309      ST [c_6870+0],R0
.org 0x2D94
    LDI16 RP0,0x0001 ; dungeon_quest.c:3311      LDI16 RP0,0x0001
.org 0x2D98
    LDI R1,0x00 ; dungeon_quest.c:3312      LDI R1,0
.org 0x2D9B
    PUSH16 RP0 ; dungeon_quest.c:3313      PUSH16 RP0
.org 0x2D9D
    CALL 0x1DF5 ; dungeon_quest.c:3314      CALL c_656666656374
.org 0x2DA0
    ADJSP +2 ; dungeon_quest.c:3315      ADJSP +2
.org 0x2DA2
    LD R0,[0x8F24] ; dungeon_quest.c:3316      LD R0,[c_6870]
.org 0x2DA6
    LDI R1,0x00 ; dungeon_quest.c:3317      LDI R1,0
.org 0x2DA9
    OR R0,R1 ; dungeon_quest.c:3318      OR R0,R1
.org 0x2DAB
    LDI16 RP0,0x0000 ; dungeon_quest.c:3319      LDI16 RP0,0
.org 0x2DAF
    BNE +2 ; dungeon_quest.c:3320      BNE +2
.org 0x2DB1
    INC16 RP0 ; dungeon_quest.c:3321      INC16 RP0
.org 0x2DB3
    OR R0,R1 ; dungeon_quest.c:3322      OR R0,R1
.org 0x2DB5
    BEQ +16 ; dungeon_quest.c:3323      BEQ L_313
.org 0x2DB7
    LDI16 RP0,0x0003 ; dungeon_quest.c:3325      LDI16 RP0,0x0003
.org 0x2DBB
    LDI R1,0x00 ; dungeon_quest.c:3326      LDI R1,0
.org 0x2DBE
    PUSH16 RP0 ; dungeon_quest.c:3327      PUSH16 RP0
.org 0x2DC0
    CALL 0x2AAB ; dungeon_quest.c:3328      CALL c_73637265656E
.org 0x2DC3
    ADJSP +2 ; dungeon_quest.c:3329      ADJSP +2
.org 0x2DC5
    JR +3 ; dungeon_quest.c:3330      JR L_314
.org 0x2DC7
    CALL 0x298A ; dungeon_quest.c:3332      CALL c_687564
.org 0x2DCA
    LDI16 RP0,0x0000 ; dungeon_quest.c:3335      LDI16 RP0,0
.org 0x2DCE
    LDI16 RP1,0x0008 ; dungeon_quest.c:3337      LDI16 RP1,8
.org 0x2DD2
    ADD16 RP3,RP1 ; dungeon_quest.c:3338      ADD16 RP3,RP1
.org 0x2DD4
    RET ; dungeon_quest.c:3339      RET
.org 0x2DD5
    LDI16 RP1,0x000C ; dungeon_quest.c:3343      LDI16 RP1,12
.org 0x2DD9
    SUB16 RP3,RP1 ; dungeon_quest.c:3344      SUB16 RP3,RP1
.org 0x2DDB
    LDI16 RP1,0xA000 ; dungeon_quest.c:3345      LDI16 RP1,0xA000
.org 0x2DDF
    CMP16 RP3,RP1 ; dungeon_quest.c:3346      CMP16 RP3,RP1
.org 0x2DE1
    BHS +3 ; dungeon_quest.c:3347      BHS +3
.org 0x2DE3
    JMP 0x46CB ; dungeon_quest.c:3348      JMP __frame_fault
.org 0x2DE6
    LDS16 RP0,[SP+4] ; dungeon_quest.c:3349      LDS16 RP0,[SP+4]
.org 0x2DE9
    STXI [RP3+0],R0 ; dungeon_quest.c:3350      STXI [RP3+0],R0
.org 0x2DEC
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3351      LDS16 RP0,[SP+2]
.org 0x2DEF
    STXI [RP3+1],R0 ; dungeon_quest.c:3352      STXI [RP3+1],R0
.org 0x2DF2
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3359      LDI16 RP0,c_6578
.org 0x2DF6
    LDXI R2,[RP3+0] ; dungeon_quest.c:3360      LDXI R2,[RP3+0]
.org 0x2DF9
    LDI R3,0x00 ; dungeon_quest.c:3361      LDI R3,0
.org 0x2DFC
    ADD16 RP0,RP1 ; dungeon_quest.c:3362      ADD16 RP0,RP1
.org 0x2DFE
    LDX R0,[RP0] ; dungeon_quest.c:3363      LDX R0,[RP0]
.org 0x2E00
    LDI R1,0x00 ; dungeon_quest.c:3364      LDI R1,0
.org 0x2E03
    LDI R1,0x00 ; dungeon_quest.c:3365      LDI R1,0
.org 0x2E06
    STXI [RP3+4],R0 ; dungeon_quest.c:3366      STXI [RP3+4],R0
.org 0x2E09
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3367      LDI16 RP0,c_6579
.org 0x2E0D
    LDXI R2,[RP3+0] ; dungeon_quest.c:3368      LDXI R2,[RP3+0]
.org 0x2E10
    LDI R3,0x00 ; dungeon_quest.c:3369      LDI R3,0
.org 0x2E13
    ADD16 RP0,RP1 ; dungeon_quest.c:3370      ADD16 RP0,RP1
.org 0x2E15
    LDX R0,[RP0] ; dungeon_quest.c:3371      LDX R0,[RP0]
.org 0x2E17
    LDI R1,0x00 ; dungeon_quest.c:3372      LDI R1,0
.org 0x2E1A
    LDI R1,0x00 ; dungeon_quest.c:3373      LDI R1,0
.org 0x2E1D
    STXI [RP3+5],R0 ; dungeon_quest.c:3374      STXI [RP3+5],R0
.org 0x2E20
    LDXI R0,[RP3+4] ; dungeon_quest.c:3375      LDXI R0,[RP3+4]
.org 0x2E23
    LDI R1,0x00 ; dungeon_quest.c:3376      LDI R1,0
.org 0x2E26
    LDI R1,0x00 ; dungeon_quest.c:3377      LDI R1,0
.org 0x2E29
    STXI [RP3+2],R0 ; dungeon_quest.c:3378      STXI [RP3+2],R0
.org 0x2E2C
    LDXI R0,[RP3+5] ; dungeon_quest.c:3379      LDXI R0,[RP3+5]
.org 0x2E2F
    LDI R1,0x00 ; dungeon_quest.c:3380      LDI R1,0
.org 0x2E32
    LDI R1,0x00 ; dungeon_quest.c:3381      LDI R1,0
.org 0x2E35
    STXI [RP3+3],R0 ; dungeon_quest.c:3382      STXI [RP3+3],R0
.org 0x2E38
    LDXI R0,[RP3+1] ; dungeon_quest.c:3384      LDXI R0,[RP3+1]
.org 0x2E3B
    LDI R1,0x00 ; dungeon_quest.c:3385      LDI R1,0
.org 0x2E3E
    LDI16 RP1,0x0010 ; dungeon_quest.c:3386      LDI16 RP1,0x0010
.org 0x2E42
    CMP16 RP0,RP1 ; dungeon_quest.c:3387      CMP16 RP0,RP1
.org 0x2E44
    BNE +16 ; dungeon_quest.c:3388      BNE L_322
.org 0x2E46
    LDXI R0,[RP3+3] ; dungeon_quest.c:3390      LDXI R0,[RP3+3]
.org 0x2E49
    LDI R1,0x00 ; dungeon_quest.c:3391      LDI R1,0
.org 0x2E4C
    DEC16 RP0 ; dungeon_quest.c:3392      DEC16 RP0
.org 0x2E4E
    LDI R1,0x00 ; dungeon_quest.c:3393      LDI R1,0
.org 0x2E51
    STXI [RP3+3],R0 ; dungeon_quest.c:3394      STXI [RP3+3],R0
.org 0x2E54
    JR +74 ; dungeon_quest.c:3395      JR L_323
.org 0x2E56
    LDXI R0,[RP3+1] ; dungeon_quest.c:3397      LDXI R0,[RP3+1]
.org 0x2E59
    LDI R1,0x00 ; dungeon_quest.c:3398      LDI R1,0
.org 0x2E5C
    LDI16 RP1,0x0020 ; dungeon_quest.c:3399      LDI16 RP1,0x0020
.org 0x2E60
    CMP16 RP0,RP1 ; dungeon_quest.c:3400      CMP16 RP0,RP1
.org 0x2E62
    BNE +16 ; dungeon_quest.c:3401      BNE L_324
.org 0x2E64
    LDXI R0,[RP3+3] ; dungeon_quest.c:3403      LDXI R0,[RP3+3]
.org 0x2E67
    LDI R1,0x00 ; dungeon_quest.c:3404      LDI R1,0
.org 0x2E6A
    INC16 RP0 ; dungeon_quest.c:3405      INC16 RP0
.org 0x2E6C
    LDI R1,0x00 ; dungeon_quest.c:3406      LDI R1,0
.org 0x2E6F
    STXI [RP3+3],R0 ; dungeon_quest.c:3407      STXI [RP3+3],R0
.org 0x2E72
    JR +44 ; dungeon_quest.c:3408      JR L_325
.org 0x2E74
    LDXI R0,[RP3+1] ; dungeon_quest.c:3410      LDXI R0,[RP3+1]
.org 0x2E77
    LDI R1,0x00 ; dungeon_quest.c:3411      LDI R1,0
.org 0x2E7A
    LDI16 RP1,0x0040 ; dungeon_quest.c:3412      LDI16 RP1,0x0040
.org 0x2E7E
    CMP16 RP0,RP1 ; dungeon_quest.c:3413      CMP16 RP0,RP1
.org 0x2E80
    BNE +16 ; dungeon_quest.c:3414      BNE L_326
.org 0x2E82
    LDXI R0,[RP3+2] ; dungeon_quest.c:3416      LDXI R0,[RP3+2]
.org 0x2E85
    LDI R1,0x00 ; dungeon_quest.c:3417      LDI R1,0
.org 0x2E88
    DEC16 RP0 ; dungeon_quest.c:3418      DEC16 RP0
.org 0x2E8A
    LDI R1,0x00 ; dungeon_quest.c:3419      LDI R1,0
.org 0x2E8D
    STXI [RP3+2],R0 ; dungeon_quest.c:3420      STXI [RP3+2],R0
.org 0x2E90
    JR +14 ; dungeon_quest.c:3421      JR L_327
.org 0x2E92
    LDXI R0,[RP3+2] ; dungeon_quest.c:3423      LDXI R0,[RP3+2]
.org 0x2E95
    LDI R1,0x00 ; dungeon_quest.c:3424      LDI R1,0
.org 0x2E98
    INC16 RP0 ; dungeon_quest.c:3425      INC16 RP0
.org 0x2E9A
    LDI R1,0x00 ; dungeon_quest.c:3426      LDI R1,0
.org 0x2E9D
    STXI [RP3+2],R0 ; dungeon_quest.c:3427      STXI [RP3+2],R0
.org 0x2EA0
    LDXI R0,[RP3+2] ; dungeon_quest.c:3432      LDXI R0,[RP3+2]
.org 0x2EA3
    LDI R1,0x00 ; dungeon_quest.c:3433      LDI R1,0
.org 0x2EA6
    LD R2,[0x8F28] ; dungeon_quest.c:3434      LD R2,[c_7078]
.org 0x2EAA
    LDI R3,0x00 ; dungeon_quest.c:3435      LDI R3,0
.org 0x2EAD
    CMP16 RP0,RP1 ; dungeon_quest.c:3436      CMP16 RP0,RP1
.org 0x2EAF
    BNE +37 ; dungeon_quest.c:3437      BNE L_330
.org 0x2EB1
    LDXI R0,[RP3+3] ; dungeon_quest.c:3439      LDXI R0,[RP3+3]
.org 0x2EB4
    LDI R1,0x00 ; dungeon_quest.c:3440      LDI R1,0
.org 0x2EB7
    LD R2,[0x8F29] ; dungeon_quest.c:3441      LD R2,[c_7079]
.org 0x2EBB
    LDI R3,0x00 ; dungeon_quest.c:3442      LDI R3,0
.org 0x2EBE
    CMP16 RP0,RP1 ; dungeon_quest.c:3443      CMP16 RP0,RP1
.org 0x2EC0
    LDI16 RP0,0x0001 ; dungeon_quest.c:3444      LDI16 RP0,1
.org 0x2EC4
    BEQ +4 ; dungeon_quest.c:3445      BEQ +4
.org 0x2EC6
    LDI16 RP0,0x0000 ; dungeon_quest.c:3446      LDI16 RP0,0
.org 0x2ECA
    OR R0,R1 ; dungeon_quest.c:3447      OR R0,R1
.org 0x2ECC
    LDI16 RP0,0x0000 ; dungeon_quest.c:3448      LDI16 RP0,0
.org 0x2ED0
    BEQ +2 ; dungeon_quest.c:3449      BEQ +2
.org 0x2ED2
    INC16 RP0 ; dungeon_quest.c:3450      INC16 RP0
.org 0x2ED4
    JR +4 ; dungeon_quest.c:3451      JR L_331
.org 0x2ED6
    LDI16 RP0,0x0000 ; dungeon_quest.c:3453      LDI16 RP0,0
.org 0x2EDA
    OR R0,R1 ; dungeon_quest.c:3455      OR R0,R1
.org 0x2EDC
    BEQ +13 ; dungeon_quest.c:3456      BEQ L_328
.org 0x2EDE
    CALL 0x2D4C ; dungeon_quest.c:3458      CALL c_68757274
.org 0x2EE1
    LDI16 RP0,0x0001 ; dungeon_quest.c:3459      LDI16 RP0,0x0001
.org 0x2EE5
    LDI R1,0x00 ; dungeon_quest.c:3460      LDI R1,0
.org 0x2EE8
    JMP 0x2FE0 ; dungeon_quest.c:3461      JMP L_315
.org 0x2EEB
    LDI16 RP0,0x8BFE ; dungeon_quest.c:3465      LDI16 RP0,c_776F726C64
.org 0x2EEF
    PUSH16 RP0 ; dungeon_quest.c:3466      PUSH16 RP0
.org 0x2EF1
    LDXI R0,[RP3+2] ; dungeon_quest.c:3467      LDXI R0,[RP3+2]
.org 0x2EF4
    LDI R1,0x00 ; dungeon_quest.c:3468      LDI R1,0
.org 0x2EF7
    LDI R1,0x00 ; dungeon_quest.c:3469      LDI R1,0
.org 0x2EFA
    PUSH16 RP0 ; dungeon_quest.c:3470      PUSH16 RP0
.org 0x2EFC
    LDXI R0,[RP3+3] ; dungeon_quest.c:3471      LDXI R0,[RP3+3]
.org 0x2EFF
    LDI R1,0x00 ; dungeon_quest.c:3472      LDI R1,0
.org 0x2F02
    LDI R1,0x00 ; dungeon_quest.c:3473      LDI R1,0
.org 0x2F05
    PUSH16 RP0 ; dungeon_quest.c:3474      PUSH16 RP0
.org 0x2F07
    CALL 0x14E2 ; dungeon_quest.c:3475      CALL c_706F73
.org 0x2F0A
    ADJSP +4 ; dungeon_quest.c:3476      ADJSP +4
.org 0x2F0C
    MOV16 RP1,RP0 ; dungeon_quest.c:3477      MOV16 RP1,RP0
.org 0x2F0E
    POP16 RP0 ; dungeon_quest.c:3478      POP16 RP0
.org 0x2F10
    ADD16 RP0,RP1 ; dungeon_quest.c:3479      ADD16 RP0,RP1
.org 0x2F12
    LDX R0,[RP0] ; dungeon_quest.c:3480      LDX R0,[RP0]
.org 0x2F14
    LDI R1,0x00 ; dungeon_quest.c:3481      LDI R1,0
.org 0x2F17
    LDI16 RP1,0x002E ; dungeon_quest.c:3482      LDI16 RP1,0x002E
.org 0x2F1B
    CMP16 RP0,RP1 ; dungeon_quest.c:3483      CMP16 RP0,RP1
.org 0x2F1D
    BNE +55 ; dungeon_quest.c:3484      BNE L_335
.org 0x2F1F
    LDXI R0,[RP3+2] ; dungeon_quest.c:3486      LDXI R0,[RP3+2]
.org 0x2F22
    LDI R1,0x00 ; dungeon_quest.c:3487      LDI R1,0
.org 0x2F25
    LDI R1,0x00 ; dungeon_quest.c:3488      LDI R1,0
.org 0x2F28
    PUSH16 RP0 ; dungeon_quest.c:3489      PUSH16 RP0
.org 0x2F2A
    LDXI R0,[RP3+3] ; dungeon_quest.c:3490      LDXI R0,[RP3+3]
.org 0x2F2D
    LDI R1,0x00 ; dungeon_quest.c:3491      LDI R1,0
.org 0x2F30
    LDI R1,0x00 ; dungeon_quest.c:3492      LDI R1,0
.org 0x2F33
    PUSH16 RP0 ; dungeon_quest.c:3493      PUSH16 RP0
.org 0x2F35
    CALL 0x2C61 ; dungeon_quest.c:3494      CALL c_656E656D795F6174
.org 0x2F38
    ADJSP +4 ; dungeon_quest.c:3495      ADJSP +4
.org 0x2F3A
    LDI16 RP1,0x00FF ; dungeon_quest.c:3496      LDI16 RP1,0x00FF
.org 0x2F3E
    CMP16 RP0,RP1 ; dungeon_quest.c:3497      CMP16 RP0,RP1
.org 0x2F40
    LDI16 RP0,0x0001 ; dungeon_quest.c:3498      LDI16 RP0,1
.org 0x2F44
    BNE +4 ; dungeon_quest.c:3499      BNE +4
.org 0x2F46
    LDI16 RP0,0x0000 ; dungeon_quest.c:3500      LDI16 RP0,0
.org 0x2F4A
    OR R0,R1 ; dungeon_quest.c:3501      OR R0,R1
.org 0x2F4C
    LDI16 RP0,0x0000 ; dungeon_quest.c:3502      LDI16 RP0,0
.org 0x2F50
    BEQ +2 ; dungeon_quest.c:3503      BEQ +2
.org 0x2F52
    INC16 RP0 ; dungeon_quest.c:3504      INC16 RP0
.org 0x2F54
    JR +4 ; dungeon_quest.c:3505      JR L_336
.org 0x2F56
    LDI16 RP0,0x0001 ; dungeon_quest.c:3507      LDI16 RP0,1
.org 0x2F5A
    OR R0,R1 ; dungeon_quest.c:3509      OR R0,R1
.org 0x2F5C
    BEQ +9 ; dungeon_quest.c:3510      BEQ L_333
.org 0x2F5E
    LDI16 RP0,0x0000 ; dungeon_quest.c:3512      LDI16 RP0,0x0000
.org 0x2F62
    LDI R1,0x00 ; dungeon_quest.c:3513      LDI R1,0
.org 0x2F65
    JR +121 ; dungeon_quest.c:3514      JR L_315
.org 0x2F67
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3517      LDI16 RP0,c_6578
.org 0x2F6B
    LDXI R2,[RP3+0] ; dungeon_quest.c:3518      LDXI R2,[RP3+0]
.org 0x2F6E
    LDI R3,0x00 ; dungeon_quest.c:3519      LDI R3,0
.org 0x2F71
    ADD16 RP0,RP1 ; dungeon_quest.c:3520      ADD16 RP0,RP1
.org 0x2F73
    PUSH16 RP0 ; dungeon_quest.c:3521      PUSH16 RP0
.org 0x2F75
    LDXI R0,[RP3+2] ; dungeon_quest.c:3522      LDXI R0,[RP3+2]
.org 0x2F78
    LDI R1,0x00 ; dungeon_quest.c:3523      LDI R1,0
.org 0x2F7B
    LDI R1,0x00 ; dungeon_quest.c:3524      LDI R1,0
.org 0x2F7E
    POP16 RP1 ; dungeon_quest.c:3525      POP16 RP1
.org 0x2F80
    STX [RP1],R0 ; dungeon_quest.c:3526      STX [RP1],R0
.org 0x2F82
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3527      LDI16 RP0,c_6579
.org 0x2F86
    LDXI R2,[RP3+0] ; dungeon_quest.c:3528      LDXI R2,[RP3+0]
.org 0x2F89
    LDI R3,0x00 ; dungeon_quest.c:3529      LDI R3,0
.org 0x2F8C
    ADD16 RP0,RP1 ; dungeon_quest.c:3530      ADD16 RP0,RP1
.org 0x2F8E
    PUSH16 RP0 ; dungeon_quest.c:3531      PUSH16 RP0
.org 0x2F90
    LDXI R0,[RP3+3] ; dungeon_quest.c:3532      LDXI R0,[RP3+3]
.org 0x2F93
    LDI R1,0x00 ; dungeon_quest.c:3533      LDI R1,0
.org 0x2F96
    LDI R1,0x00 ; dungeon_quest.c:3534      LDI R1,0
.org 0x2F99
    POP16 RP1 ; dungeon_quest.c:3535      POP16 RP1
.org 0x2F9B
    STX [RP1],R0 ; dungeon_quest.c:3536      STX [RP1],R0
.org 0x2F9D
    LDXI R0,[RP3+4] ; dungeon_quest.c:3537      LDXI R0,[RP3+4]
.org 0x2FA0
    LDI R1,0x00 ; dungeon_quest.c:3538      LDI R1,0
.org 0x2FA3
    LDI R1,0x00 ; dungeon_quest.c:3539      LDI R1,0
.org 0x2FA6
    PUSH16 RP0 ; dungeon_quest.c:3540      PUSH16 RP0
.org 0x2FA8
    LDXI R0,[RP3+5] ; dungeon_quest.c:3541      LDXI R0,[RP3+5]
.org 0x2FAB
    LDI R1,0x00 ; dungeon_quest.c:3542      LDI R1,0
.org 0x2FAE
    LDI R1,0x00 ; dungeon_quest.c:3543      LDI R1,0
.org 0x2FB1
    PUSH16 RP0 ; dungeon_quest.c:3544      PUSH16 RP0
.org 0x2FB3
    CALL 0x15F7 ; dungeon_quest.c:3545      CALL c_63656C6C
.org 0x2FB6
    ADJSP +4 ; dungeon_quest.c:3546      ADJSP +4
.org 0x2FB8
    LDXI R0,[RP3+2] ; dungeon_quest.c:3547      LDXI R0,[RP3+2]
.org 0x2FBB
    LDI R1,0x00 ; dungeon_quest.c:3548      LDI R1,0
.org 0x2FBE
    LDI R1,0x00 ; dungeon_quest.c:3549      LDI R1,0
.org 0x2FC1
    PUSH16 RP0 ; dungeon_quest.c:3550      PUSH16 RP0
.org 0x2FC3
    LDXI R0,[RP3+3] ; dungeon_quest.c:3551      LDXI R0,[RP3+3]
.org 0x2FC6
    LDI R1,0x00 ; dungeon_quest.c:3552      LDI R1,0
.org 0x2FC9
    LDI R1,0x00 ; dungeon_quest.c:3553      LDI R1,0
.org 0x2FCC
    PUSH16 RP0 ; dungeon_quest.c:3554      PUSH16 RP0
.org 0x2FCE
    CALL 0x15F7 ; dungeon_quest.c:3555      CALL c_63656C6C
.org 0x2FD1
    ADJSP +4 ; dungeon_quest.c:3556      ADJSP +4
.org 0x2FD3
    LDI16 RP0,0x0001 ; dungeon_quest.c:3557      LDI16 RP0,0x0001
.org 0x2FD7
    LDI R1,0x00 ; dungeon_quest.c:3558      LDI R1,0
.org 0x2FDA
    JR +4 ; dungeon_quest.c:3559      JR L_315
.org 0x2FDC
    LDI16 RP0,0x0000 ; dungeon_quest.c:3561      LDI16 RP0,0
.org 0x2FE0
    LDI16 RP1,0x000C ; dungeon_quest.c:3563      LDI16 RP1,12
.org 0x2FE4
    ADD16 RP3,RP1 ; dungeon_quest.c:3564      ADD16 RP3,RP1
.org 0x2FE6
    RET ; dungeon_quest.c:3565      RET
.org 0x2FE7
    LDI16 RP1,0x000B ; dungeon_quest.c:3569      LDI16 RP1,11
.org 0x2FEB
    SUB16 RP3,RP1 ; dungeon_quest.c:3570      SUB16 RP3,RP1
.org 0x2FED
    LDI16 RP1,0xA000 ; dungeon_quest.c:3571      LDI16 RP1,0xA000
.org 0x2FF1
    CMP16 RP3,RP1 ; dungeon_quest.c:3572      CMP16 RP3,RP1
.org 0x2FF3
    BHS +3 ; dungeon_quest.c:3573      BHS +3
.org 0x2FF5
    JMP 0x46CB ; dungeon_quest.c:3574      JMP __frame_fault
.org 0x2FF8
    LD R0,[0x8F43] ; dungeon_quest.c:3584      LD R0,[c_7475726E73]
.org 0x2FFC
    LDI R1,0x00 ; dungeon_quest.c:3585      LDI R1,0
.org 0x2FFF
    INC16 RP0 ; dungeon_quest.c:3586      INC16 RP0
.org 0x3001
    LDI R1,0x00 ; dungeon_quest.c:3587      LDI R1,0
.org 0x3004
    ST [0x8F43],R0 ; dungeon_quest.c:3588      ST [c_7475726E73+0],R0
.org 0x3008
    LDI16 RP0,0x0000 ; dungeon_quest.c:3590      LDI16 RP0,0x0000
.org 0x300C
    LDI R1,0x00 ; dungeon_quest.c:3591      LDI R1,0
.org 0x300F
    STXI [RP3+0],R0 ; dungeon_quest.c:3592      STXI [RP3+0],R0
.org 0x3012
    LDXI R0,[RP3+0] ; dungeon_quest.c:3594      LDXI R0,[RP3+0]
.org 0x3015
    LDI R1,0x00 ; dungeon_quest.c:3595      LDI R1,0
.org 0x3018
    LDI16 RP1,0x0007 ; dungeon_quest.c:3596      LDI16 RP1,0x0007
.org 0x301C
    CMP16 RP0,RP1 ; dungeon_quest.c:3597      CMP16 RP0,RP1
.org 0x301E
    BLT +3 ; dungeon_quest.c:3598      BLT +3
.org 0x3020
    JMP 0x3315 ; dungeon_quest.c:3599      JMP L_350
.org 0x3023
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3601      LDI16 RP0,c_6568
.org 0x3027
    LDXI R2,[RP3+0] ; dungeon_quest.c:3602      LDXI R2,[RP3+0]
.org 0x302A
    LDI R3,0x00 ; dungeon_quest.c:3603      LDI R3,0
.org 0x302D
    ADD16 RP0,RP1 ; dungeon_quest.c:3604      ADD16 RP0,RP1
.org 0x302F
    LDX R0,[RP0] ; dungeon_quest.c:3605      LDX R0,[RP0]
.org 0x3031
    LDI R1,0x00 ; dungeon_quest.c:3606      LDI R1,0
.org 0x3034
    OR R0,R1 ; dungeon_quest.c:3607      OR R0,R1
.org 0x3036
    LDI16 RP0,0x0000 ; dungeon_quest.c:3608      LDI16 RP0,0
.org 0x303A
    BNE +2 ; dungeon_quest.c:3609      BNE +2
.org 0x303C
    INC16 RP0 ; dungeon_quest.c:3610      INC16 RP0
.org 0x303E
    OR R0,R1 ; dungeon_quest.c:3611      OR R0,R1
.org 0x3040
    BEQ +3 ; dungeon_quest.c:3612      BEQ L_352
.org 0x3042
    JMP 0x3304 ; dungeon_quest.c:3614      JMP L_349
.org 0x3045
    LD R0,[0x8F28] ; dungeon_quest.c:3617      LD R0,[c_7078]
.org 0x3049
    LDI R1,0x00 ; dungeon_quest.c:3618      LDI R1,0
.org 0x304C
    PUSH16 RP0 ; dungeon_quest.c:3619      PUSH16 RP0
.org 0x304E
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3620      LDI16 RP0,c_6578
.org 0x3052
    LDXI R2,[RP3+0] ; dungeon_quest.c:3621      LDXI R2,[RP3+0]
.org 0x3055
    LDI R3,0x00 ; dungeon_quest.c:3622      LDI R3,0
.org 0x3058
    ADD16 RP0,RP1 ; dungeon_quest.c:3623      ADD16 RP0,RP1
.org 0x305A
    LDX R0,[RP0] ; dungeon_quest.c:3624      LDX R0,[RP0]
.org 0x305C
    LDI R1,0x00 ; dungeon_quest.c:3625      LDI R1,0
.org 0x305F
    MOV16 RP1,RP0 ; dungeon_quest.c:3626      MOV16 RP1,RP0
.org 0x3061
    POP16 RP0 ; dungeon_quest.c:3627      POP16 RP0
.org 0x3063
    SUB16 RP0,RP1 ; dungeon_quest.c:3628      SUB16 RP0,RP1
.org 0x3065
    STXI16 [RP3+3],RP0 ; dungeon_quest.c:3629      STXI16 [RP3+3],RP0
.org 0x3068
    LD R0,[0x8F29] ; dungeon_quest.c:3630      LD R0,[c_7079]
.org 0x306C
    LDI R1,0x00 ; dungeon_quest.c:3631      LDI R1,0
.org 0x306F
    PUSH16 RP0 ; dungeon_quest.c:3632      PUSH16 RP0
.org 0x3071
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3633      LDI16 RP0,c_6579
.org 0x3075
    LDXI R2,[RP3+0] ; dungeon_quest.c:3634      LDXI R2,[RP3+0]
.org 0x3078
    LDI R3,0x00 ; dungeon_quest.c:3635      LDI R3,0
.org 0x307B
    ADD16 RP0,RP1 ; dungeon_quest.c:3636      ADD16 RP0,RP1
.org 0x307D
    LDX R0,[RP0] ; dungeon_quest.c:3637      LDX R0,[RP0]
.org 0x307F
    LDI R1,0x00 ; dungeon_quest.c:3638      LDI R1,0
.org 0x3082
    MOV16 RP1,RP0 ; dungeon_quest.c:3639      MOV16 RP1,RP0
.org 0x3084
    POP16 RP0 ; dungeon_quest.c:3640      POP16 RP0
.org 0x3086
    SUB16 RP0,RP1 ; dungeon_quest.c:3641      SUB16 RP0,RP1
.org 0x3088
    STXI16 [RP3+5],RP0 ; dungeon_quest.c:3642      STXI16 [RP3+5],RP0
.org 0x308B
    LDXI16 RP0,[RP3+3] ; dungeon_quest.c:3643      LDXI16 RP0,[RP3+3]
.org 0x308E
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:3644      STXI16 [RP3+7],RP0
.org 0x3091
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:3645      LDXI16 RP0,[RP3+5]
.org 0x3094
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:3646      STXI16 [RP3+9],RP0
.org 0x3097
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3648      LDXI16 RP0,[RP3+7]
.org 0x309A
    LDI16 RP1,0x0000 ; dungeon_quest.c:3649      LDI16 RP1,0x0000
.org 0x309E
    CMP16 RP0,RP1 ; dungeon_quest.c:3650      CMP16 RP0,RP1
.org 0x30A0
    BGE +12 ; dungeon_quest.c:3651      BGE L_354
.org 0x30A2
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3653      LDXI16 RP0,[RP3+7]
.org 0x30A5
    NOT R0 ; dungeon_quest.c:3654      NOT R0
.org 0x30A7
    NOT R1 ; dungeon_quest.c:3655      NOT R1
.org 0x30A9
    INC16 RP0 ; dungeon_quest.c:3656      INC16 RP0
.org 0x30AB
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:3657      STXI16 [RP3+7],RP0
.org 0x30AE
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3659      LDXI16 RP0,[RP3+9]
.org 0x30B1
    LDI16 RP1,0x0000 ; dungeon_quest.c:3660      LDI16 RP1,0x0000
.org 0x30B5
    CMP16 RP0,RP1 ; dungeon_quest.c:3661      CMP16 RP0,RP1
.org 0x30B7
    BGE +12 ; dungeon_quest.c:3662      BGE L_356
.org 0x30B9
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3664      LDXI16 RP0,[RP3+9]
.org 0x30BC
    NOT R0 ; dungeon_quest.c:3665      NOT R0
.org 0x30BE
    NOT R1 ; dungeon_quest.c:3666      NOT R1
.org 0x30C0
    INC16 RP0 ; dungeon_quest.c:3667      INC16 RP0
.org 0x30C2
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:3668      STXI16 [RP3+9],RP0
.org 0x30C5
    LDI16 RP0,0x0080 ; dungeon_quest.c:3671      LDI16 RP0,0x0080
.org 0x30C9
    LDI R1,0x00 ; dungeon_quest.c:3672      LDI R1,0
.org 0x30CC
    STXI [RP3+1],R0 ; dungeon_quest.c:3673      STXI [RP3+1],R0
.org 0x30CF
    LDXI16 RP0,[RP3+3] ; dungeon_quest.c:3674      LDXI16 RP0,[RP3+3]
.org 0x30D2
    LDI16 RP1,0x0000 ; dungeon_quest.c:3675      LDI16 RP1,0x0000
.org 0x30D6
    CMP16 RP0,RP1 ; dungeon_quest.c:3676      CMP16 RP0,RP1
.org 0x30D8
    BGE +10 ; dungeon_quest.c:3677      BGE L_358
.org 0x30DA
    LDI16 RP0,0x0040 ; dungeon_quest.c:3679      LDI16 RP0,0x0040
.org 0x30DE
    LDI R1,0x00 ; dungeon_quest.c:3680      LDI R1,0
.org 0x30E1
    STXI [RP3+1],R0 ; dungeon_quest.c:3681      STXI [RP3+1],R0
.org 0x30E4
    LDI16 RP0,0x0020 ; dungeon_quest.c:3683      LDI16 RP0,0x0020
.org 0x30E8
    LDI R1,0x00 ; dungeon_quest.c:3684      LDI R1,0
.org 0x30EB
    STXI [RP3+2],R0 ; dungeon_quest.c:3685      STXI [RP3+2],R0
.org 0x30EE
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:3686      LDXI16 RP0,[RP3+5]
.org 0x30F1
    LDI16 RP1,0x0000 ; dungeon_quest.c:3687      LDI16 RP1,0x0000
.org 0x30F5
    CMP16 RP0,RP1 ; dungeon_quest.c:3688      CMP16 RP0,RP1
.org 0x30F7
    BGE +10 ; dungeon_quest.c:3689      BGE L_360
.org 0x30F9
    LDI16 RP0,0x0010 ; dungeon_quest.c:3691      LDI16 RP0,0x0010
.org 0x30FD
    LDI R1,0x00 ; dungeon_quest.c:3692      LDI R1,0
.org 0x3100
    STXI [RP3+2],R0 ; dungeon_quest.c:3693      STXI [RP3+2],R0
.org 0x3103
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3696      LDXI16 RP0,[RP3+7]
.org 0x3106
    LDXI16 RP1,[RP3+9] ; dungeon_quest.c:3697      LDXI16 RP1,[RP3+9]
.org 0x3109
    ADD16 RP0,RP1 ; dungeon_quest.c:3698      ADD16 RP0,RP1
.org 0x310B
    LDI16 RP1,0x0009 ; dungeon_quest.c:3699      LDI16 RP1,0x0009
.org 0x310F
    CMP16 RP0,RP1 ; dungeon_quest.c:3700      CMP16 RP0,RP1
.org 0x3111
    BLE +3 ; dungeon_quest.c:3701      BLE +3
.org 0x3113
    JMP 0x3262 ; dungeon_quest.c:3702      JMP L_362
.org 0x3116
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3704      LDXI16 RP0,[RP3+7]
.org 0x3119
    LDXI16 RP1,[RP3+9] ; dungeon_quest.c:3705      LDXI16 RP1,[RP3+9]
.org 0x311C
    CMP16 RP0,RP1 ; dungeon_quest.c:3706      CMP16 RP0,RP1
.org 0x311E
    BGE +3 ; dungeon_quest.c:3707      BGE +3
.org 0x3120
    JMP 0x31C4 ; dungeon_quest.c:3708      JMP L_365
.org 0x3123
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3709      LDXI16 RP0,[RP3+7]
.org 0x3126
    OR R0,R1 ; dungeon_quest.c:3710      OR R0,R1
.org 0x3128
    BEQ +39 ; dungeon_quest.c:3711      BEQ L_370
.org 0x312A
    LDXI R0,[RP3+0] ; dungeon_quest.c:3713      LDXI R0,[RP3+0]
.org 0x312D
    LDI R1,0x00 ; dungeon_quest.c:3714      LDI R1,0
.org 0x3130
    LDI R1,0x00 ; dungeon_quest.c:3715      LDI R1,0
.org 0x3133
    PUSH16 RP0 ; dungeon_quest.c:3716      PUSH16 RP0
.org 0x3135
    LDXI R0,[RP3+1] ; dungeon_quest.c:3717      LDXI R0,[RP3+1]
.org 0x3138
    LDI R1,0x00 ; dungeon_quest.c:3718      LDI R1,0
.org 0x313B
    LDI R1,0x00 ; dungeon_quest.c:3719      LDI R1,0
.org 0x313E
    PUSH16 RP0 ; dungeon_quest.c:3720      PUSH16 RP0
.org 0x3140
    CALL 0x2DD5 ; dungeon_quest.c:3721      CALL c_656E656D795F73746570
.org 0x3143
    ADJSP +4 ; dungeon_quest.c:3722      ADJSP +4
.org 0x3145
    OR R0,R1 ; dungeon_quest.c:3723      OR R0,R1
.org 0x3147
    LDI16 RP0,0x0000 ; dungeon_quest.c:3724      LDI16 RP0,0
.org 0x314B
    BEQ +2 ; dungeon_quest.c:3725      BEQ +2
.org 0x314D
    INC16 RP0 ; dungeon_quest.c:3726      INC16 RP0
.org 0x314F
    JR +4 ; dungeon_quest.c:3727      JR L_371
.org 0x3151
    LDI16 RP0,0x0000 ; dungeon_quest.c:3729      LDI16 RP0,0
.org 0x3155
    OR R0,R1 ; dungeon_quest.c:3731      OR R0,R1
.org 0x3157
    BEQ +25 ; dungeon_quest.c:3732      BEQ L_368
.org 0x3159
    LD R0,[0x8F27] ; dungeon_quest.c:3734      LD R0,[c_7374617465]
.org 0x315D
    LDI R1,0x00 ; dungeon_quest.c:3735      LDI R1,0
.org 0x3160
    LDI16 RP1,0x0001 ; dungeon_quest.c:3736      LDI16 RP1,0x0001
.org 0x3164
    CMP16 RP0,RP1 ; dungeon_quest.c:3737      CMP16 RP0,RP1
.org 0x3166
    BEQ +7 ; dungeon_quest.c:3738      BEQ L_373
.org 0x3168
    LDI16 RP0,0x0000 ; dungeon_quest.c:3740      LDI16 RP0,0
.org 0x316C
    JMP 0x3319 ; dungeon_quest.c:3741      JMP L_337
.org 0x316F
    JMP 0x3304 ; dungeon_quest.c:3743      JMP L_349
.org 0x3172
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3746      LDXI16 RP0,[RP3+9]
.org 0x3175
    OR R0,R1 ; dungeon_quest.c:3747      OR R0,R1
.org 0x3177
    BEQ +39 ; dungeon_quest.c:3748      BEQ L_377
.org 0x3179
    LDXI R0,[RP3+0] ; dungeon_quest.c:3750      LDXI R0,[RP3+0]
.org 0x317C
    LDI R1,0x00 ; dungeon_quest.c:3751      LDI R1,0
.org 0x317F
    LDI R1,0x00 ; dungeon_quest.c:3752      LDI R1,0
.org 0x3182
    PUSH16 RP0 ; dungeon_quest.c:3753      PUSH16 RP0
.org 0x3184
    LDXI R0,[RP3+2] ; dungeon_quest.c:3754      LDXI R0,[RP3+2]
.org 0x3187
    LDI R1,0x00 ; dungeon_quest.c:3755      LDI R1,0
.org 0x318A
    LDI R1,0x00 ; dungeon_quest.c:3756      LDI R1,0
.org 0x318D
    PUSH16 RP0 ; dungeon_quest.c:3757      PUSH16 RP0
.org 0x318F
    CALL 0x2DD5 ; dungeon_quest.c:3758      CALL c_656E656D795F73746570
.org 0x3192
    ADJSP +4 ; dungeon_quest.c:3759      ADJSP +4
.org 0x3194
    OR R0,R1 ; dungeon_quest.c:3760      OR R0,R1
.org 0x3196
    LDI16 RP0,0x0000 ; dungeon_quest.c:3761      LDI16 RP0,0
.org 0x319A
    BEQ +2 ; dungeon_quest.c:3762      BEQ +2
.org 0x319C
    INC16 RP0 ; dungeon_quest.c:3763      INC16 RP0
.org 0x319E
    JR +4 ; dungeon_quest.c:3764      JR L_378
.org 0x31A0
    LDI16 RP0,0x0000 ; dungeon_quest.c:3766      LDI16 RP0,0
.org 0x31A4
    OR R0,R1 ; dungeon_quest.c:3768      OR R0,R1
.org 0x31A6
    BEQ +25 ; dungeon_quest.c:3769      BEQ L_375
.org 0x31A8
    LD R0,[0x8F27] ; dungeon_quest.c:3771      LD R0,[c_7374617465]
.org 0x31AC
    LDI R1,0x00 ; dungeon_quest.c:3772      LDI R1,0
.org 0x31AF
    LDI16 RP1,0x0001 ; dungeon_quest.c:3773      LDI16 RP1,0x0001
.org 0x31B3
    CMP16 RP0,RP1 ; dungeon_quest.c:3774      CMP16 RP0,RP1
.org 0x31B5
    BEQ +7 ; dungeon_quest.c:3775      BEQ L_380
.org 0x31B7
    LDI16 RP0,0x0000 ; dungeon_quest.c:3777      LDI16 RP0,0
.org 0x31BB
    JMP 0x3319 ; dungeon_quest.c:3778      JMP L_337
.org 0x31BE
    JMP 0x3304 ; dungeon_quest.c:3780      JMP L_349
.org 0x31C1
    JMP 0x3262 ; dungeon_quest.c:3784      JMP L_366
.org 0x31C4
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3787      LDXI16 RP0,[RP3+9]
.org 0x31C7
    OR R0,R1 ; dungeon_quest.c:3788      OR R0,R1
.org 0x31C9
    BEQ +39 ; dungeon_quest.c:3789      BEQ L_385
.org 0x31CB
    LDXI R0,[RP3+0] ; dungeon_quest.c:3791      LDXI R0,[RP3+0]
.org 0x31CE
    LDI R1,0x00 ; dungeon_quest.c:3792      LDI R1,0
.org 0x31D1
    LDI R1,0x00 ; dungeon_quest.c:3793      LDI R1,0
.org 0x31D4
    PUSH16 RP0 ; dungeon_quest.c:3794      PUSH16 RP0
.org 0x31D6
    LDXI R0,[RP3+2] ; dungeon_quest.c:3795      LDXI R0,[RP3+2]
.org 0x31D9
    LDI R1,0x00 ; dungeon_quest.c:3796      LDI R1,0
.org 0x31DC
    LDI R1,0x00 ; dungeon_quest.c:3797      LDI R1,0
.org 0x31DF
    PUSH16 RP0 ; dungeon_quest.c:3798      PUSH16 RP0
.org 0x31E1
    CALL 0x2DD5 ; dungeon_quest.c:3799      CALL c_656E656D795F73746570
.org 0x31E4
    ADJSP +4 ; dungeon_quest.c:3800      ADJSP +4
.org 0x31E6
    OR R0,R1 ; dungeon_quest.c:3801      OR R0,R1
.org 0x31E8
    LDI16 RP0,0x0000 ; dungeon_quest.c:3802      LDI16 RP0,0
.org 0x31EC
    BEQ +2 ; dungeon_quest.c:3803      BEQ +2
.org 0x31EE
    INC16 RP0 ; dungeon_quest.c:3804      INC16 RP0
.org 0x31F0
    JR +4 ; dungeon_quest.c:3805      JR L_386
.org 0x31F2
    LDI16 RP0,0x0000 ; dungeon_quest.c:3807      LDI16 RP0,0
.org 0x31F6
    OR R0,R1 ; dungeon_quest.c:3809      OR R0,R1
.org 0x31F8
    BEQ +25 ; dungeon_quest.c:3810      BEQ L_383
.org 0x31FA
    LD R0,[0x8F27] ; dungeon_quest.c:3812      LD R0,[c_7374617465]
.org 0x31FE
    LDI R1,0x00 ; dungeon_quest.c:3813      LDI R1,0
.org 0x3201
    LDI16 RP1,0x0001 ; dungeon_quest.c:3814      LDI16 RP1,0x0001
.org 0x3205
    CMP16 RP0,RP1 ; dungeon_quest.c:3815      CMP16 RP0,RP1
.org 0x3207
    BEQ +7 ; dungeon_quest.c:3816      BEQ L_388
.org 0x3209
    LDI16 RP0,0x0000 ; dungeon_quest.c:3818      LDI16 RP0,0
.org 0x320D
    JMP 0x3319 ; dungeon_quest.c:3819      JMP L_337
.org 0x3210
    JMP 0x3304 ; dungeon_quest.c:3821      JMP L_349
.org 0x3213
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3824      LDXI16 RP0,[RP3+7]
.org 0x3216
    OR R0,R1 ; dungeon_quest.c:3825      OR R0,R1
.org 0x3218
    BEQ +39 ; dungeon_quest.c:3826      BEQ L_392
.org 0x321A
    LDXI R0,[RP3+0] ; dungeon_quest.c:3828      LDXI R0,[RP3+0]
.org 0x321D
    LDI R1,0x00 ; dungeon_quest.c:3829      LDI R1,0
.org 0x3220
    LDI R1,0x00 ; dungeon_quest.c:3830      LDI R1,0
.org 0x3223
    PUSH16 RP0 ; dungeon_quest.c:3831      PUSH16 RP0
.org 0x3225
    LDXI R0,[RP3+1] ; dungeon_quest.c:3832      LDXI R0,[RP3+1]
.org 0x3228
    LDI R1,0x00 ; dungeon_quest.c:3833      LDI R1,0
.org 0x322B
    LDI R1,0x00 ; dungeon_quest.c:3834      LDI R1,0
.org 0x322E
    PUSH16 RP0 ; dungeon_quest.c:3835      PUSH16 RP0
.org 0x3230
    CALL 0x2DD5 ; dungeon_quest.c:3836      CALL c_656E656D795F73746570
.org 0x3233
    ADJSP +4 ; dungeon_quest.c:3837      ADJSP +4
.org 0x3235
    OR R0,R1 ; dungeon_quest.c:3838      OR R0,R1
.org 0x3237
    LDI16 RP0,0x0000 ; dungeon_quest.c:3839      LDI16 RP0,0
.org 0x323B
    BEQ +2 ; dungeon_quest.c:3840      BEQ +2
.org 0x323D
    INC16 RP0 ; dungeon_quest.c:3841      INC16 RP0
.org 0x323F
    JR +4 ; dungeon_quest.c:3842      JR L_393
.org 0x3241
    LDI16 RP0,0x0000 ; dungeon_quest.c:3844      LDI16 RP0,0
.org 0x3245
    OR R0,R1 ; dungeon_quest.c:3846      OR R0,R1
.org 0x3247
    BEQ +25 ; dungeon_quest.c:3847      BEQ L_390
.org 0x3249
    LD R0,[0x8F27] ; dungeon_quest.c:3849      LD R0,[c_7374617465]
.org 0x324D
    LDI R1,0x00 ; dungeon_quest.c:3850      LDI R1,0
.org 0x3250
    LDI16 RP1,0x0001 ; dungeon_quest.c:3851      LDI16 RP1,0x0001
.org 0x3254
    CMP16 RP0,RP1 ; dungeon_quest.c:3852      CMP16 RP0,RP1
.org 0x3256
    BEQ +7 ; dungeon_quest.c:3853      BEQ L_395
.org 0x3258
    LDI16 RP0,0x0000 ; dungeon_quest.c:3855      LDI16 RP0,0
.org 0x325C
    JMP 0x3319 ; dungeon_quest.c:3856      JMP L_337
.org 0x325F
    JMP 0x3304 ; dungeon_quest.c:3858      JMP L_349
.org 0x3262
    LD R0,[0x8F43] ; dungeon_quest.c:3866      LD R0,[c_7475726E73]
.org 0x3266
    LDI R1,0x00 ; dungeon_quest.c:3867      LDI R1,0
.org 0x3269
    LDXI R2,[RP3+0] ; dungeon_quest.c:3868      LDXI R2,[RP3+0]
.org 0x326C
    LDI R3,0x00 ; dungeon_quest.c:3869      LDI R3,0
.org 0x326F
    ADD16 RP0,RP1 ; dungeon_quest.c:3870      ADD16 RP0,RP1
.org 0x3271
    ANDI R0,0x03 ; dungeon_quest.c:3871      ANDI R0,3
.org 0x3274
    LDI R1,0x00 ; dungeon_quest.c:3872      LDI R1,0
.org 0x3277
    LDI R1,0x00 ; dungeon_quest.c:3873      LDI R1,0
.org 0x327A
    LDI R1,0x00 ; dungeon_quest.c:3874      LDI R1,0
.org 0x327D
    STXI [RP3+1],R0 ; dungeon_quest.c:3875      STXI [RP3+1],R0
.org 0x3280
    LDXI R0,[RP3+1] ; dungeon_quest.c:3876      LDXI R0,[RP3+1]
.org 0x3283
    LDI R1,0x00 ; dungeon_quest.c:3877      LDI R1,0
.org 0x3286
    OR R0,R1 ; dungeon_quest.c:3878      OR R0,R1
.org 0x3288
    BNE +12 ; dungeon_quest.c:3879      BNE L_397
.org 0x328A
    LDI16 RP0,0x0010 ; dungeon_quest.c:3881      LDI16 RP0,0x0010
.org 0x328E
    LDI R1,0x00 ; dungeon_quest.c:3882      LDI R1,0
.org 0x3291
    STXI [RP3+2],R0 ; dungeon_quest.c:3883      STXI [RP3+2],R0
.org 0x3294
    JR +62 ; dungeon_quest.c:3884      JR L_398
.org 0x3296
    LDXI R0,[RP3+1] ; dungeon_quest.c:3886      LDXI R0,[RP3+1]
.org 0x3299
    LDI R1,0x00 ; dungeon_quest.c:3887      LDI R1,0
.org 0x329C
    LDI16 RP1,0x0001 ; dungeon_quest.c:3888      LDI16 RP1,0x0001
.org 0x32A0
    CMP16 RP0,RP1 ; dungeon_quest.c:3889      CMP16 RP0,RP1
.org 0x32A2
    BNE +12 ; dungeon_quest.c:3890      BNE L_399
.org 0x32A4
    LDI16 RP0,0x0020 ; dungeon_quest.c:3892      LDI16 RP0,0x0020
.org 0x32A8
    LDI R1,0x00 ; dungeon_quest.c:3893      LDI R1,0
.org 0x32AB
    STXI [RP3+2],R0 ; dungeon_quest.c:3894      STXI [RP3+2],R0
.org 0x32AE
    JR +36 ; dungeon_quest.c:3895      JR L_400
.org 0x32B0
    LDXI R0,[RP3+1] ; dungeon_quest.c:3897      LDXI R0,[RP3+1]
.org 0x32B3
    LDI R1,0x00 ; dungeon_quest.c:3898      LDI R1,0
.org 0x32B6
    LDI16 RP1,0x0002 ; dungeon_quest.c:3899      LDI16 RP1,0x0002
.org 0x32BA
    CMP16 RP0,RP1 ; dungeon_quest.c:3900      CMP16 RP0,RP1
.org 0x32BC
    BNE +12 ; dungeon_quest.c:3901      BNE L_401
.org 0x32BE
    LDI16 RP0,0x0040 ; dungeon_quest.c:3903      LDI16 RP0,0x0040
.org 0x32C2
    LDI R1,0x00 ; dungeon_quest.c:3904      LDI R1,0
.org 0x32C5
    STXI [RP3+2],R0 ; dungeon_quest.c:3905      STXI [RP3+2],R0
.org 0x32C8
    JR +10 ; dungeon_quest.c:3906      JR L_402
.org 0x32CA
    LDI16 RP0,0x0080 ; dungeon_quest.c:3908      LDI16 RP0,0x0080
.org 0x32CE
    LDI R1,0x00 ; dungeon_quest.c:3909      LDI R1,0
.org 0x32D1
    STXI [RP3+2],R0 ; dungeon_quest.c:3910      STXI [RP3+2],R0
.org 0x32D4
    LDXI R0,[RP3+0] ; dungeon_quest.c:3915      LDXI R0,[RP3+0]
.org 0x32D7
    LDI R1,0x00 ; dungeon_quest.c:3916      LDI R1,0
.org 0x32DA
    LDI R1,0x00 ; dungeon_quest.c:3917      LDI R1,0
.org 0x32DD
    PUSH16 RP0 ; dungeon_quest.c:3918      PUSH16 RP0
.org 0x32DF
    LDXI R0,[RP3+2] ; dungeon_quest.c:3919      LDXI R0,[RP3+2]
.org 0x32E2
    LDI R1,0x00 ; dungeon_quest.c:3920      LDI R1,0
.org 0x32E5
    LDI R1,0x00 ; dungeon_quest.c:3921      LDI R1,0
.org 0x32E8
    PUSH16 RP0 ; dungeon_quest.c:3922      PUSH16 RP0
.org 0x32EA
    CALL 0x2DD5 ; dungeon_quest.c:3923      CALL c_656E656D795F73746570
.org 0x32ED
    ADJSP +4 ; dungeon_quest.c:3924      ADJSP +4
.org 0x32EF
    LD R0,[0x8F27] ; dungeon_quest.c:3925      LD R0,[c_7374617465]
.org 0x32F3
    LDI R1,0x00 ; dungeon_quest.c:3926      LDI R1,0
.org 0x32F6
    LDI16 RP1,0x0001 ; dungeon_quest.c:3927      LDI16 RP1,0x0001
.org 0x32FA
    CMP16 RP0,RP1 ; dungeon_quest.c:3928      CMP16 RP0,RP1
.org 0x32FC
    BEQ +6 ; dungeon_quest.c:3929      BEQ L_403
.org 0x32FE
    LDI16 RP0,0x0000 ; dungeon_quest.c:3931      LDI16 RP0,0
.org 0x3302
    JR +21 ; dungeon_quest.c:3932      JR L_337
.org 0x3304
    LDXI R0,[RP3+0] ; dungeon_quest.c:3937      LDXI R0,[RP3+0]
.org 0x3307
    LDI R1,0x00 ; dungeon_quest.c:3938      LDI R1,0
.org 0x330A
    INC16 RP0 ; dungeon_quest.c:3939      INC16 RP0
.org 0x330C
    LDI R1,0x00 ; dungeon_quest.c:3940      LDI R1,0
.org 0x330F
    STXI [RP3+0],R0 ; dungeon_quest.c:3941      STXI [RP3+0],R0
.org 0x3312
    JMP 0x3012 ; dungeon_quest.c:3942      JMP L_348
.org 0x3315
    LDI16 RP0,0x0000 ; dungeon_quest.c:3946      LDI16 RP0,0
.org 0x3319
    LDI16 RP1,0x000B ; dungeon_quest.c:3948      LDI16 RP1,11
.org 0x331D
    ADD16 RP3,RP1 ; dungeon_quest.c:3949      ADD16 RP3,RP1
.org 0x331F
    RET ; dungeon_quest.c:3950      RET
.org 0x3320
    LDI16 RP1,0x0017 ; dungeon_quest.c:3954      LDI16 RP1,23
.org 0x3324
    SUB16 RP3,RP1 ; dungeon_quest.c:3955      SUB16 RP3,RP1
.org 0x3326
    LDI16 RP1,0xA000 ; dungeon_quest.c:3956      LDI16 RP1,0xA000
.org 0x332A
    CMP16 RP3,RP1 ; dungeon_quest.c:3957      CMP16 RP3,RP1
.org 0x332C
    BHS +3 ; dungeon_quest.c:3958      BHS +3
.org 0x332E
    JMP 0x46CB ; dungeon_quest.c:3959      JMP __frame_fault
.org 0x3331
    LDI16 RP0,0x00FF ; dungeon_quest.c:3975      LDI16 RP0,0x00FF
.org 0x3335
    LDI R1,0x00 ; dungeon_quest.c:3976      LDI R1,0
.org 0x3338
    STXI [RP3+1],R0 ; dungeon_quest.c:3977      STXI [RP3+1],R0
.org 0x333B
    LDI16 RP0,0x7FFF ; dungeon_quest.c:3978      LDI16 RP0,0x7FFF
.org 0x333F
    STXI16 [RP3+21],RP0 ; dungeon_quest.c:3979      STXI16 [RP3+21],RP0
.org 0x3342
    LDI16 RP0,0x0000 ; dungeon_quest.c:3980      LDI16 RP0,0x0000
.org 0x3346
    LDI R1,0x00 ; dungeon_quest.c:3981      LDI R1,0
.org 0x3349
    STXI [RP3+0],R0 ; dungeon_quest.c:3982      STXI [RP3+0],R0
.org 0x334C
    LDXI R0,[RP3+0] ; dungeon_quest.c:3984      LDXI R0,[RP3+0]
.org 0x334F
    LDI R1,0x00 ; dungeon_quest.c:3985      LDI R1,0
.org 0x3352
    LDI16 RP1,0x0007 ; dungeon_quest.c:3986      LDI16 RP1,0x0007
.org 0x3356
    CMP16 RP0,RP1 ; dungeon_quest.c:3987      CMP16 RP0,RP1
.org 0x3358
    BLT +3 ; dungeon_quest.c:3988      BLT +3
.org 0x335A
    JMP 0x364C ; dungeon_quest.c:3989      JMP L_425
.org 0x335D
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3990      LDI16 RP0,c_6568
.org 0x3361
    LDXI R2,[RP3+0] ; dungeon_quest.c:3991      LDXI R2,[RP3+0]
.org 0x3364
    LDI R3,0x00 ; dungeon_quest.c:3992      LDI R3,0
.org 0x3367
    ADD16 RP0,RP1 ; dungeon_quest.c:3993      ADD16 RP0,RP1
.org 0x3369
    LDX R0,[RP0] ; dungeon_quest.c:3994      LDX R0,[RP0]
.org 0x336B
    LDI R1,0x00 ; dungeon_quest.c:3995      LDI R1,0
.org 0x336E
    OR R0,R1 ; dungeon_quest.c:3996      OR R0,R1
.org 0x3370
    LDI16 RP0,0x0000 ; dungeon_quest.c:3997      LDI16 RP0,0
.org 0x3374
    BNE +2 ; dungeon_quest.c:3998      BNE +2
.org 0x3376
    INC16 RP0 ; dungeon_quest.c:3999      INC16 RP0
.org 0x3378
    OR R0,R1 ; dungeon_quest.c:4000      OR R0,R1
.org 0x337A
    BEQ +3 ; dungeon_quest.c:4001      BEQ L_427
.org 0x337C
    JMP 0x363B ; dungeon_quest.c:4003      JMP L_424
.org 0x337F
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4005      LDI16 RP0,c_6578
.org 0x3383
    LDXI R2,[RP3+0] ; dungeon_quest.c:4006      LDXI R2,[RP3+0]
.org 0x3386
    LDI R3,0x00 ; dungeon_quest.c:4007      LDI R3,0
.org 0x3389
    ADD16 RP0,RP1 ; dungeon_quest.c:4008      ADD16 RP0,RP1
.org 0x338B
    LDX R0,[RP0] ; dungeon_quest.c:4009      LDX R0,[RP0]
.org 0x338D
    LDI R1,0x00 ; dungeon_quest.c:4010      LDI R1,0
.org 0x3390
    LD R2,[0x8F28] ; dungeon_quest.c:4011      LD R2,[c_7078]
.org 0x3394
    LDI R3,0x00 ; dungeon_quest.c:4012      LDI R3,0
.org 0x3397
    SUB16 RP0,RP1 ; dungeon_quest.c:4013      SUB16 RP0,RP1
.org 0x3399
    STXI16 [RP3+5],RP0 ; dungeon_quest.c:4014      STXI16 [RP3+5],RP0
.org 0x339C
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4015      LDI16 RP0,c_6579
.org 0x33A0
    LDXI R2,[RP3+0] ; dungeon_quest.c:4016      LDXI R2,[RP3+0]
.org 0x33A3
    LDI R3,0x00 ; dungeon_quest.c:4017      LDI R3,0
.org 0x33A6
    ADD16 RP0,RP1 ; dungeon_quest.c:4018      ADD16 RP0,RP1
.org 0x33A8
    LDX R0,[RP0] ; dungeon_quest.c:4019      LDX R0,[RP0]
.org 0x33AA
    LDI R1,0x00 ; dungeon_quest.c:4020      LDI R1,0
.org 0x33AD
    LD R2,[0x8F29] ; dungeon_quest.c:4021      LD R2,[c_7079]
.org 0x33B1
    LDI R3,0x00 ; dungeon_quest.c:4022      LDI R3,0
.org 0x33B4
    SUB16 RP0,RP1 ; dungeon_quest.c:4023      SUB16 RP0,RP1
.org 0x33B6
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:4024      STXI16 [RP3+7],RP0
.org 0x33B9
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4025      LDXI16 RP0,[RP3+5]
.org 0x33BC
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:4026      STXI16 [RP3+9],RP0
.org 0x33BF
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4027      LDXI16 RP0,[RP3+7]
.org 0x33C2
    STXI16 [RP3+11],RP0 ; dungeon_quest.c:4028      STXI16 [RP3+11],RP0
.org 0x33C5
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4029      LDXI16 RP0,[RP3+9]
.org 0x33C8
    LDI16 RP1,0x0000 ; dungeon_quest.c:4030      LDI16 RP1,0x0000
.org 0x33CC
    CMP16 RP0,RP1 ; dungeon_quest.c:4031      CMP16 RP0,RP1
.org 0x33CE
    BGE +12 ; dungeon_quest.c:4032      BGE L_429
.org 0x33D0
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4034      LDXI16 RP0,[RP3+9]
.org 0x33D3
    NOT R0 ; dungeon_quest.c:4035      NOT R0
.org 0x33D5
    NOT R1 ; dungeon_quest.c:4036      NOT R1
.org 0x33D7
    INC16 RP0 ; dungeon_quest.c:4037      INC16 RP0
.org 0x33D9
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:4038      STXI16 [RP3+9],RP0
.org 0x33DC
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4040      LDXI16 RP0,[RP3+11]
.org 0x33DF
    LDI16 RP1,0x0000 ; dungeon_quest.c:4041      LDI16 RP1,0x0000
.org 0x33E3
    CMP16 RP0,RP1 ; dungeon_quest.c:4042      CMP16 RP0,RP1
.org 0x33E5
    BGE +12 ; dungeon_quest.c:4043      BGE L_431
.org 0x33E7
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4045      LDXI16 RP0,[RP3+11]
.org 0x33EA
    NOT R0 ; dungeon_quest.c:4046      NOT R0
.org 0x33EC
    NOT R1 ; dungeon_quest.c:4047      NOT R1
.org 0x33EE
    INC16 RP0 ; dungeon_quest.c:4048      INC16 RP0
.org 0x33F0
    STXI16 [RP3+11],RP0 ; dungeon_quest.c:4049      STXI16 [RP3+11],RP0
.org 0x33F3
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4051      LDXI16 RP0,[RP3+9]
.org 0x33F6
    LDXI16 RP1,[RP3+11] ; dungeon_quest.c:4052      LDXI16 RP1,[RP3+11]
.org 0x33F9
    ADD16 RP0,RP1 ; dungeon_quest.c:4053      ADD16 RP0,RP1
.org 0x33FB
    STXI16 [RP3+17],RP0 ; dungeon_quest.c:4054      STXI16 [RP3+17],RP0
.org 0x33FE
    LDI16 RP0,0x0000 ; dungeon_quest.c:4055      LDI16 RP0,0x0000
.org 0x3402
    LDI R1,0x00 ; dungeon_quest.c:4056      LDI R1,0
.org 0x3405
    STXI [RP3+2],R0 ; dungeon_quest.c:4057      STXI [RP3+2],R0
.org 0x3408
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4058      LDXI16 RP0,[RP3+9]
.org 0x340B
    OR R0,R1 ; dungeon_quest.c:4059      OR R0,R1
.org 0x340D
    LDI16 RP0,0x0000 ; dungeon_quest.c:4060      LDI16 RP0,0
.org 0x3411
    BNE +2 ; dungeon_quest.c:4061      BNE +2
.org 0x3413
    INC16 RP0 ; dungeon_quest.c:4062      INC16 RP0
.org 0x3415
    OR R0,R1 ; dungeon_quest.c:4063      OR R0,R1
.org 0x3417
    BNE +25 ; dungeon_quest.c:4064      BNE L_437
.org 0x3419
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4066      LDXI16 RP0,[RP3+11]
.org 0x341C
    OR R0,R1 ; dungeon_quest.c:4067      OR R0,R1
.org 0x341E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4068      LDI16 RP0,0
.org 0x3422
    BNE +2 ; dungeon_quest.c:4069      BNE +2
.org 0x3424
    INC16 RP0 ; dungeon_quest.c:4070      INC16 RP0
.org 0x3426
    OR R0,R1 ; dungeon_quest.c:4071      OR R0,R1
.org 0x3428
    LDI16 RP0,0x0000 ; dungeon_quest.c:4072      LDI16 RP0,0
.org 0x342C
    BEQ +2 ; dungeon_quest.c:4073      BEQ +2
.org 0x342E
    INC16 RP0 ; dungeon_quest.c:4074      INC16 RP0
.org 0x3430
    JR +4 ; dungeon_quest.c:4075      JR L_438
.org 0x3432
    LDI16 RP0,0x0001 ; dungeon_quest.c:4077      LDI16 RP0,1
.org 0x3436
    OR R0,R1 ; dungeon_quest.c:4079      OR R0,R1
.org 0x3438
    BNE +30 ; dungeon_quest.c:4080      BNE L_435
.org 0x343A
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4082      LDXI16 RP0,[RP3+9]
.org 0x343D
    LDXI16 RP1,[RP3+11] ; dungeon_quest.c:4083      LDXI16 RP1,[RP3+11]
.org 0x3440
    CMP16 RP0,RP1 ; dungeon_quest.c:4084      CMP16 RP0,RP1
.org 0x3442
    LDI16 RP0,0x0001 ; dungeon_quest.c:4085      LDI16 RP0,1
.org 0x3446
    BEQ +4 ; dungeon_quest.c:4086      BEQ +4
.org 0x3448
    LDI16 RP0,0x0000 ; dungeon_quest.c:4087      LDI16 RP0,0
.org 0x344C
    OR R0,R1 ; dungeon_quest.c:4088      OR R0,R1
.org 0x344E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4089      LDI16 RP0,0
.org 0x3452
    BEQ +2 ; dungeon_quest.c:4090      BEQ +2
.org 0x3454
    INC16 RP0 ; dungeon_quest.c:4091      INC16 RP0
.org 0x3456
    JR +4 ; dungeon_quest.c:4092      JR L_436
.org 0x3458
    LDI16 RP0,0x0001 ; dungeon_quest.c:4094      LDI16 RP0,1
.org 0x345C
    OR R0,R1 ; dungeon_quest.c:4096      OR R0,R1
.org 0x345E
    BNE +3 ; dungeon_quest.c:4097      BNE +3
.org 0x3460
    JMP 0x35F9 ; dungeon_quest.c:4098      JMP L_433
.org 0x3463
    LDI16 RP0,0x0000 ; dungeon_quest.c:4099      LDI16 RP0,0x0000
.org 0x3467
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4100      STXI16 [RP3+13],RP0
.org 0x346A
    LDI16 RP0,0x0000 ; dungeon_quest.c:4101      LDI16 RP0,0x0000
.org 0x346E
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4102      STXI16 [RP3+15],RP0
.org 0x3471
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4103      LDXI16 RP0,[RP3+5]
.org 0x3474
    LDI16 RP1,0x0000 ; dungeon_quest.c:4104      LDI16 RP1,0x0000
.org 0x3478
    CMP16 RP0,RP1 ; dungeon_quest.c:4105      CMP16 RP0,RP1
.org 0x347A
    BLE +7 ; dungeon_quest.c:4106      BLE L_440
.org 0x347C
    LDI16 RP0,0x0001 ; dungeon_quest.c:4108      LDI16 RP0,0x0001
.org 0x3480
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4109      STXI16 [RP3+13],RP0
.org 0x3483
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4111      LDXI16 RP0,[RP3+5]
.org 0x3486
    LDI16 RP1,0x0000 ; dungeon_quest.c:4112      LDI16 RP1,0x0000
.org 0x348A
    CMP16 RP0,RP1 ; dungeon_quest.c:4113      CMP16 RP0,RP1
.org 0x348C
    BGE +7 ; dungeon_quest.c:4114      BGE L_442
.org 0x348E
    LDI16 RP0,0xFFFF ; dungeon_quest.c:4116      LDI16 RP0,0xFFFF
.org 0x3492
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4117      STXI16 [RP3+13],RP0
.org 0x3495
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4119      LDXI16 RP0,[RP3+7]
.org 0x3498
    LDI16 RP1,0x0000 ; dungeon_quest.c:4120      LDI16 RP1,0x0000
.org 0x349C
    CMP16 RP0,RP1 ; dungeon_quest.c:4121      CMP16 RP0,RP1
.org 0x349E
    BLE +7 ; dungeon_quest.c:4122      BLE L_444
.org 0x34A0
    LDI16 RP0,0x0001 ; dungeon_quest.c:4124      LDI16 RP0,0x0001
.org 0x34A4
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4125      STXI16 [RP3+15],RP0
.org 0x34A7
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4127      LDXI16 RP0,[RP3+7]
.org 0x34AA
    LDI16 RP1,0x0000 ; dungeon_quest.c:4128      LDI16 RP1,0x0000
.org 0x34AE
    CMP16 RP0,RP1 ; dungeon_quest.c:4129      CMP16 RP0,RP1
.org 0x34B0
    BGE +7 ; dungeon_quest.c:4130      BGE L_446
.org 0x34B2
    LDI16 RP0,0xFFFF ; dungeon_quest.c:4132      LDI16 RP0,0xFFFF
.org 0x34B6
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4133      STXI16 [RP3+15],RP0
.org 0x34B9
    LD R0,[0x8F28] ; dungeon_quest.c:4135      LD R0,[c_7078]
.org 0x34BD
    LDI R1,0x00 ; dungeon_quest.c:4136      LDI R1,0
.org 0x34C0
    LDI R1,0x00 ; dungeon_quest.c:4137      LDI R1,0
.org 0x34C3
    STXI [RP3+3],R0 ; dungeon_quest.c:4138      STXI [RP3+3],R0
.org 0x34C6
    LD R0,[0x8F29] ; dungeon_quest.c:4139      LD R0,[c_7079]
.org 0x34CA
    LDI R1,0x00 ; dungeon_quest.c:4140      LDI R1,0
.org 0x34CD
    LDI R1,0x00 ; dungeon_quest.c:4141      LDI R1,0
.org 0x34D0
    STXI [RP3+4],R0 ; dungeon_quest.c:4142      STXI [RP3+4],R0
.org 0x34D3
    LDI16 RP0,0x0001 ; dungeon_quest.c:4143      LDI16 RP0,0x0001
.org 0x34D7
    LDI R1,0x00 ; dungeon_quest.c:4144      LDI R1,0
.org 0x34DA
    STXI [RP3+2],R0 ; dungeon_quest.c:4145      STXI [RP3+2],R0
.org 0x34DD
    LDXI R0,[RP3+3] ; dungeon_quest.c:4147      LDXI R0,[RP3+3]
.org 0x34E0
    LDI R1,0x00 ; dungeon_quest.c:4148      LDI R1,0
.org 0x34E3
    PUSH16 RP0 ; dungeon_quest.c:4149      PUSH16 RP0
.org 0x34E5
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4150      LDI16 RP0,c_6578
.org 0x34E9
    LDXI R2,[RP3+0] ; dungeon_quest.c:4151      LDXI R2,[RP3+0]
.org 0x34EC
    LDI R3,0x00 ; dungeon_quest.c:4152      LDI R3,0
.org 0x34EF
    ADD16 RP0,RP1 ; dungeon_quest.c:4153      ADD16 RP0,RP1
.org 0x34F1
    LDX R0,[RP0] ; dungeon_quest.c:4154      LDX R0,[RP0]
.org 0x34F3
    LDI R1,0x00 ; dungeon_quest.c:4155      LDI R1,0
.org 0x34F6
    MOV16 RP1,RP0 ; dungeon_quest.c:4156      MOV16 RP1,RP0
.org 0x34F8
    POP16 RP0 ; dungeon_quest.c:4157      POP16 RP0
.org 0x34FA
    CMP16 RP0,RP1 ; dungeon_quest.c:4158      CMP16 RP0,RP1
.org 0x34FC
    BNE +53 ; dungeon_quest.c:4159      BNE L_452
.org 0x34FE
    LDXI R0,[RP3+4] ; dungeon_quest.c:4161      LDXI R0,[RP3+4]
.org 0x3501
    LDI R1,0x00 ; dungeon_quest.c:4162      LDI R1,0
.org 0x3504
    PUSH16 RP0 ; dungeon_quest.c:4163      PUSH16 RP0
.org 0x3506
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4164      LDI16 RP0,c_6579
.org 0x350A
    LDXI R2,[RP3+0] ; dungeon_quest.c:4165      LDXI R2,[RP3+0]
.org 0x350D
    LDI R3,0x00 ; dungeon_quest.c:4166      LDI R3,0
.org 0x3510
    ADD16 RP0,RP1 ; dungeon_quest.c:4167      ADD16 RP0,RP1
.org 0x3512
    LDX R0,[RP0] ; dungeon_quest.c:4168      LDX R0,[RP0]
.org 0x3514
    LDI R1,0x00 ; dungeon_quest.c:4169      LDI R1,0
.org 0x3517
    MOV16 RP1,RP0 ; dungeon_quest.c:4170      MOV16 RP1,RP0
.org 0x3519
    POP16 RP0 ; dungeon_quest.c:4171      POP16 RP0
.org 0x351B
    CMP16 RP0,RP1 ; dungeon_quest.c:4172      CMP16 RP0,RP1
.org 0x351D
    LDI16 RP0,0x0001 ; dungeon_quest.c:4173      LDI16 RP0,1
.org 0x3521
    BNE +4 ; dungeon_quest.c:4174      BNE +4
.org 0x3523
    LDI16 RP0,0x0000 ; dungeon_quest.c:4175      LDI16 RP0,0
.org 0x3527
    OR R0,R1 ; dungeon_quest.c:4176      OR R0,R1
.org 0x3529
    LDI16 RP0,0x0000 ; dungeon_quest.c:4177      LDI16 RP0,0
.org 0x352D
    BEQ +2 ; dungeon_quest.c:4178      BEQ +2
.org 0x352F
    INC16 RP0 ; dungeon_quest.c:4179      INC16 RP0
.org 0x3531
    JR +4 ; dungeon_quest.c:4180      JR L_453
.org 0x3533
    LDI16 RP0,0x0001 ; dungeon_quest.c:4182      LDI16 RP0,1
.org 0x3537
    OR R0,R1 ; dungeon_quest.c:4184      OR R0,R1
.org 0x3539
    BNE +3 ; dungeon_quest.c:4185      BNE +3
.org 0x353B
    JMP 0x35F9 ; dungeon_quest.c:4186      JMP L_451
.org 0x353E
    LDXI R0,[RP3+3] ; dungeon_quest.c:4187      LDXI R0,[RP3+3]
.org 0x3541
    LDI R1,0x00 ; dungeon_quest.c:4188      LDI R1,0
.org 0x3544
    LDXI16 RP1,[RP3+13] ; dungeon_quest.c:4189      LDXI16 RP1,[RP3+13]
.org 0x3547
    ADD16 RP0,RP1 ; dungeon_quest.c:4190      ADD16 RP0,RP1
.org 0x3549
    LDI R1,0x00 ; dungeon_quest.c:4191      LDI R1,0
.org 0x354C
    LDI R1,0x00 ; dungeon_quest.c:4192      LDI R1,0
.org 0x354F
    STXI [RP3+3],R0 ; dungeon_quest.c:4193      STXI [RP3+3],R0
.org 0x3552
    LDXI R0,[RP3+4] ; dungeon_quest.c:4194      LDXI R0,[RP3+4]
.org 0x3555
    LDI R1,0x00 ; dungeon_quest.c:4195      LDI R1,0
.org 0x3558
    LDXI16 RP1,[RP3+15] ; dungeon_quest.c:4196      LDXI16 RP1,[RP3+15]
.org 0x355B
    ADD16 RP0,RP1 ; dungeon_quest.c:4197      ADD16 RP0,RP1
.org 0x355D
    LDI R1,0x00 ; dungeon_quest.c:4198      LDI R1,0
.org 0x3560
    LDI R1,0x00 ; dungeon_quest.c:4199      LDI R1,0
.org 0x3563
    STXI [RP3+4],R0 ; dungeon_quest.c:4200      STXI [RP3+4],R0
.org 0x3566
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4201      LDI16 RP0,c_776F726C64
.org 0x356A
    PUSH16 RP0 ; dungeon_quest.c:4202      PUSH16 RP0
.org 0x356C
    LDXI R0,[RP3+3] ; dungeon_quest.c:4203      LDXI R0,[RP3+3]
.org 0x356F
    LDI R1,0x00 ; dungeon_quest.c:4204      LDI R1,0
.org 0x3572
    LDI R1,0x00 ; dungeon_quest.c:4205      LDI R1,0
.org 0x3575
    PUSH16 RP0 ; dungeon_quest.c:4206      PUSH16 RP0
.org 0x3577
    LDXI R0,[RP3+4] ; dungeon_quest.c:4207      LDXI R0,[RP3+4]
.org 0x357A
    LDI R1,0x00 ; dungeon_quest.c:4208      LDI R1,0
.org 0x357D
    LDI R1,0x00 ; dungeon_quest.c:4209      LDI R1,0
.org 0x3580
    PUSH16 RP0 ; dungeon_quest.c:4210      PUSH16 RP0
.org 0x3582
    CALL 0x14E2 ; dungeon_quest.c:4211      CALL c_706F73
.org 0x3585
    ADJSP +4 ; dungeon_quest.c:4212      ADJSP +4
.org 0x3587
    MOV16 RP1,RP0 ; dungeon_quest.c:4213      MOV16 RP1,RP0
.org 0x3589
    POP16 RP0 ; dungeon_quest.c:4214      POP16 RP0
.org 0x358B
    ADD16 RP0,RP1 ; dungeon_quest.c:4215      ADD16 RP0,RP1
.org 0x358D
    LDX R0,[RP0] ; dungeon_quest.c:4216      LDX R0,[RP0]
.org 0x358F
    LDI R1,0x00 ; dungeon_quest.c:4217      LDI R1,0
.org 0x3592
    LDI16 RP1,0x0023 ; dungeon_quest.c:4218      LDI16 RP1,0x0023
.org 0x3596
    CMP16 RP0,RP1 ; dungeon_quest.c:4219      CMP16 RP0,RP1
.org 0x3598
    BEQ +72 ; dungeon_quest.c:4220      BEQ L_457
.org 0x359A
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4222      LDI16 RP0,c_776F726C64
.org 0x359E
    PUSH16 RP0 ; dungeon_quest.c:4223      PUSH16 RP0
.org 0x35A0
    LDXI R0,[RP3+3] ; dungeon_quest.c:4224      LDXI R0,[RP3+3]
.org 0x35A3
    LDI R1,0x00 ; dungeon_quest.c:4225      LDI R1,0
.org 0x35A6
    LDI R1,0x00 ; dungeon_quest.c:4226      LDI R1,0
.org 0x35A9
    PUSH16 RP0 ; dungeon_quest.c:4227      PUSH16 RP0
.org 0x35AB
    LDXI R0,[RP3+4] ; dungeon_quest.c:4228      LDXI R0,[RP3+4]
.org 0x35AE
    LDI R1,0x00 ; dungeon_quest.c:4229      LDI R1,0
.org 0x35B1
    LDI R1,0x00 ; dungeon_quest.c:4230      LDI R1,0
.org 0x35B4
    PUSH16 RP0 ; dungeon_quest.c:4231      PUSH16 RP0
.org 0x35B6
    CALL 0x14E2 ; dungeon_quest.c:4232      CALL c_706F73
.org 0x35B9
    ADJSP +4 ; dungeon_quest.c:4233      ADJSP +4
.org 0x35BB
    MOV16 RP1,RP0 ; dungeon_quest.c:4234      MOV16 RP1,RP0
.org 0x35BD
    POP16 RP0 ; dungeon_quest.c:4235      POP16 RP0
.org 0x35BF
    ADD16 RP0,RP1 ; dungeon_quest.c:4236      ADD16 RP0,RP1
.org 0x35C1
    LDX R0,[RP0] ; dungeon_quest.c:4237      LDX R0,[RP0]
.org 0x35C3
    LDI R1,0x00 ; dungeon_quest.c:4238      LDI R1,0
.org 0x35C6
    LDI16 RP1,0x0045 ; dungeon_quest.c:4239      LDI16 RP1,0x0045
.org 0x35CA
    CMP16 RP0,RP1 ; dungeon_quest.c:4240      CMP16 RP0,RP1
.org 0x35CC
    LDI16 RP0,0x0001 ; dungeon_quest.c:4241      LDI16 RP0,1
.org 0x35D0
    BEQ +4 ; dungeon_quest.c:4242      BEQ +4
.org 0x35D2
    LDI16 RP0,0x0000 ; dungeon_quest.c:4243      LDI16 RP0,0
.org 0x35D6
    OR R0,R1 ; dungeon_quest.c:4244      OR R0,R1
.org 0x35D8
    LDI16 RP0,0x0000 ; dungeon_quest.c:4245      LDI16 RP0,0
.org 0x35DC
    BEQ +2 ; dungeon_quest.c:4246      BEQ +2
.org 0x35DE
    INC16 RP0 ; dungeon_quest.c:4247      INC16 RP0
.org 0x35E0
    JR +4 ; dungeon_quest.c:4248      JR L_458
.org 0x35E2
    LDI16 RP0,0x0001 ; dungeon_quest.c:4250      LDI16 RP0,1
.org 0x35E6
    OR R0,R1 ; dungeon_quest.c:4252      OR R0,R1
.org 0x35E8
    BEQ +12 ; dungeon_quest.c:4253      BEQ L_455
.org 0x35EA
    LDI16 RP0,0x0000 ; dungeon_quest.c:4255      LDI16 RP0,0x0000
.org 0x35EE
    LDI R1,0x00 ; dungeon_quest.c:4256      LDI R1,0
.org 0x35F1
    STXI [RP3+2],R0 ; dungeon_quest.c:4257      STXI [RP3+2],R0
.org 0x35F4
    JR +3 ; dungeon_quest.c:4258      JR L_451
.org 0x35F6
    JMP 0x34DD ; dungeon_quest.c:4263      JMP L_449
.org 0x35F9
    LDXI16 RP0,[RP3+17] ; dungeon_quest.c:4268      LDXI16 RP0,[RP3+17]
.org 0x35FC
    STXI16 [RP3+19],RP0 ; dungeon_quest.c:4269      STXI16 [RP3+19],RP0
.org 0x35FF
    LDXI R0,[RP3+2] ; dungeon_quest.c:4270      LDXI R0,[RP3+2]
.org 0x3602
    LDI R1,0x00 ; dungeon_quest.c:4271      LDI R1,0
.org 0x3605
    OR R0,R1 ; dungeon_quest.c:4272      OR R0,R1
.org 0x3607
    LDI16 RP0,0x0000 ; dungeon_quest.c:4273      LDI16 RP0,0
.org 0x360B
    BNE +2 ; dungeon_quest.c:4274      BNE +2
.org 0x360D
    INC16 RP0 ; dungeon_quest.c:4275      INC16 RP0
.org 0x360F
    OR R0,R1 ; dungeon_quest.c:4276      OR R0,R1
.org 0x3611
    BEQ +12 ; dungeon_quest.c:4277      BEQ L_460
.org 0x3613
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4279      LDXI16 RP0,[RP3+19]
.org 0x3616
    LDI16 RP1,0x0064 ; dungeon_quest.c:4280      LDI16 RP1,0x0064
.org 0x361A
    ADD16 RP0,RP1 ; dungeon_quest.c:4281      ADD16 RP0,RP1
.org 0x361C
    STXI16 [RP3+19],RP0 ; dungeon_quest.c:4282      STXI16 [RP3+19],RP0
.org 0x361F
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4284      LDXI16 RP0,[RP3+19]
.org 0x3622
    LDXI16 RP1,[RP3+21] ; dungeon_quest.c:4285      LDXI16 RP1,[RP3+21]
.org 0x3625
    CMP16 RP0,RP1 ; dungeon_quest.c:4286      CMP16 RP0,RP1
.org 0x3627
    BGE +18 ; dungeon_quest.c:4287      BGE L_462
.org 0x3629
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4289      LDXI16 RP0,[RP3+19]
.org 0x362C
    STXI16 [RP3+21],RP0 ; dungeon_quest.c:4290      STXI16 [RP3+21],RP0
.org 0x362F
    LDXI R0,[RP3+0] ; dungeon_quest.c:4291      LDXI R0,[RP3+0]
.org 0x3632
    LDI R1,0x00 ; dungeon_quest.c:4292      LDI R1,0
.org 0x3635
    LDI R1,0x00 ; dungeon_quest.c:4293      LDI R1,0
.org 0x3638
    STXI [RP3+1],R0 ; dungeon_quest.c:4294      STXI [RP3+1],R0
.org 0x363B
    LDXI R0,[RP3+0] ; dungeon_quest.c:4299      LDXI R0,[RP3+0]
.org 0x363E
    LDI R1,0x00 ; dungeon_quest.c:4300      LDI R1,0
.org 0x3641
    INC16 RP0 ; dungeon_quest.c:4301      INC16 RP0
.org 0x3643
    LDI R1,0x00 ; dungeon_quest.c:4302      LDI R1,0
.org 0x3646
    STXI [RP3+0],R0 ; dungeon_quest.c:4303      STXI [RP3+0],R0
.org 0x3649
    JMP 0x334C ; dungeon_quest.c:4304      JMP L_423
.org 0x364C
    LDXI R0,[RP3+1] ; dungeon_quest.c:4307      LDXI R0,[RP3+1]
.org 0x364F
    LDI R1,0x00 ; dungeon_quest.c:4308      LDI R1,0
.org 0x3652
    LDI R1,0x00 ; dungeon_quest.c:4309      LDI R1,0
.org 0x3655
    JR +4 ; dungeon_quest.c:4310      JR L_405
.org 0x3657
    LDI16 RP0,0x0000 ; dungeon_quest.c:4312      LDI16 RP0,0
.org 0x365B
    LDI16 RP1,0x0017 ; dungeon_quest.c:4314      LDI16 RP1,23
.org 0x365F
    ADD16 RP3,RP1 ; dungeon_quest.c:4315      ADD16 RP3,RP1
.org 0x3661
    RET ; dungeon_quest.c:4316      RET
.org 0x3662
    LDI16 RP1,0x0008 ; dungeon_quest.c:4320      LDI16 RP1,8
.org 0x3666
    SUB16 RP3,RP1 ; dungeon_quest.c:4321      SUB16 RP3,RP1
.org 0x3668
    LDI16 RP1,0xA000 ; dungeon_quest.c:4322      LDI16 RP1,0xA000
.org 0x366C
    CMP16 RP3,RP1 ; dungeon_quest.c:4323      CMP16 RP3,RP1
.org 0x366E
    BHS +3 ; dungeon_quest.c:4324      BHS +3
.org 0x3670
    JMP 0x46CB ; dungeon_quest.c:4325      JMP __frame_fault
.org 0x3673
    LD R0,[0x8F55] ; dungeon_quest.c:4328      LD R0,[c_666972655F64656C6179]
.org 0x3677
    LDI R1,0x00 ; dungeon_quest.c:4329      LDI R1,0
.org 0x367A
    OR R0,R1 ; dungeon_quest.c:4330      OR R0,R1
.org 0x367C
    BEQ +7 ; dungeon_quest.c:4331      BEQ L_469
.org 0x367E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4333      LDI16 RP0,0
.org 0x3682
    JMP 0x3770 ; dungeon_quest.c:4334      JMP L_465
.org 0x3685
    LDI16 RP0,0x0000 ; dungeon_quest.c:4336      LDI16 RP0,0x0000
.org 0x3689
    LDI R1,0x00 ; dungeon_quest.c:4337      LDI R1,0
.org 0x368C
    STXI [RP3+0],R0 ; dungeon_quest.c:4338      STXI [RP3+0],R0
.org 0x368F
    LDXI R0,[RP3+0] ; dungeon_quest.c:4340      LDXI R0,[RP3+0]
.org 0x3692
    LDI R1,0x00 ; dungeon_quest.c:4341      LDI R1,0
.org 0x3695
    LDI16 RP1,0x0004 ; dungeon_quest.c:4342      LDI16 RP1,0x0004
.org 0x3699
    CMP16 RP0,RP1 ; dungeon_quest.c:4343      CMP16 RP0,RP1
.org 0x369B
    BLT +3 ; dungeon_quest.c:4344      BLT +3
.org 0x369D
    JMP 0x376C ; dungeon_quest.c:4345      JMP L_474
.org 0x36A0
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4346      LDI16 RP0,c_616374697665
.org 0x36A4
    LDXI R2,[RP3+0] ; dungeon_quest.c:4347      LDXI R2,[RP3+0]
.org 0x36A7
    LDI R3,0x00 ; dungeon_quest.c:4348      LDI R3,0
.org 0x36AA
    ADD16 RP0,RP1 ; dungeon_quest.c:4349      ADD16 RP0,RP1
.org 0x36AC
    LDX R0,[RP0] ; dungeon_quest.c:4350      LDX R0,[RP0]
.org 0x36AE
    LDI R1,0x00 ; dungeon_quest.c:4351      LDI R1,0
.org 0x36B1
    OR R0,R1 ; dungeon_quest.c:4352      OR R0,R1
.org 0x36B3
    LDI16 RP0,0x0000 ; dungeon_quest.c:4353      LDI16 RP0,0
.org 0x36B7
    BNE +2 ; dungeon_quest.c:4354      BNE +2
.org 0x36B9
    INC16 RP0 ; dungeon_quest.c:4355      INC16 RP0
.org 0x36BB
    OR R0,R1 ; dungeon_quest.c:4356      OR R0,R1
.org 0x36BD
    BNE +3 ; dungeon_quest.c:4357      BNE +3
.org 0x36BF
    JMP 0x375B ; dungeon_quest.c:4358      JMP L_475
.org 0x36C2
    LDI16 RP0,0x8F44 ; dungeon_quest.c:4359      LDI16 RP0,c_6278
.org 0x36C6
    LDXI R2,[RP3+0] ; dungeon_quest.c:4360      LDXI R2,[RP3+0]
.org 0x36C9
    LDI R3,0x00 ; dungeon_quest.c:4361      LDI R3,0
.org 0x36CC
    ADD16 RP0,RP1 ; dungeon_quest.c:4362      ADD16 RP0,RP1
.org 0x36CE
    PUSH16 RP0 ; dungeon_quest.c:4363      PUSH16 RP0
.org 0x36D0
    LD R0,[0x8F28] ; dungeon_quest.c:4364      LD R0,[c_7078]
.org 0x36D4
    LDI R1,0x00 ; dungeon_quest.c:4365      LDI R1,0
.org 0x36D7
    LDI R1,0x00 ; dungeon_quest.c:4366      LDI R1,0
.org 0x36DA
    POP16 RP1 ; dungeon_quest.c:4367      POP16 RP1
.org 0x36DC
    STX [RP1],R0 ; dungeon_quest.c:4368      STX [RP1],R0
.org 0x36DE
    LDI16 RP0,0x8F48 ; dungeon_quest.c:4369      LDI16 RP0,c_6279
.org 0x36E2
    LDXI R2,[RP3+0] ; dungeon_quest.c:4370      LDXI R2,[RP3+0]
.org 0x36E5
    LDI R3,0x00 ; dungeon_quest.c:4371      LDI R3,0
.org 0x36E8
    ADD16 RP0,RP1 ; dungeon_quest.c:4372      ADD16 RP0,RP1
.org 0x36EA
    PUSH16 RP0 ; dungeon_quest.c:4373      PUSH16 RP0
.org 0x36EC
    LD R0,[0x8F29] ; dungeon_quest.c:4374      LD R0,[c_7079]
.org 0x36F0
    LDI R1,0x00 ; dungeon_quest.c:4375      LDI R1,0
.org 0x36F3
    LDI R1,0x00 ; dungeon_quest.c:4376      LDI R1,0
.org 0x36F6
    POP16 RP1 ; dungeon_quest.c:4377      POP16 RP1
.org 0x36F8
    STX [RP1],R0 ; dungeon_quest.c:4378      STX [RP1],R0
.org 0x36FA
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4379      LDI16 RP0,c_6264
.org 0x36FE
    LDXI R2,[RP3+0] ; dungeon_quest.c:4380      LDXI R2,[RP3+0]
.org 0x3701
    LDI R3,0x00 ; dungeon_quest.c:4381      LDI R3,0
.org 0x3704
    ADD16 RP0,RP1 ; dungeon_quest.c:4382      ADD16 RP0,RP1
.org 0x3706
    PUSH16 RP0 ; dungeon_quest.c:4383      PUSH16 RP0
.org 0x3708
    LD R0,[0x8F54] ; dungeon_quest.c:4384      LD R0,[c_666163696E67]
.org 0x370C
    LDI R1,0x00 ; dungeon_quest.c:4385      LDI R1,0
.org 0x370F
    LDI R1,0x00 ; dungeon_quest.c:4386      LDI R1,0
.org 0x3712
    POP16 RP1 ; dungeon_quest.c:4387      POP16 RP1
.org 0x3714
    STX [RP1],R0 ; dungeon_quest.c:4388      STX [RP1],R0
.org 0x3716
    LDI16 RP0,0x8F61 ; dungeon_quest.c:4389      LDI16 RP0,c_62746172676574
.org 0x371A
    LDXI R2,[RP3+0] ; dungeon_quest.c:4390      LDXI R2,[RP3+0]
.org 0x371D
    LDI R3,0x00 ; dungeon_quest.c:4391      LDI R3,0
.org 0x3720
    ADD16 RP0,RP1 ; dungeon_quest.c:4392      ADD16 RP0,RP1
.org 0x3722
    PUSH16 RP0 ; dungeon_quest.c:4393      PUSH16 RP0
.org 0x3724
    CALL 0x3320 ; dungeon_quest.c:4394      CALL c_61696D
.org 0x3727
    LDI R1,0x00 ; dungeon_quest.c:4395      LDI R1,0
.org 0x372A
    POP16 RP1 ; dungeon_quest.c:4396      POP16 RP1
.org 0x372C
    STX [RP1],R0 ; dungeon_quest.c:4397      STX [RP1],R0
.org 0x372E
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4398      LDI16 RP0,c_616374697665
.org 0x3732
    LDXI R2,[RP3+0] ; dungeon_quest.c:4399      LDXI R2,[RP3+0]
.org 0x3735
    LDI R3,0x00 ; dungeon_quest.c:4400      LDI R3,0
.org 0x3738
    ADD16 RP0,RP1 ; dungeon_quest.c:4401      ADD16 RP0,RP1
.org 0x373A
    PUSH16 RP0 ; dungeon_quest.c:4402      PUSH16 RP0
.org 0x373C
    LDI16 RP0,0x0001 ; dungeon_quest.c:4403      LDI16 RP0,0x0001
.org 0x3740
    LDI R1,0x00 ; dungeon_quest.c:4404      LDI R1,0
.org 0x3743
    POP16 RP1 ; dungeon_quest.c:4405      POP16 RP1
.org 0x3745
    STX [RP1],R0 ; dungeon_quest.c:4406      STX [RP1],R0
.org 0x3747
    LDI16 RP0,0x000A ; dungeon_quest.c:4407      LDI16 RP0,0x000A
.org 0x374B
    LDI R1,0x00 ; dungeon_quest.c:4408      LDI R1,0
.org 0x374E
    ST [0x8F55],R0 ; dungeon_quest.c:4409      ST [c_666972655F64656C6179+0],R0
.org 0x3752
    CALL 0x1F87 ; dungeon_quest.c:4410      CALL c_73686F74
.org 0x3755
    LDI16 RP0,0x0000 ; dungeon_quest.c:4411      LDI16 RP0,0
.org 0x3759
    JR +21 ; dungeon_quest.c:4412      JR L_465
.org 0x375B
    LDXI R0,[RP3+0] ; dungeon_quest.c:4416      LDXI R0,[RP3+0]
.org 0x375E
    LDI R1,0x00 ; dungeon_quest.c:4417      LDI R1,0
.org 0x3761
    INC16 RP0 ; dungeon_quest.c:4418      INC16 RP0
.org 0x3763
    LDI R1,0x00 ; dungeon_quest.c:4419      LDI R1,0
.org 0x3766
    STXI [RP3+0],R0 ; dungeon_quest.c:4420      STXI [RP3+0],R0
.org 0x3769
    JMP 0x368F ; dungeon_quest.c:4421      JMP L_472
.org 0x376C
    LDI16 RP0,0x0000 ; dungeon_quest.c:4425      LDI16 RP0,0
.org 0x3770
    LDI16 RP1,0x0008 ; dungeon_quest.c:4427      LDI16 RP1,8
.org 0x3774
    ADD16 RP3,RP1 ; dungeon_quest.c:4428      ADD16 RP3,RP1
.org 0x3776
    RET ; dungeon_quest.c:4429      RET
.org 0x3777
    LDI16 RP1,0x000C ; dungeon_quest.c:4433      LDI16 RP1,12
.org 0x377B
    SUB16 RP3,RP1 ; dungeon_quest.c:4434      SUB16 RP3,RP1
.org 0x377D
    LDI16 RP1,0xA000 ; dungeon_quest.c:4435      LDI16 RP1,0xA000
.org 0x3781
    CMP16 RP3,RP1 ; dungeon_quest.c:4436      CMP16 RP3,RP1
.org 0x3783
    BHS +3 ; dungeon_quest.c:4437      BHS +3
.org 0x3785
    JMP 0x46CB ; dungeon_quest.c:4438      JMP __frame_fault
.org 0x3788
    LDI16 RP0,0x0000 ; dungeon_quest.c:4448      LDI16 RP0,0x0000
.org 0x378C
    LDI R1,0x00 ; dungeon_quest.c:4449      LDI R1,0
.org 0x378F
    STXI [RP3+0],R0 ; dungeon_quest.c:4450      STXI [RP3+0],R0
.org 0x3792
    LDXI R0,[RP3+0] ; dungeon_quest.c:4452      LDXI R0,[RP3+0]
.org 0x3795
    LDI R1,0x00 ; dungeon_quest.c:4453      LDI R1,0
.org 0x3798
    LDI16 RP1,0x0004 ; dungeon_quest.c:4454      LDI16 RP1,0x0004
.org 0x379C
    CMP16 RP0,RP1 ; dungeon_quest.c:4455      CMP16 RP0,RP1
.org 0x379E
    BLT +3 ; dungeon_quest.c:4456      BLT +3
.org 0x37A0
    JMP 0x3DA2 ; dungeon_quest.c:4457      JMP L_491
.org 0x37A3
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4459      LDI16 RP0,c_616374697665
.org 0x37A7
    LDXI R2,[RP3+0] ; dungeon_quest.c:4460      LDXI R2,[RP3+0]
.org 0x37AA
    LDI R3,0x00 ; dungeon_quest.c:4461      LDI R3,0
.org 0x37AD
    ADD16 RP0,RP1 ; dungeon_quest.c:4462      ADD16 RP0,RP1
.org 0x37AF
    LDX R0,[RP0] ; dungeon_quest.c:4463      LDX R0,[RP0]
.org 0x37B1
    LDI R1,0x00 ; dungeon_quest.c:4464      LDI R1,0
.org 0x37B4
    OR R0,R1 ; dungeon_quest.c:4465      OR R0,R1
.org 0x37B6
    LDI16 RP0,0x0000 ; dungeon_quest.c:4466      LDI16 RP0,0
.org 0x37BA
    BNE +2 ; dungeon_quest.c:4467      BNE +2
.org 0x37BC
    INC16 RP0 ; dungeon_quest.c:4468      INC16 RP0
.org 0x37BE
    OR R0,R1 ; dungeon_quest.c:4469      OR R0,R1
.org 0x37C0
    BEQ +3 ; dungeon_quest.c:4470      BEQ L_493
.org 0x37C2
    JMP 0x3D91 ; dungeon_quest.c:4472      JMP L_490
.org 0x37C5
    LDI16 RP0,0x8F44 ; dungeon_quest.c:4475      LDI16 RP0,c_6278
.org 0x37C9
    LDXI R2,[RP3+0] ; dungeon_quest.c:4476      LDXI R2,[RP3+0]
.org 0x37CC
    LDI R3,0x00 ; dungeon_quest.c:4477      LDI R3,0
.org 0x37CF
    ADD16 RP0,RP1 ; dungeon_quest.c:4478      ADD16 RP0,RP1
.org 0x37D1
    LDX R0,[RP0] ; dungeon_quest.c:4479      LDX R0,[RP0]
.org 0x37D3
    LDI R1,0x00 ; dungeon_quest.c:4480      LDI R1,0
.org 0x37D6
    LDI R1,0x00 ; dungeon_quest.c:4481      LDI R1,0
.org 0x37D9
    STXI [RP3+3],R0 ; dungeon_quest.c:4482      STXI [RP3+3],R0
.org 0x37DC
    LDI16 RP0,0x8F48 ; dungeon_quest.c:4483      LDI16 RP0,c_6279
.org 0x37E0
    LDXI R2,[RP3+0] ; dungeon_quest.c:4484      LDXI R2,[RP3+0]
.org 0x37E3
    LDI R3,0x00 ; dungeon_quest.c:4485      LDI R3,0
.org 0x37E6
    ADD16 RP0,RP1 ; dungeon_quest.c:4486      ADD16 RP0,RP1
.org 0x37E8
    LDX R0,[RP0] ; dungeon_quest.c:4487      LDX R0,[RP0]
.org 0x37EA
    LDI R1,0x00 ; dungeon_quest.c:4488      LDI R1,0
.org 0x37ED
    LDI R1,0x00 ; dungeon_quest.c:4489      LDI R1,0
.org 0x37F0
    STXI [RP3+4],R0 ; dungeon_quest.c:4490      STXI [RP3+4],R0
.org 0x37F3
    LDXI R0,[RP3+3] ; dungeon_quest.c:4491      LDXI R0,[RP3+3]
.org 0x37F6
    LDI R1,0x00 ; dungeon_quest.c:4492      LDI R1,0
.org 0x37F9
    LDI R1,0x00 ; dungeon_quest.c:4493      LDI R1,0
.org 0x37FC
    STXI [RP3+1],R0 ; dungeon_quest.c:4494      STXI [RP3+1],R0
.org 0x37FF
    LDXI R0,[RP3+4] ; dungeon_quest.c:4495      LDXI R0,[RP3+4]
.org 0x3802
    LDI R1,0x00 ; dungeon_quest.c:4496      LDI R1,0
.org 0x3805
    LDI R1,0x00 ; dungeon_quest.c:4497      LDI R1,0
.org 0x3808
    STXI [RP3+2],R0 ; dungeon_quest.c:4498      STXI [RP3+2],R0
.org 0x380B
    LDXI R0,[RP3+1] ; dungeon_quest.c:4499      LDXI R0,[RP3+1]
.org 0x380E
    LDI R1,0x00 ; dungeon_quest.c:4500      LDI R1,0
.org 0x3811
    LDI R1,0x00 ; dungeon_quest.c:4501      LDI R1,0
.org 0x3814
    PUSH16 RP0 ; dungeon_quest.c:4502      PUSH16 RP0
.org 0x3816
    LDXI R0,[RP3+2] ; dungeon_quest.c:4503      LDXI R0,[RP3+2]
.org 0x3819
    LDI R1,0x00 ; dungeon_quest.c:4504      LDI R1,0
.org 0x381C
    LDI R1,0x00 ; dungeon_quest.c:4505      LDI R1,0
.org 0x381F
    PUSH16 RP0 ; dungeon_quest.c:4506      PUSH16 RP0
.org 0x3821
    CALL 0x2C61 ; dungeon_quest.c:4507      CALL c_656E656D795F6174
.org 0x3824
    ADJSP +4 ; dungeon_quest.c:4508      ADJSP +4
.org 0x3826
    LDI R1,0x00 ; dungeon_quest.c:4509      LDI R1,0
.org 0x3829
    STXI [RP3+5],R0 ; dungeon_quest.c:4510      STXI [RP3+5],R0
.org 0x382C
    LDXI R0,[RP3+5] ; dungeon_quest.c:4511      LDXI R0,[RP3+5]
.org 0x382F
    LDI R1,0x00 ; dungeon_quest.c:4512      LDI R1,0
.org 0x3832
    LDI16 RP1,0x00FF ; dungeon_quest.c:4513      LDI16 RP1,0x00FF
.org 0x3836
    CMP16 RP0,RP1 ; dungeon_quest.c:4514      CMP16 RP0,RP1
.org 0x3838
    BNE +3 ; dungeon_quest.c:4515      BNE +3
.org 0x383A
    JMP 0x38CD ; dungeon_quest.c:4516      JMP L_495
.org 0x383D
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4517      LDI16 RP0,c_616374697665
.org 0x3841
    LDXI R2,[RP3+0] ; dungeon_quest.c:4518      LDXI R2,[RP3+0]
.org 0x3844
    LDI R3,0x00 ; dungeon_quest.c:4519      LDI R3,0
.org 0x3847
    ADD16 RP0,RP1 ; dungeon_quest.c:4520      ADD16 RP0,RP1
.org 0x3849
    PUSH16 RP0 ; dungeon_quest.c:4521      PUSH16 RP0
.org 0x384B
    LDI16 RP0,0x0000 ; dungeon_quest.c:4522      LDI16 RP0,0x0000
.org 0x384F
    LDI R1,0x00 ; dungeon_quest.c:4523      LDI R1,0
.org 0x3852
    POP16 RP1 ; dungeon_quest.c:4524      POP16 RP1
.org 0x3854
    STX [RP1],R0 ; dungeon_quest.c:4525      STX [RP1],R0
.org 0x3856
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4526      LDI16 RP0,c_6568
.org 0x385A
    LDXI R2,[RP3+5] ; dungeon_quest.c:4527      LDXI R2,[RP3+5]
.org 0x385D
    LDI R3,0x00 ; dungeon_quest.c:4528      LDI R3,0
.org 0x3860
    ADD16 RP0,RP1 ; dungeon_quest.c:4529      ADD16 RP0,RP1
.org 0x3862
    PUSH16 RP0 ; dungeon_quest.c:4530      PUSH16 RP0
.org 0x3864
    LDX R0,[RP0] ; dungeon_quest.c:4531      LDX R0,[RP0]
.org 0x3866
    LDI R1,0x00 ; dungeon_quest.c:4532      LDI R1,0
.org 0x3869
    DEC16 RP0 ; dungeon_quest.c:4533      DEC16 RP0
.org 0x386B
    LDI R1,0x00 ; dungeon_quest.c:4534      LDI R1,0
.org 0x386E
    POP16 RP1 ; dungeon_quest.c:4535      POP16 RP1
.org 0x3870
    STX [RP1],R0 ; dungeon_quest.c:4536      STX [RP1],R0
.org 0x3872
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4537      LDI16 RP0,c_6568
.org 0x3876
    LDXI R2,[RP3+5] ; dungeon_quest.c:4538      LDXI R2,[RP3+5]
.org 0x3879
    LDI R3,0x00 ; dungeon_quest.c:4539      LDI R3,0
.org 0x387C
    ADD16 RP0,RP1 ; dungeon_quest.c:4540      ADD16 RP0,RP1
.org 0x387E
    LDX R0,[RP0] ; dungeon_quest.c:4541      LDX R0,[RP0]
.org 0x3880
    LDI R1,0x00 ; dungeon_quest.c:4542      LDI R1,0
.org 0x3883
    OR R0,R1 ; dungeon_quest.c:4543      OR R0,R1
.org 0x3885
    LDI16 RP0,0x0000 ; dungeon_quest.c:4544      LDI16 RP0,0
.org 0x3889
    BNE +2 ; dungeon_quest.c:4545      BNE +2
.org 0x388B
    INC16 RP0 ; dungeon_quest.c:4546      INC16 RP0
.org 0x388D
    OR R0,R1 ; dungeon_quest.c:4547      OR R0,R1
.org 0x388F
    BEQ +16 ; dungeon_quest.c:4548      BEQ L_498
.org 0x3891
    LD R0,[0x8F59] ; dungeon_quest.c:4550      LD R0,[c_6B696C6C73]
.org 0x3895
    LDI R1,0x00 ; dungeon_quest.c:4551      LDI R1,0
.org 0x3898
    INC16 RP0 ; dungeon_quest.c:4552      INC16 RP0
.org 0x389A
    LDI R1,0x00 ; dungeon_quest.c:4553      LDI R1,0
.org 0x389D
    ST [0x8F59],R0 ; dungeon_quest.c:4554      ST [c_6B696C6C73+0],R0
.org 0x38A1
    LDI16 RP0,0x0006 ; dungeon_quest.c:4556      LDI16 RP0,0x0006
.org 0x38A5
    LDI R1,0x00 ; dungeon_quest.c:4557      LDI R1,0
.org 0x38A8
    PUSH16 RP0 ; dungeon_quest.c:4558      PUSH16 RP0
.org 0x38AA
    CALL 0x1DF5 ; dungeon_quest.c:4559      CALL c_656666656374
.org 0x38AD
    ADJSP +2 ; dungeon_quest.c:4560      ADJSP +2
.org 0x38AF
    LDXI R0,[RP3+1] ; dungeon_quest.c:4561      LDXI R0,[RP3+1]
.org 0x38B2
    LDI R1,0x00 ; dungeon_quest.c:4562      LDI R1,0
.org 0x38B5
    LDI R1,0x00 ; dungeon_quest.c:4563      LDI R1,0
.org 0x38B8
    PUSH16 RP0 ; dungeon_quest.c:4564      PUSH16 RP0
.org 0x38BA
    LDXI R0,[RP3+2] ; dungeon_quest.c:4565      LDXI R0,[RP3+2]
.org 0x38BD
    LDI R1,0x00 ; dungeon_quest.c:4566      LDI R1,0
.org 0x38C0
    LDI R1,0x00 ; dungeon_quest.c:4567      LDI R1,0
.org 0x38C3
    PUSH16 RP0 ; dungeon_quest.c:4568      PUSH16 RP0
.org 0x38C5
    CALL 0x15F7 ; dungeon_quest.c:4569      CALL c_63656C6C
.org 0x38C8
    ADJSP +4 ; dungeon_quest.c:4570      ADJSP +4
.org 0x38CA
    JMP 0x3D91 ; dungeon_quest.c:4571      JMP L_490
.org 0x38CD
    LDI16 RP0,0x8F61 ; dungeon_quest.c:4575      LDI16 RP0,c_62746172676574
.org 0x38D1
    LDXI R2,[RP3+0] ; dungeon_quest.c:4576      LDXI R2,[RP3+0]
.org 0x38D4
    LDI R3,0x00 ; dungeon_quest.c:4577      LDI R3,0
.org 0x38D7
    ADD16 RP0,RP1 ; dungeon_quest.c:4578      ADD16 RP0,RP1
.org 0x38D9
    LDX R0,[RP0] ; dungeon_quest.c:4579      LDX R0,[RP0]
.org 0x38DB
    LDI R1,0x00 ; dungeon_quest.c:4580      LDI R1,0
.org 0x38DE
    LDI R1,0x00 ; dungeon_quest.c:4581      LDI R1,0
.org 0x38E1
    STXI [RP3+6],R0 ; dungeon_quest.c:4582      STXI [RP3+6],R0
.org 0x38E4
    LDXI R0,[RP3+6] ; dungeon_quest.c:4583      LDXI R0,[RP3+6]
.org 0x38E7
    LDI R1,0x00 ; dungeon_quest.c:4584      LDI R1,0
.org 0x38EA
    LDI16 RP1,0x00FF ; dungeon_quest.c:4585      LDI16 RP1,0x00FF
.org 0x38EE
    CMP16 RP0,RP1 ; dungeon_quest.c:4586      CMP16 RP0,RP1
.org 0x38F0
    BEQ +29 ; dungeon_quest.c:4587      BEQ L_502
.org 0x38F2
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4589      LDI16 RP0,c_6568
.org 0x38F6
    LDXI R2,[RP3+6] ; dungeon_quest.c:4590      LDXI R2,[RP3+6]
.org 0x38F9
    LDI R3,0x00 ; dungeon_quest.c:4591      LDI R3,0
.org 0x38FC
    ADD16 RP0,RP1 ; dungeon_quest.c:4592      ADD16 RP0,RP1
.org 0x38FE
    LDX R0,[RP0] ; dungeon_quest.c:4593      LDX R0,[RP0]
.org 0x3900
    LDI R1,0x00 ; dungeon_quest.c:4594      LDI R1,0
.org 0x3903
    OR R0,R1 ; dungeon_quest.c:4595      OR R0,R1
.org 0x3905
    LDI16 RP0,0x0000 ; dungeon_quest.c:4596      LDI16 RP0,0
.org 0x3909
    BEQ +2 ; dungeon_quest.c:4597      BEQ +2
.org 0x390B
    INC16 RP0 ; dungeon_quest.c:4598      INC16 RP0
.org 0x390D
    JR +4 ; dungeon_quest.c:4599      JR L_503
.org 0x390F
    LDI16 RP0,0x0000 ; dungeon_quest.c:4601      LDI16 RP0,0
.org 0x3913
    OR R0,R1 ; dungeon_quest.c:4603      OR R0,R1
.org 0x3915
    BNE +3 ; dungeon_quest.c:4604      BNE +3
.org 0x3917
    JMP 0x39C5 ; dungeon_quest.c:4605      JMP L_500
.org 0x391A
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4606      LDI16 RP0,c_6578
.org 0x391E
    LDXI R2,[RP3+6] ; dungeon_quest.c:4607      LDXI R2,[RP3+6]
.org 0x3921
    LDI R3,0x00 ; dungeon_quest.c:4608      LDI R3,0
.org 0x3924
    ADD16 RP0,RP1 ; dungeon_quest.c:4609      ADD16 RP0,RP1
.org 0x3926
    LDX R0,[RP0] ; dungeon_quest.c:4610      LDX R0,[RP0]
.org 0x3928
    LDI R1,0x00 ; dungeon_quest.c:4611      LDI R1,0
.org 0x392B
    LDXI R2,[RP3+1] ; dungeon_quest.c:4612      LDXI R2,[RP3+1]
.org 0x392E
    LDI R3,0x00 ; dungeon_quest.c:4613      LDI R3,0
.org 0x3931
    CMP16 RP0,RP1 ; dungeon_quest.c:4614      CMP16 RP0,RP1
.org 0x3933
    BLE +16 ; dungeon_quest.c:4615      BLE L_505
.org 0x3935
    LDXI R0,[RP3+1] ; dungeon_quest.c:4617      LDXI R0,[RP3+1]
.org 0x3938
    LDI R1,0x00 ; dungeon_quest.c:4618      LDI R1,0
.org 0x393B
    INC16 RP0 ; dungeon_quest.c:4619      INC16 RP0
.org 0x393D
    LDI R1,0x00 ; dungeon_quest.c:4620      LDI R1,0
.org 0x3940
    STXI [RP3+1],R0 ; dungeon_quest.c:4621      STXI [RP3+1],R0
.org 0x3943
    JR +41 ; dungeon_quest.c:4622      JR L_506
.org 0x3945
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4624      LDI16 RP0,c_6578
.org 0x3949
    LDXI R2,[RP3+6] ; dungeon_quest.c:4625      LDXI R2,[RP3+6]
.org 0x394C
    LDI R3,0x00 ; dungeon_quest.c:4626      LDI R3,0
.org 0x394F
    ADD16 RP0,RP1 ; dungeon_quest.c:4627      ADD16 RP0,RP1
.org 0x3951
    LDX R0,[RP0] ; dungeon_quest.c:4628      LDX R0,[RP0]
.org 0x3953
    LDI R1,0x00 ; dungeon_quest.c:4629      LDI R1,0
.org 0x3956
    LDXI R2,[RP3+1] ; dungeon_quest.c:4630      LDXI R2,[RP3+1]
.org 0x3959
    LDI R3,0x00 ; dungeon_quest.c:4631      LDI R3,0
.org 0x395C
    CMP16 RP0,RP1 ; dungeon_quest.c:4632      CMP16 RP0,RP1
.org 0x395E
    BGE +14 ; dungeon_quest.c:4633      BGE L_507
.org 0x3960
    LDXI R0,[RP3+1] ; dungeon_quest.c:4635      LDXI R0,[RP3+1]
.org 0x3963
    LDI R1,0x00 ; dungeon_quest.c:4636      LDI R1,0
.org 0x3966
    DEC16 RP0 ; dungeon_quest.c:4637      DEC16 RP0
.org 0x3968
    LDI R1,0x00 ; dungeon_quest.c:4638      LDI R1,0
.org 0x396B
    STXI [RP3+1],R0 ; dungeon_quest.c:4639      STXI [RP3+1],R0
.org 0x396E
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4642      LDI16 RP0,c_6579
.org 0x3972
    LDXI R2,[RP3+6] ; dungeon_quest.c:4643      LDXI R2,[RP3+6]
.org 0x3975
    LDI R3,0x00 ; dungeon_quest.c:4644      LDI R3,0
.org 0x3978
    ADD16 RP0,RP1 ; dungeon_quest.c:4645      ADD16 RP0,RP1
.org 0x397A
    LDX R0,[RP0] ; dungeon_quest.c:4646      LDX R0,[RP0]
.org 0x397C
    LDI R1,0x00 ; dungeon_quest.c:4647      LDI R1,0
.org 0x397F
    LDXI R2,[RP3+2] ; dungeon_quest.c:4648      LDXI R2,[RP3+2]
.org 0x3982
    LDI R3,0x00 ; dungeon_quest.c:4649      LDI R3,0
.org 0x3985
    CMP16 RP0,RP1 ; dungeon_quest.c:4650      CMP16 RP0,RP1
.org 0x3987
    BLE +16 ; dungeon_quest.c:4651      BLE L_509
.org 0x3989
    LDXI R0,[RP3+2] ; dungeon_quest.c:4653      LDXI R0,[RP3+2]
.org 0x398C
    LDI R1,0x00 ; dungeon_quest.c:4654      LDI R1,0
.org 0x398F
    INC16 RP0 ; dungeon_quest.c:4655      INC16 RP0
.org 0x3991
    LDI R1,0x00 ; dungeon_quest.c:4656      LDI R1,0
.org 0x3994
    STXI [RP3+2],R0 ; dungeon_quest.c:4657      STXI [RP3+2],R0
.org 0x3997
    JR +41 ; dungeon_quest.c:4658      JR L_510
.org 0x3999
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4660      LDI16 RP0,c_6579
.org 0x399D
    LDXI R2,[RP3+6] ; dungeon_quest.c:4661      LDXI R2,[RP3+6]
.org 0x39A0
    LDI R3,0x00 ; dungeon_quest.c:4662      LDI R3,0
.org 0x39A3
    ADD16 RP0,RP1 ; dungeon_quest.c:4663      ADD16 RP0,RP1
.org 0x39A5
    LDX R0,[RP0] ; dungeon_quest.c:4664      LDX R0,[RP0]
.org 0x39A7
    LDI R1,0x00 ; dungeon_quest.c:4665      LDI R1,0
.org 0x39AA
    LDXI R2,[RP3+2] ; dungeon_quest.c:4666      LDXI R2,[RP3+2]
.org 0x39AD
    LDI R3,0x00 ; dungeon_quest.c:4667      LDI R3,0
.org 0x39B0
    CMP16 RP0,RP1 ; dungeon_quest.c:4668      CMP16 RP0,RP1
.org 0x39B2
    BGE +14 ; dungeon_quest.c:4669      BGE L_511
.org 0x39B4
    LDXI R0,[RP3+2] ; dungeon_quest.c:4671      LDXI R0,[RP3+2]
.org 0x39B7
    LDI R1,0x00 ; dungeon_quest.c:4672      LDI R1,0
.org 0x39BA
    DEC16 RP0 ; dungeon_quest.c:4673      DEC16 RP0
.org 0x39BC
    LDI R1,0x00 ; dungeon_quest.c:4674      LDI R1,0
.org 0x39BF
    STXI [RP3+2],R0 ; dungeon_quest.c:4675      STXI [RP3+2],R0
.org 0x39C2
    JMP 0x3A4E ; dungeon_quest.c:4679      JMP L_501
.org 0x39C5
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4681      LDI16 RP0,c_6264
.org 0x39C9
    LDXI R2,[RP3+0] ; dungeon_quest.c:4682      LDXI R2,[RP3+0]
.org 0x39CC
    LDI R3,0x00 ; dungeon_quest.c:4683      LDI R3,0
.org 0x39CF
    ADD16 RP0,RP1 ; dungeon_quest.c:4684      ADD16 RP0,RP1
.org 0x39D1
    LDX R0,[RP0] ; dungeon_quest.c:4685      LDX R0,[RP0]
.org 0x39D3
    LDI R1,0x00 ; dungeon_quest.c:4686      LDI R1,0
.org 0x39D6
    LDI16 RP1,0x0010 ; dungeon_quest.c:4687      LDI16 RP1,0x0010
.org 0x39DA
    CMP16 RP0,RP1 ; dungeon_quest.c:4688      CMP16 RP0,RP1
.org 0x39DC
    BNE +16 ; dungeon_quest.c:4689      BNE L_514
.org 0x39DE
    LDXI R0,[RP3+2] ; dungeon_quest.c:4691      LDXI R0,[RP3+2]
.org 0x39E1
    LDI R1,0x00 ; dungeon_quest.c:4692      LDI R1,0
.org 0x39E4
    DEC16 RP0 ; dungeon_quest.c:4693      DEC16 RP0
.org 0x39E6
    LDI R1,0x00 ; dungeon_quest.c:4694      LDI R1,0
.org 0x39E9
    STXI [RP3+2],R0 ; dungeon_quest.c:4695      STXI [RP3+2],R0
.org 0x39EC
    JR +96 ; dungeon_quest.c:4696      JR L_515
.org 0x39EE
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4698      LDI16 RP0,c_6264
.org 0x39F2
    LDXI R2,[RP3+0] ; dungeon_quest.c:4699      LDXI R2,[RP3+0]
.org 0x39F5
    LDI R3,0x00 ; dungeon_quest.c:4700      LDI R3,0
.org 0x39F8
    ADD16 RP0,RP1 ; dungeon_quest.c:4701      ADD16 RP0,RP1
.org 0x39FA
    LDX R0,[RP0] ; dungeon_quest.c:4702      LDX R0,[RP0]
.org 0x39FC
    LDI R1,0x00 ; dungeon_quest.c:4703      LDI R1,0
.org 0x39FF
    LDI16 RP1,0x0020 ; dungeon_quest.c:4704      LDI16 RP1,0x0020
.org 0x3A03
    CMP16 RP0,RP1 ; dungeon_quest.c:4705      CMP16 RP0,RP1
.org 0x3A05
    BNE +16 ; dungeon_quest.c:4706      BNE L_516
.org 0x3A07
    LDXI R0,[RP3+2] ; dungeon_quest.c:4708      LDXI R0,[RP3+2]
.org 0x3A0A
    LDI R1,0x00 ; dungeon_quest.c:4709      LDI R1,0
.org 0x3A0D
    INC16 RP0 ; dungeon_quest.c:4710      INC16 RP0
.org 0x3A0F
    LDI R1,0x00 ; dungeon_quest.c:4711      LDI R1,0
.org 0x3A12
    STXI [RP3+2],R0 ; dungeon_quest.c:4712      STXI [RP3+2],R0
.org 0x3A15
    JR +55 ; dungeon_quest.c:4713      JR L_517
.org 0x3A17
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4715      LDI16 RP0,c_6264
.org 0x3A1B
    LDXI R2,[RP3+0] ; dungeon_quest.c:4716      LDXI R2,[RP3+0]
.org 0x3A1E
    LDI R3,0x00 ; dungeon_quest.c:4717      LDI R3,0
.org 0x3A21
    ADD16 RP0,RP1 ; dungeon_quest.c:4718      ADD16 RP0,RP1
.org 0x3A23
    LDX R0,[RP0] ; dungeon_quest.c:4719      LDX R0,[RP0]
.org 0x3A25
    LDI R1,0x00 ; dungeon_quest.c:4720      LDI R1,0
.org 0x3A28
    LDI16 RP1,0x0040 ; dungeon_quest.c:4721      LDI16 RP1,0x0040
.org 0x3A2C
    CMP16 RP0,RP1 ; dungeon_quest.c:4722      CMP16 RP0,RP1
.org 0x3A2E
    BNE +16 ; dungeon_quest.c:4723      BNE L_518
.org 0x3A30
    LDXI R0,[RP3+1] ; dungeon_quest.c:4725      LDXI R0,[RP3+1]
.org 0x3A33
    LDI R1,0x00 ; dungeon_quest.c:4726      LDI R1,0
.org 0x3A36
    DEC16 RP0 ; dungeon_quest.c:4727      DEC16 RP0
.org 0x3A38
    LDI R1,0x00 ; dungeon_quest.c:4728      LDI R1,0
.org 0x3A3B
    STXI [RP3+1],R0 ; dungeon_quest.c:4729      STXI [RP3+1],R0
.org 0x3A3E
    JR +14 ; dungeon_quest.c:4730      JR L_519
.org 0x3A40
    LDXI R0,[RP3+1] ; dungeon_quest.c:4732      LDXI R0,[RP3+1]
.org 0x3A43
    LDI R1,0x00 ; dungeon_quest.c:4733      LDI R1,0
.org 0x3A46
    INC16 RP0 ; dungeon_quest.c:4734      INC16 RP0
.org 0x3A48
    LDI R1,0x00 ; dungeon_quest.c:4735      LDI R1,0
.org 0x3A4B
    STXI [RP3+1],R0 ; dungeon_quest.c:4736      STXI [RP3+1],R0
.org 0x3A4E
    LDXI R0,[RP3+1] ; dungeon_quest.c:4743      LDXI R0,[RP3+1]
.org 0x3A51
    LDI R1,0x00 ; dungeon_quest.c:4744      LDI R1,0
.org 0x3A54
    LDI16 RP1,0x0023 ; dungeon_quest.c:4745      LDI16 RP1,0x0023
.org 0x3A58
    CMP16 RP0,RP1 ; dungeon_quest.c:4746      CMP16 RP0,RP1
.org 0x3A5A
    BGE +34 ; dungeon_quest.c:4747      BGE L_522
.org 0x3A5C
    LDXI R0,[RP3+2] ; dungeon_quest.c:4749      LDXI R0,[RP3+2]
.org 0x3A5F
    LDI R1,0x00 ; dungeon_quest.c:4750      LDI R1,0
.org 0x3A62
    LDI16 RP1,0x0017 ; dungeon_quest.c:4751      LDI16 RP1,0x0017
.org 0x3A66
    CMP16 RP0,RP1 ; dungeon_quest.c:4752      CMP16 RP0,RP1
.org 0x3A68
    LDI16 RP0,0x0001 ; dungeon_quest.c:4753      LDI16 RP0,1
.org 0x3A6C
    BGE +4 ; dungeon_quest.c:4754      BGE +4
.org 0x3A6E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4755      LDI16 RP0,0
.org 0x3A72
    OR R0,R1 ; dungeon_quest.c:4756      OR R0,R1
.org 0x3A74
    LDI16 RP0,0x0000 ; dungeon_quest.c:4757      LDI16 RP0,0
.org 0x3A78
    BEQ +2 ; dungeon_quest.c:4758      BEQ +2
.org 0x3A7A
    INC16 RP0 ; dungeon_quest.c:4759      INC16 RP0
.org 0x3A7C
    JR +4 ; dungeon_quest.c:4760      JR L_523
.org 0x3A7E
    LDI16 RP0,0x0001 ; dungeon_quest.c:4762      LDI16 RP0,1
.org 0x3A82
    OR R0,R1 ; dungeon_quest.c:4764      OR R0,R1
.org 0x3A84
    BEQ +55 ; dungeon_quest.c:4765      BEQ L_520
.org 0x3A86
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4767      LDI16 RP0,c_616374697665
.org 0x3A8A
    LDXI R2,[RP3+0] ; dungeon_quest.c:4768      LDXI R2,[RP3+0]
.org 0x3A8D
    LDI R3,0x00 ; dungeon_quest.c:4769      LDI R3,0
.org 0x3A90
    ADD16 RP0,RP1 ; dungeon_quest.c:4770      ADD16 RP0,RP1
.org 0x3A92
    PUSH16 RP0 ; dungeon_quest.c:4771      PUSH16 RP0
.org 0x3A94
    LDI16 RP0,0x0000 ; dungeon_quest.c:4772      LDI16 RP0,0x0000
.org 0x3A98
    LDI R1,0x00 ; dungeon_quest.c:4773      LDI R1,0
.org 0x3A9B
    POP16 RP1 ; dungeon_quest.c:4774      POP16 RP1
.org 0x3A9D
    STX [RP1],R0 ; dungeon_quest.c:4775      STX [RP1],R0
.org 0x3A9F
    LDXI R0,[RP3+3] ; dungeon_quest.c:4776      LDXI R0,[RP3+3]
.org 0x3AA2
    LDI R1,0x00 ; dungeon_quest.c:4777      LDI R1,0
.org 0x3AA5
    LDI R1,0x00 ; dungeon_quest.c:4778      LDI R1,0
.org 0x3AA8
    PUSH16 RP0 ; dungeon_quest.c:4779      PUSH16 RP0
.org 0x3AAA
    LDXI R0,[RP3+4] ; dungeon_quest.c:4780      LDXI R0,[RP3+4]
.org 0x3AAD
    LDI R1,0x00 ; dungeon_quest.c:4781      LDI R1,0
.org 0x3AB0
    LDI R1,0x00 ; dungeon_quest.c:4782      LDI R1,0
.org 0x3AB3
    PUSH16 RP0 ; dungeon_quest.c:4783      PUSH16 RP0
.org 0x3AB5
    CALL 0x15F7 ; dungeon_quest.c:4784      CALL c_63656C6C
.org 0x3AB8
    ADJSP +4 ; dungeon_quest.c:4785      ADJSP +4
.org 0x3ABA
    JMP 0x3D91 ; dungeon_quest.c:4786      JMP L_490
.org 0x3ABD
    LDXI R0,[RP3+1] ; dungeon_quest.c:4790      LDXI R0,[RP3+1]
.org 0x3AC0
    LDI R1,0x00 ; dungeon_quest.c:4791      LDI R1,0
.org 0x3AC3
    LDXI R2,[RP3+3] ; dungeon_quest.c:4792      LDXI R2,[RP3+3]
.org 0x3AC6
    LDI R3,0x00 ; dungeon_quest.c:4793      LDI R3,0
.org 0x3AC9
    CMP16 RP0,RP1 ; dungeon_quest.c:4794      CMP16 RP0,RP1
.org 0x3ACB
    BEQ +36 ; dungeon_quest.c:4795      BEQ L_529
.org 0x3ACD
    LDXI R0,[RP3+2] ; dungeon_quest.c:4797      LDXI R0,[RP3+2]
.org 0x3AD0
    LDI R1,0x00 ; dungeon_quest.c:4798      LDI R1,0
.org 0x3AD3
    LDXI R2,[RP3+4] ; dungeon_quest.c:4799      LDXI R2,[RP3+4]
.org 0x3AD6
    LDI R3,0x00 ; dungeon_quest.c:4800      LDI R3,0
.org 0x3AD9
    CMP16 RP0,RP1 ; dungeon_quest.c:4801      CMP16 RP0,RP1
.org 0x3ADB
    LDI16 RP0,0x0001 ; dungeon_quest.c:4802      LDI16 RP0,1
.org 0x3ADF
    BNE +4 ; dungeon_quest.c:4803      BNE +4
.org 0x3AE1
    LDI16 RP0,0x0000 ; dungeon_quest.c:4804      LDI16 RP0,0
.org 0x3AE5
    OR R0,R1 ; dungeon_quest.c:4805      OR R0,R1
.org 0x3AE7
    LDI16 RP0,0x0000 ; dungeon_quest.c:4806      LDI16 RP0,0
.org 0x3AEB
    BEQ +2 ; dungeon_quest.c:4807      BEQ +2
.org 0x3AED
    INC16 RP0 ; dungeon_quest.c:4808      INC16 RP0
.org 0x3AEF
    JR +4 ; dungeon_quest.c:4809      JR L_530
.org 0x3AF1
    LDI16 RP0,0x0000 ; dungeon_quest.c:4811      LDI16 RP0,0
.org 0x3AF5
    OR R0,R1 ; dungeon_quest.c:4813      OR R0,R1
.org 0x3AF7
    BNE +3 ; dungeon_quest.c:4814      BNE +3
.org 0x3AF9
    JMP 0x3B88 ; dungeon_quest.c:4815      JMP L_527
.org 0x3AFC
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4816      LDI16 RP0,c_776F726C64
.org 0x3B00
    PUSH16 RP0 ; dungeon_quest.c:4817      PUSH16 RP0
.org 0x3B02
    LDXI R0,[RP3+1] ; dungeon_quest.c:4818      LDXI R0,[RP3+1]
.org 0x3B05
    LDI R1,0x00 ; dungeon_quest.c:4819      LDI R1,0
.org 0x3B08
    LDI R1,0x00 ; dungeon_quest.c:4820      LDI R1,0
.org 0x3B0B
    PUSH16 RP0 ; dungeon_quest.c:4821      PUSH16 RP0
.org 0x3B0D
    LDXI R0,[RP3+4] ; dungeon_quest.c:4822      LDXI R0,[RP3+4]
.org 0x3B10
    LDI R1,0x00 ; dungeon_quest.c:4823      LDI R1,0
.org 0x3B13
    LDI R1,0x00 ; dungeon_quest.c:4824      LDI R1,0
.org 0x3B16
    PUSH16 RP0 ; dungeon_quest.c:4825      PUSH16 RP0
.org 0x3B18
    CALL 0x14E2 ; dungeon_quest.c:4826      CALL c_706F73
.org 0x3B1B
    ADJSP +4 ; dungeon_quest.c:4827      ADJSP +4
.org 0x3B1D
    MOV16 RP1,RP0 ; dungeon_quest.c:4828      MOV16 RP1,RP0
.org 0x3B1F
    POP16 RP0 ; dungeon_quest.c:4829      POP16 RP0
.org 0x3B21
    ADD16 RP0,RP1 ; dungeon_quest.c:4830      ADD16 RP0,RP1
.org 0x3B23
    LDX R0,[RP0] ; dungeon_quest.c:4831      LDX R0,[RP0]
.org 0x3B25
    LDI R1,0x00 ; dungeon_quest.c:4832      LDI R1,0
.org 0x3B28
    LDI16 RP1,0x0023 ; dungeon_quest.c:4833      LDI16 RP1,0x0023
.org 0x3B2C
    CMP16 RP0,RP1 ; dungeon_quest.c:4834      CMP16 RP0,RP1
.org 0x3B2E
    BEQ +72 ; dungeon_quest.c:4835      BEQ L_531
.org 0x3B30
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4837      LDI16 RP0,c_776F726C64
.org 0x3B34
    PUSH16 RP0 ; dungeon_quest.c:4838      PUSH16 RP0
.org 0x3B36
    LDXI R0,[RP3+3] ; dungeon_quest.c:4839      LDXI R0,[RP3+3]
.org 0x3B39
    LDI R1,0x00 ; dungeon_quest.c:4840      LDI R1,0
.org 0x3B3C
    LDI R1,0x00 ; dungeon_quest.c:4841      LDI R1,0
.org 0x3B3F
    PUSH16 RP0 ; dungeon_quest.c:4842      PUSH16 RP0
.org 0x3B41
    LDXI R0,[RP3+2] ; dungeon_quest.c:4843      LDXI R0,[RP3+2]
.org 0x3B44
    LDI R1,0x00 ; dungeon_quest.c:4844      LDI R1,0
.org 0x3B47
    LDI R1,0x00 ; dungeon_quest.c:4845      LDI R1,0
.org 0x3B4A
    PUSH16 RP0 ; dungeon_quest.c:4846      PUSH16 RP0
.org 0x3B4C
    CALL 0x14E2 ; dungeon_quest.c:4847      CALL c_706F73
.org 0x3B4F
    ADJSP +4 ; dungeon_quest.c:4848      ADJSP +4
.org 0x3B51
    MOV16 RP1,RP0 ; dungeon_quest.c:4849      MOV16 RP1,RP0
.org 0x3B53
    POP16 RP0 ; dungeon_quest.c:4850      POP16 RP0
.org 0x3B55
    ADD16 RP0,RP1 ; dungeon_quest.c:4851      ADD16 RP0,RP1
.org 0x3B57
    LDX R0,[RP0] ; dungeon_quest.c:4852      LDX R0,[RP0]
.org 0x3B59
    LDI R1,0x00 ; dungeon_quest.c:4853      LDI R1,0
.org 0x3B5C
    LDI16 RP1,0x0023 ; dungeon_quest.c:4854      LDI16 RP1,0x0023
.org 0x3B60
    CMP16 RP0,RP1 ; dungeon_quest.c:4855      CMP16 RP0,RP1
.org 0x3B62
    LDI16 RP0,0x0001 ; dungeon_quest.c:4856      LDI16 RP0,1
.org 0x3B66
    BEQ +4 ; dungeon_quest.c:4857      BEQ +4
.org 0x3B68
    LDI16 RP0,0x0000 ; dungeon_quest.c:4858      LDI16 RP0,0
.org 0x3B6C
    OR R0,R1 ; dungeon_quest.c:4859      OR R0,R1
.org 0x3B6E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4860      LDI16 RP0,0
.org 0x3B72
    BEQ +2 ; dungeon_quest.c:4861      BEQ +2
.org 0x3B74
    INC16 RP0 ; dungeon_quest.c:4862      INC16 RP0
.org 0x3B76
    JR +4 ; dungeon_quest.c:4863      JR L_532
.org 0x3B78
    LDI16 RP0,0x0001 ; dungeon_quest.c:4865      LDI16 RP0,1
.org 0x3B7C
    OR R0,R1 ; dungeon_quest.c:4867      OR R0,R1
.org 0x3B7E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4868      LDI16 RP0,0
.org 0x3B82
    BEQ +2 ; dungeon_quest.c:4869      BEQ +2
.org 0x3B84
    INC16 RP0 ; dungeon_quest.c:4870      INC16 RP0
.org 0x3B86
    JR +4 ; dungeon_quest.c:4871      JR L_528
.org 0x3B88
    LDI16 RP0,0x0000 ; dungeon_quest.c:4873      LDI16 RP0,0
.org 0x3B8C
    OR R0,R1 ; dungeon_quest.c:4875      OR R0,R1
.org 0x3B8E
    BEQ +55 ; dungeon_quest.c:4876      BEQ L_525
.org 0x3B90
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4878      LDI16 RP0,c_616374697665
.org 0x3B94
    LDXI R2,[RP3+0] ; dungeon_quest.c:4879      LDXI R2,[RP3+0]
.org 0x3B97
    LDI R3,0x00 ; dungeon_quest.c:4880      LDI R3,0
.org 0x3B9A
    ADD16 RP0,RP1 ; dungeon_quest.c:4881      ADD16 RP0,RP1
.org 0x3B9C
    PUSH16 RP0 ; dungeon_quest.c:4882      PUSH16 RP0
.org 0x3B9E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4883      LDI16 RP0,0x0000
.org 0x3BA2
    LDI R1,0x00 ; dungeon_quest.c:4884      LDI R1,0
.org 0x3BA5
    POP16 RP1 ; dungeon_quest.c:4885      POP16 RP1
.org 0x3BA7
    STX [RP1],R0 ; dungeon_quest.c:4886      STX [RP1],R0
.org 0x3BA9
    LDXI R0,[RP3+3] ; dungeon_quest.c:4887      LDXI R0,[RP3+3]
.org 0x3BAC
    LDI R1,0x00 ; dungeon_quest.c:4888      LDI R1,0
.org 0x3BAF
    LDI R1,0x00 ; dungeon_quest.c:4889      LDI R1,0
.org 0x3BB2
    PUSH16 RP0 ; dungeon_quest.c:4890      PUSH16 RP0
.org 0x3BB4
    LDXI R0,[RP3+4] ; dungeon_quest.c:4891      LDXI R0,[RP3+4]
.org 0x3BB7
    LDI R1,0x00 ; dungeon_quest.c:4892      LDI R1,0
.org 0x3BBA
    LDI R1,0x00 ; dungeon_quest.c:4893      LDI R1,0
.org 0x3BBD
    PUSH16 RP0 ; dungeon_quest.c:4894      PUSH16 RP0
.org 0x3BBF
    CALL 0x15F7 ; dungeon_quest.c:4895      CALL c_63656C6C
.org 0x3BC2
    ADJSP +4 ; dungeon_quest.c:4896      ADJSP +4
.org 0x3BC4
    JMP 0x3D91 ; dungeon_quest.c:4897      JMP L_490
.org 0x3BC7
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4901      LDI16 RP0,c_616374697665
.org 0x3BCB
    LDXI R2,[RP3+0] ; dungeon_quest.c:4902      LDXI R2,[RP3+0]
.org 0x3BCE
    LDI R3,0x00 ; dungeon_quest.c:4903      LDI R3,0
.org 0x3BD1
    ADD16 RP0,RP1 ; dungeon_quest.c:4904      ADD16 RP0,RP1
.org 0x3BD3
    PUSH16 RP0 ; dungeon_quest.c:4905      PUSH16 RP0
.org 0x3BD5
    LDI16 RP0,0x0000 ; dungeon_quest.c:4906      LDI16 RP0,0x0000
.org 0x3BD9
    LDI R1,0x00 ; dungeon_quest.c:4907      LDI R1,0
.org 0x3BDC
    POP16 RP1 ; dungeon_quest.c:4908      POP16 RP1
.org 0x3BDE
    STX [RP1],R0 ; dungeon_quest.c:4909      STX [RP1],R0
.org 0x3BE0
    LDXI R0,[RP3+3] ; dungeon_quest.c:4910      LDXI R0,[RP3+3]
.org 0x3BE3
    LDI R1,0x00 ; dungeon_quest.c:4911      LDI R1,0
.org 0x3BE6
    LDI R1,0x00 ; dungeon_quest.c:4912      LDI R1,0
.org 0x3BE9
    PUSH16 RP0 ; dungeon_quest.c:4913      PUSH16 RP0
.org 0x3BEB
    LDXI R0,[RP3+4] ; dungeon_quest.c:4914      LDXI R0,[RP3+4]
.org 0x3BEE
    LDI R1,0x00 ; dungeon_quest.c:4915      LDI R1,0
.org 0x3BF1
    LDI R1,0x00 ; dungeon_quest.c:4916      LDI R1,0
.org 0x3BF4
    PUSH16 RP0 ; dungeon_quest.c:4917      PUSH16 RP0
.org 0x3BF6
    CALL 0x15F7 ; dungeon_quest.c:4918      CALL c_63656C6C
.org 0x3BF9
    ADJSP +4 ; dungeon_quest.c:4919      ADJSP +4
.org 0x3BFB
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4921      LDI16 RP0,c_776F726C64
.org 0x3BFF
    PUSH16 RP0 ; dungeon_quest.c:4922      PUSH16 RP0
.org 0x3C01
    LDXI R0,[RP3+1] ; dungeon_quest.c:4923      LDXI R0,[RP3+1]
.org 0x3C04
    LDI R1,0x00 ; dungeon_quest.c:4924      LDI R1,0
.org 0x3C07
    LDI R1,0x00 ; dungeon_quest.c:4925      LDI R1,0
.org 0x3C0A
    PUSH16 RP0 ; dungeon_quest.c:4926      PUSH16 RP0
.org 0x3C0C
    LDXI R0,[RP3+2] ; dungeon_quest.c:4927      LDXI R0,[RP3+2]
.org 0x3C0F
    LDI R1,0x00 ; dungeon_quest.c:4928      LDI R1,0
.org 0x3C12
    LDI R1,0x00 ; dungeon_quest.c:4929      LDI R1,0
.org 0x3C15
    PUSH16 RP0 ; dungeon_quest.c:4930      PUSH16 RP0
.org 0x3C17
    CALL 0x14E2 ; dungeon_quest.c:4931      CALL c_706F73
.org 0x3C1A
    ADJSP +4 ; dungeon_quest.c:4932      ADJSP +4
.org 0x3C1C
    MOV16 RP1,RP0 ; dungeon_quest.c:4933      MOV16 RP1,RP0
.org 0x3C1E
    POP16 RP0 ; dungeon_quest.c:4934      POP16 RP0
.org 0x3C20
    ADD16 RP0,RP1 ; dungeon_quest.c:4935      ADD16 RP0,RP1
.org 0x3C22
    LDX R0,[RP0] ; dungeon_quest.c:4936      LDX R0,[RP0]
.org 0x3C24
    LDI R1,0x00 ; dungeon_quest.c:4937      LDI R1,0
.org 0x3C27
    LDI16 RP1,0x0023 ; dungeon_quest.c:4938      LDI16 RP1,0x0023
.org 0x3C2B
    CMP16 RP0,RP1 ; dungeon_quest.c:4939      CMP16 RP0,RP1
.org 0x3C2D
    BEQ +72 ; dungeon_quest.c:4940      BEQ L_536
.org 0x3C2F
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4942      LDI16 RP0,c_776F726C64
.org 0x3C33
    PUSH16 RP0 ; dungeon_quest.c:4943      PUSH16 RP0
.org 0x3C35
    LDXI R0,[RP3+1] ; dungeon_quest.c:4944      LDXI R0,[RP3+1]
.org 0x3C38
    LDI R1,0x00 ; dungeon_quest.c:4945      LDI R1,0
.org 0x3C3B
    LDI R1,0x00 ; dungeon_quest.c:4946      LDI R1,0
.org 0x3C3E
    PUSH16 RP0 ; dungeon_quest.c:4947      PUSH16 RP0
.org 0x3C40
    LDXI R0,[RP3+2] ; dungeon_quest.c:4948      LDXI R0,[RP3+2]
.org 0x3C43
    LDI R1,0x00 ; dungeon_quest.c:4949      LDI R1,0
.org 0x3C46
    LDI R1,0x00 ; dungeon_quest.c:4950      LDI R1,0
.org 0x3C49
    PUSH16 RP0 ; dungeon_quest.c:4951      PUSH16 RP0
.org 0x3C4B
    CALL 0x14E2 ; dungeon_quest.c:4952      CALL c_706F73
.org 0x3C4E
    ADJSP +4 ; dungeon_quest.c:4953      ADJSP +4
.org 0x3C50
    MOV16 RP1,RP0 ; dungeon_quest.c:4954      MOV16 RP1,RP0
.org 0x3C52
    POP16 RP0 ; dungeon_quest.c:4955      POP16 RP0
.org 0x3C54
    ADD16 RP0,RP1 ; dungeon_quest.c:4956      ADD16 RP0,RP1
.org 0x3C56
    LDX R0,[RP0] ; dungeon_quest.c:4957      LDX R0,[RP0]
.org 0x3C58
    LDI R1,0x00 ; dungeon_quest.c:4958      LDI R1,0
.org 0x3C5B
    LDI16 RP1,0x0045 ; dungeon_quest.c:4959      LDI16 RP1,0x0045
.org 0x3C5F
    CMP16 RP0,RP1 ; dungeon_quest.c:4960      CMP16 RP0,RP1
.org 0x3C61
    LDI16 RP0,0x0001 ; dungeon_quest.c:4961      LDI16 RP0,1
.org 0x3C65
    BEQ +4 ; dungeon_quest.c:4962      BEQ +4
.org 0x3C67
    LDI16 RP0,0x0000 ; dungeon_quest.c:4963      LDI16 RP0,0
.org 0x3C6B
    OR R0,R1 ; dungeon_quest.c:4964      OR R0,R1
.org 0x3C6D
    LDI16 RP0,0x0000 ; dungeon_quest.c:4965      LDI16 RP0,0
.org 0x3C71
    BEQ +2 ; dungeon_quest.c:4966      BEQ +2
.org 0x3C73
    INC16 RP0 ; dungeon_quest.c:4967      INC16 RP0
.org 0x3C75
    JR +4 ; dungeon_quest.c:4968      JR L_537
.org 0x3C77
    LDI16 RP0,0x0001 ; dungeon_quest.c:4970      LDI16 RP0,1
.org 0x3C7B
    OR R0,R1 ; dungeon_quest.c:4972      OR R0,R1
.org 0x3C7D
    BEQ +3 ; dungeon_quest.c:4973      BEQ L_534
.org 0x3C7F
    JMP 0x3D91 ; dungeon_quest.c:4975      JMP L_490
.org 0x3C82
    LDXI R0,[RP3+1] ; dungeon_quest.c:4978      LDXI R0,[RP3+1]
.org 0x3C85
    LDI R1,0x00 ; dungeon_quest.c:4979      LDI R1,0
.org 0x3C88
    LDI R1,0x00 ; dungeon_quest.c:4980      LDI R1,0
.org 0x3C8B
    PUSH16 RP0 ; dungeon_quest.c:4981      PUSH16 RP0
.org 0x3C8D
    LDXI R0,[RP3+2] ; dungeon_quest.c:4982      LDXI R0,[RP3+2]
.org 0x3C90
    LDI R1,0x00 ; dungeon_quest.c:4983      LDI R1,0
.org 0x3C93
    LDI R1,0x00 ; dungeon_quest.c:4984      LDI R1,0
.org 0x3C96
    PUSH16 RP0 ; dungeon_quest.c:4985      PUSH16 RP0
.org 0x3C98
    CALL 0x2C61 ; dungeon_quest.c:4986      CALL c_656E656D795F6174
.org 0x3C9B
    ADJSP +4 ; dungeon_quest.c:4987      ADJSP +4
.org 0x3C9D
    LDI R1,0x00 ; dungeon_quest.c:4988      LDI R1,0
.org 0x3CA0
    STXI [RP3+5],R0 ; dungeon_quest.c:4989      STXI [RP3+5],R0
.org 0x3CA3
    LDXI R0,[RP3+5] ; dungeon_quest.c:4990      LDXI R0,[RP3+5]
.org 0x3CA6
    LDI R1,0x00 ; dungeon_quest.c:4991      LDI R1,0
.org 0x3CA9
    LDI16 RP1,0x00FF ; dungeon_quest.c:4992      LDI16 RP1,0x00FF
.org 0x3CAD
    CMP16 RP0,RP1 ; dungeon_quest.c:4993      CMP16 RP0,RP1
.org 0x3CAF
    BEQ +118 ; dungeon_quest.c:4994      BEQ L_538
.org 0x3CB1
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4996      LDI16 RP0,c_6568
.org 0x3CB5
    LDXI R2,[RP3+5] ; dungeon_quest.c:4997      LDXI R2,[RP3+5]
.org 0x3CB8
    LDI R3,0x00 ; dungeon_quest.c:4998      LDI R3,0
.org 0x3CBB
    ADD16 RP0,RP1 ; dungeon_quest.c:4999      ADD16 RP0,RP1
.org 0x3CBD
    PUSH16 RP0 ; dungeon_quest.c:5000      PUSH16 RP0
.org 0x3CBF
    LDX R0,[RP0] ; dungeon_quest.c:5001      LDX R0,[RP0]
.org 0x3CC1
    LDI R1,0x00 ; dungeon_quest.c:5002      LDI R1,0
.org 0x3CC4
    DEC16 RP0 ; dungeon_quest.c:5003      DEC16 RP0
.org 0x3CC6
    LDI R1,0x00 ; dungeon_quest.c:5004      LDI R1,0
.org 0x3CC9
    POP16 RP1 ; dungeon_quest.c:5005      POP16 RP1
.org 0x3CCB
    STX [RP1],R0 ; dungeon_quest.c:5006      STX [RP1],R0
.org 0x3CCD
    LDI16 RP0,0x8F3C ; dungeon_quest.c:5007      LDI16 RP0,c_6568
.org 0x3CD1
    LDXI R2,[RP3+5] ; dungeon_quest.c:5008      LDXI R2,[RP3+5]
.org 0x3CD4
    LDI R3,0x00 ; dungeon_quest.c:5009      LDI R3,0
.org 0x3CD7
    ADD16 RP0,RP1 ; dungeon_quest.c:5010      ADD16 RP0,RP1
.org 0x3CD9
    LDX R0,[RP0] ; dungeon_quest.c:5011      LDX R0,[RP0]
.org 0x3CDB
    LDI R1,0x00 ; dungeon_quest.c:5012      LDI R1,0
.org 0x3CDE
    OR R0,R1 ; dungeon_quest.c:5013      OR R0,R1
.org 0x3CE0
    LDI16 RP0,0x0000 ; dungeon_quest.c:5014      LDI16 RP0,0
.org 0x3CE4
    BNE +2 ; dungeon_quest.c:5015      BNE +2
.org 0x3CE6
    INC16 RP0 ; dungeon_quest.c:5016      INC16 RP0
.org 0x3CE8
    OR R0,R1 ; dungeon_quest.c:5017      OR R0,R1
.org 0x3CEA
    BEQ +16 ; dungeon_quest.c:5018      BEQ L_541
.org 0x3CEC
    LD R0,[0x8F59] ; dungeon_quest.c:5020      LD R0,[c_6B696C6C73]
.org 0x3CF0
    LDI R1,0x00 ; dungeon_quest.c:5021      LDI R1,0
.org 0x3CF3
    INC16 RP0 ; dungeon_quest.c:5022      INC16 RP0
.org 0x3CF5
    LDI R1,0x00 ; dungeon_quest.c:5023      LDI R1,0
.org 0x3CF8
    ST [0x8F59],R0 ; dungeon_quest.c:5024      ST [c_6B696C6C73+0],R0
.org 0x3CFC
    LDI16 RP0,0x0006 ; dungeon_quest.c:5026      LDI16 RP0,0x0006
.org 0x3D00
    LDI R1,0x00 ; dungeon_quest.c:5027      LDI R1,0
.org 0x3D03
    PUSH16 RP0 ; dungeon_quest.c:5028      PUSH16 RP0
.org 0x3D05
    CALL 0x1DF5 ; dungeon_quest.c:5029      CALL c_656666656374
.org 0x3D08
    ADJSP +2 ; dungeon_quest.c:5030      ADJSP +2
.org 0x3D0A
    LDXI R0,[RP3+1] ; dungeon_quest.c:5031      LDXI R0,[RP3+1]
.org 0x3D0D
    LDI R1,0x00 ; dungeon_quest.c:5032      LDI R1,0
.org 0x3D10
    LDI R1,0x00 ; dungeon_quest.c:5033      LDI R1,0
.org 0x3D13
    PUSH16 RP0 ; dungeon_quest.c:5034      PUSH16 RP0
.org 0x3D15
    LDXI R0,[RP3+2] ; dungeon_quest.c:5035      LDXI R0,[RP3+2]
.org 0x3D18
    LDI R1,0x00 ; dungeon_quest.c:5036      LDI R1,0
.org 0x3D1B
    LDI R1,0x00 ; dungeon_quest.c:5037      LDI R1,0
.org 0x3D1E
    PUSH16 RP0 ; dungeon_quest.c:5038      PUSH16 RP0
.org 0x3D20
    CALL 0x15F7 ; dungeon_quest.c:5039      CALL c_63656C6C
.org 0x3D23
    ADJSP +4 ; dungeon_quest.c:5040      ADJSP +4
.org 0x3D25
    JR +106 ; dungeon_quest.c:5041      JR L_490
.org 0x3D27
    LDI16 RP0,0x8F44 ; dungeon_quest.c:5045      LDI16 RP0,c_6278
.org 0x3D2B
    LDXI R2,[RP3+0] ; dungeon_quest.c:5046      LDXI R2,[RP3+0]
.org 0x3D2E
    LDI R3,0x00 ; dungeon_quest.c:5047      LDI R3,0
.org 0x3D31
    ADD16 RP0,RP1 ; dungeon_quest.c:5048      ADD16 RP0,RP1
.org 0x3D33
    PUSH16 RP0 ; dungeon_quest.c:5049      PUSH16 RP0
.org 0x3D35
    LDXI R0,[RP3+1] ; dungeon_quest.c:5050      LDXI R0,[RP3+1]
.org 0x3D38
    LDI R1,0x00 ; dungeon_quest.c:5051      LDI R1,0
.org 0x3D3B
    LDI R1,0x00 ; dungeon_quest.c:5052      LDI R1,0
.org 0x3D3E
    POP16 RP1 ; dungeon_quest.c:5053      POP16 RP1
.org 0x3D40
    STX [RP1],R0 ; dungeon_quest.c:5054      STX [RP1],R0
.org 0x3D42
    LDI16 RP0,0x8F48 ; dungeon_quest.c:5055      LDI16 RP0,c_6279
.org 0x3D46
    LDXI R2,[RP3+0] ; dungeon_quest.c:5056      LDXI R2,[RP3+0]
.org 0x3D49
    LDI R3,0x00 ; dungeon_quest.c:5057      LDI R3,0
.org 0x3D4C
    ADD16 RP0,RP1 ; dungeon_quest.c:5058      ADD16 RP0,RP1
.org 0x3D4E
    PUSH16 RP0 ; dungeon_quest.c:5059      PUSH16 RP0
.org 0x3D50
    LDXI R0,[RP3+2] ; dungeon_quest.c:5060      LDXI R0,[RP3+2]
.org 0x3D53
    LDI R1,0x00 ; dungeon_quest.c:5061      LDI R1,0
.org 0x3D56
    LDI R1,0x00 ; dungeon_quest.c:5062      LDI R1,0
.org 0x3D59
    POP16 RP1 ; dungeon_quest.c:5063      POP16 RP1
.org 0x3D5B
    STX [RP1],R0 ; dungeon_quest.c:5064      STX [RP1],R0
.org 0x3D5D
    LDI16 RP0,0x8F50 ; dungeon_quest.c:5065      LDI16 RP0,c_616374697665
.org 0x3D61
    LDXI R2,[RP3+0] ; dungeon_quest.c:5066      LDXI R2,[RP3+0]
.org 0x3D64
    LDI R3,0x00 ; dungeon_quest.c:5067      LDI R3,0
.org 0x3D67
    ADD16 RP0,RP1 ; dungeon_quest.c:5068      ADD16 RP0,RP1
.org 0x3D69
    PUSH16 RP0 ; dungeon_quest.c:5069      PUSH16 RP0
.org 0x3D6B
    LDI16 RP0,0x0001 ; dungeon_quest.c:5070      LDI16 RP0,0x0001
.org 0x3D6F
    LDI R1,0x00 ; dungeon_quest.c:5071      LDI R1,0
.org 0x3D72
    POP16 RP1 ; dungeon_quest.c:5072      POP16 RP1
.org 0x3D74
    STX [RP1],R0 ; dungeon_quest.c:5073      STX [RP1],R0
.org 0x3D76
    LDXI R0,[RP3+1] ; dungeon_quest.c:5074      LDXI R0,[RP3+1]
.org 0x3D79
    LDI R1,0x00 ; dungeon_quest.c:5075      LDI R1,0
.org 0x3D7C
    LDI R1,0x00 ; dungeon_quest.c:5076      LDI R1,0
.org 0x3D7F
    PUSH16 RP0 ; dungeon_quest.c:5077      PUSH16 RP0
.org 0x3D81
    LDXI R0,[RP3+2] ; dungeon_quest.c:5078      LDXI R0,[RP3+2]
.org 0x3D84
    LDI R1,0x00 ; dungeon_quest.c:5079      LDI R1,0
.org 0x3D87
    LDI R1,0x00 ; dungeon_quest.c:5080      LDI R1,0
.org 0x3D8A
    PUSH16 RP0 ; dungeon_quest.c:5081      PUSH16 RP0
.org 0x3D8C
    CALL 0x15F7 ; dungeon_quest.c:5082      CALL c_63656C6C
.org 0x3D8F
    ADJSP +4 ; dungeon_quest.c:5083      ADJSP +4
.org 0x3D91
    LDXI R0,[RP3+0] ; dungeon_quest.c:5087      LDXI R0,[RP3+0]
.org 0x3D94
    LDI R1,0x00 ; dungeon_quest.c:5088      LDI R1,0
.org 0x3D97
    INC16 RP0 ; dungeon_quest.c:5089      INC16 RP0
.org 0x3D99
    LDI R1,0x00 ; dungeon_quest.c:5090      LDI R1,0
.org 0x3D9C
    STXI [RP3+0],R0 ; dungeon_quest.c:5091      STXI [RP3+0],R0
.org 0x3D9F
    JMP 0x3792 ; dungeon_quest.c:5092      JMP L_489
.org 0x3DA2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5096      LDI16 RP0,0
.org 0x3DA6
    LDI16 RP1,0x000C ; dungeon_quest.c:5098      LDI16 RP1,12
.org 0x3DAA
    ADD16 RP3,RP1 ; dungeon_quest.c:5099      ADD16 RP3,RP1
.org 0x3DAC
    RET ; dungeon_quest.c:5100      RET
.org 0x3DAD
    LDI16 RP1,0x000C ; dungeon_quest.c:5104      LDI16 RP1,12
.org 0x3DB1
    SUB16 RP3,RP1 ; dungeon_quest.c:5105      SUB16 RP3,RP1
.org 0x3DB3
    LDI16 RP1,0xA000 ; dungeon_quest.c:5106      LDI16 RP1,0xA000
.org 0x3DB7
    CMP16 RP3,RP1 ; dungeon_quest.c:5107      CMP16 RP3,RP1
.org 0x3DB9
    BHS +3 ; dungeon_quest.c:5108      BHS +3
.org 0x3DBB
    JMP 0x46CB ; dungeon_quest.c:5109      JMP __frame_fault
.org 0x3DBE
    LDS16 RP0,[SP+2] ; dungeon_quest.c:5110      LDS16 RP0,[SP+2]
.org 0x3DC1
    STXI [RP3+0],R0 ; dungeon_quest.c:5111      STXI [RP3+0],R0
.org 0x3DC4
    LD R0,[0x8F28] ; dungeon_quest.c:5120      LD R0,[c_7078]
.org 0x3DC8
    LDI R1,0x00 ; dungeon_quest.c:5121      LDI R1,0
.org 0x3DCB
    LDI R1,0x00 ; dungeon_quest.c:5122      LDI R1,0
.org 0x3DCE
    STXI [RP3+1],R0 ; dungeon_quest.c:5123      STXI [RP3+1],R0
.org 0x3DD1
    LD R0,[0x8F29] ; dungeon_quest.c:5124      LD R0,[c_7079]
.org 0x3DD5
    LDI R1,0x00 ; dungeon_quest.c:5125      LDI R1,0
.org 0x3DD8
    LDI R1,0x00 ; dungeon_quest.c:5126      LDI R1,0
.org 0x3DDB
    STXI [RP3+2],R0 ; dungeon_quest.c:5127      STXI [RP3+2],R0
.org 0x3DDE
    LDXI R0,[RP3+0] ; dungeon_quest.c:5129      LDXI R0,[RP3+0]
.org 0x3DE1
    LDI R1,0x00 ; dungeon_quest.c:5130      LDI R1,0
.org 0x3DE4
    ANDI R0,0x10 ; dungeon_quest.c:5131      ANDI R0,16
.org 0x3DE7
    LDI R1,0x00 ; dungeon_quest.c:5132      LDI R1,0
.org 0x3DEA
    OR R0,R1 ; dungeon_quest.c:5133      OR R0,R1
.org 0x3DEC
    BEQ +28 ; dungeon_quest.c:5134      BEQ L_552
.org 0x3DEE
    LDXI R0,[RP3+2] ; dungeon_quest.c:5136      LDXI R0,[RP3+2]
.org 0x3DF1
    LDI R1,0x00 ; dungeon_quest.c:5137      LDI R1,0
.org 0x3DF4
    DEC16 RP0 ; dungeon_quest.c:5138      DEC16 RP0
.org 0x3DF6
    LDI R1,0x00 ; dungeon_quest.c:5139      LDI R1,0
.org 0x3DF9
    STXI [RP3+2],R0 ; dungeon_quest.c:5140      STXI [RP3+2],R0
.org 0x3DFC
    LDI16 RP0,0x0010 ; dungeon_quest.c:5141      LDI16 RP0,0x0010
.org 0x3E00
    LDI R1,0x00 ; dungeon_quest.c:5142      LDI R1,0
.org 0x3E03
    ST [0x8F54],R0 ; dungeon_quest.c:5143      ST [c_666163696E67+0],R0
.org 0x3E07
    JMP 0x3E92 ; dungeon_quest.c:5145      JMP L_553
.org 0x3E0A
    LDXI R0,[RP3+0] ; dungeon_quest.c:5147      LDXI R0,[RP3+0]
.org 0x3E0D
    LDI R1,0x00 ; dungeon_quest.c:5148      LDI R1,0
.org 0x3E10
    ANDI R0,0x20 ; dungeon_quest.c:5149      ANDI R0,32
.org 0x3E13
    LDI R1,0x00 ; dungeon_quest.c:5150      LDI R1,0
.org 0x3E16
    OR R0,R1 ; dungeon_quest.c:5151      OR R0,R1
.org 0x3E18
    BEQ +27 ; dungeon_quest.c:5152      BEQ L_555
.org 0x3E1A
    LDXI R0,[RP3+2] ; dungeon_quest.c:5154      LDXI R0,[RP3+2]
.org 0x3E1D
    LDI R1,0x00 ; dungeon_quest.c:5155      LDI R1,0
.org 0x3E20
    INC16 RP0 ; dungeon_quest.c:5156      INC16 RP0
.org 0x3E22
    LDI R1,0x00 ; dungeon_quest.c:5157      LDI R1,0
.org 0x3E25
    STXI [RP3+2],R0 ; dungeon_quest.c:5158      STXI [RP3+2],R0
.org 0x3E28
    LDI16 RP0,0x0020 ; dungeon_quest.c:5159      LDI16 RP0,0x0020
.org 0x3E2C
    LDI R1,0x00 ; dungeon_quest.c:5160      LDI R1,0
.org 0x3E2F
    ST [0x8F54],R0 ; dungeon_quest.c:5161      ST [c_666163696E67+0],R0
.org 0x3E33
    JR +93 ; dungeon_quest.c:5163      JR L_556
.org 0x3E35
    LDXI R0,[RP3+0] ; dungeon_quest.c:5165      LDXI R0,[RP3+0]
.org 0x3E38
    LDI R1,0x00 ; dungeon_quest.c:5166      LDI R1,0
.org 0x3E3B
    ANDI R0,0x40 ; dungeon_quest.c:5167      ANDI R0,64
.org 0x3E3E
    LDI R1,0x00 ; dungeon_quest.c:5168      LDI R1,0
.org 0x3E41
    OR R0,R1 ; dungeon_quest.c:5169      OR R0,R1
.org 0x3E43
    BEQ +27 ; dungeon_quest.c:5170      BEQ L_558
.org 0x3E45
    LDXI R0,[RP3+1] ; dungeon_quest.c:5172      LDXI R0,[RP3+1]
.org 0x3E48
    LDI R1,0x00 ; dungeon_quest.c:5173      LDI R1,0
.org 0x3E4B
    DEC16 RP0 ; dungeon_quest.c:5174      DEC16 RP0
.org 0x3E4D
    LDI R1,0x00 ; dungeon_quest.c:5175      LDI R1,0
.org 0x3E50
    STXI [RP3+1],R0 ; dungeon_quest.c:5176      STXI [RP3+1],R0
.org 0x3E53
    LDI16 RP0,0x0040 ; dungeon_quest.c:5177      LDI16 RP0,0x0040
.org 0x3E57
    LDI R1,0x00 ; dungeon_quest.c:5178      LDI R1,0
.org 0x3E5A
    ST [0x8F54],R0 ; dungeon_quest.c:5179      ST [c_666163696E67+0],R0
.org 0x3E5E
    JR +50 ; dungeon_quest.c:5181      JR L_559
.org 0x3E60
    LDXI R0,[RP3+0] ; dungeon_quest.c:5183      LDXI R0,[RP3+0]
.org 0x3E63
    LDI R1,0x00 ; dungeon_quest.c:5184      LDI R1,0
.org 0x3E66
    ANDI R0,0x80 ; dungeon_quest.c:5185      ANDI R0,128
.org 0x3E69
    LDI R1,0x00 ; dungeon_quest.c:5186      LDI R1,0
.org 0x3E6C
    OR R0,R1 ; dungeon_quest.c:5187      OR R0,R1
.org 0x3E6E
    BEQ +27 ; dungeon_quest.c:5188      BEQ L_561
.org 0x3E70
    LDXI R0,[RP3+1] ; dungeon_quest.c:5190      LDXI R0,[RP3+1]
.org 0x3E73
    LDI R1,0x00 ; dungeon_quest.c:5191      LDI R1,0
.org 0x3E76
    INC16 RP0 ; dungeon_quest.c:5192      INC16 RP0
.org 0x3E78
    LDI R1,0x00 ; dungeon_quest.c:5193      LDI R1,0
.org 0x3E7B
    STXI [RP3+1],R0 ; dungeon_quest.c:5194      STXI [RP3+1],R0
.org 0x3E7E
    LDI16 RP0,0x0080 ; dungeon_quest.c:5195      LDI16 RP0,0x0080
.org 0x3E82
    LDI R1,0x00 ; dungeon_quest.c:5196      LDI R1,0
.org 0x3E85
    ST [0x8F54],R0 ; dungeon_quest.c:5197      ST [c_666163696E67+0],R0
.org 0x3E89
    JR +7 ; dungeon_quest.c:5199      JR L_562
.org 0x3E8B
    LDI16 RP0,0x0000 ; dungeon_quest.c:5201      LDI16 RP0,0
.org 0x3E8F
    JMP 0x4124 ; dungeon_quest.c:5202      JMP L_543
.org 0x3E92
    LDXI R0,[RP3+1] ; dungeon_quest.c:5208      LDXI R0,[RP3+1]
.org 0x3E95
    LDI R1,0x00 ; dungeon_quest.c:5209      LDI R1,0
.org 0x3E98
    LDI R1,0x00 ; dungeon_quest.c:5210      LDI R1,0
.org 0x3E9B
    PUSH16 RP0 ; dungeon_quest.c:5211      PUSH16 RP0
.org 0x3E9D
    LDXI R0,[RP3+2] ; dungeon_quest.c:5212      LDXI R0,[RP3+2]
.org 0x3EA0
    LDI R1,0x00 ; dungeon_quest.c:5213      LDI R1,0
.org 0x3EA3
    LDI R1,0x00 ; dungeon_quest.c:5214      LDI R1,0
.org 0x3EA6
    PUSH16 RP0 ; dungeon_quest.c:5215      PUSH16 RP0
.org 0x3EA8
    CALL 0x14E2 ; dungeon_quest.c:5216      CALL c_706F73
.org 0x3EAB
    ADJSP +4 ; dungeon_quest.c:5217      ADJSP +4
.org 0x3EAD
    STXI16 [RP3+6],RP0 ; dungeon_quest.c:5218      STXI16 [RP3+6],RP0
.org 0x3EB0
    LDI16 RP0,0x8BFE ; dungeon_quest.c:5219      LDI16 RP0,c_776F726C64
.org 0x3EB4
    LDXI16 RP1,[RP3+6] ; dungeon_quest.c:5220      LDXI16 RP1,[RP3+6]
.org 0x3EB7
    ADD16 RP0,RP1 ; dungeon_quest.c:5221      ADD16 RP0,RP1
.org 0x3EB9
    LDX R0,[RP0] ; dungeon_quest.c:5222      LDX R0,[RP0]
.org 0x3EBB
    LDI R1,0x00 ; dungeon_quest.c:5223      LDI R1,0
.org 0x3EBE
    LDI R1,0x00 ; dungeon_quest.c:5224      LDI R1,0
.org 0x3EC1
    STXI [RP3+3],R0 ; dungeon_quest.c:5225      STXI [RP3+3],R0
.org 0x3EC4
    LDXI R0,[RP3+3] ; dungeon_quest.c:5226      LDXI R0,[RP3+3]
.org 0x3EC7
    LDI R1,0x00 ; dungeon_quest.c:5227      LDI R1,0
.org 0x3ECA
    LDI16 RP1,0x0023 ; dungeon_quest.c:5228      LDI16 RP1,0x0023
.org 0x3ECE
    CMP16 RP0,RP1 ; dungeon_quest.c:5229      CMP16 RP0,RP1
.org 0x3ED0
    BNE +7 ; dungeon_quest.c:5230      BNE L_564
.org 0x3ED2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5232      LDI16 RP0,0
.org 0x3ED6
    JMP 0x4124 ; dungeon_quest.c:5233      JMP L_543
.org 0x3ED9
    LDXI R0,[RP3+1] ; dungeon_quest.c:5236      LDXI R0,[RP3+1]
.org 0x3EDC
    LDI R1,0x00 ; dungeon_quest.c:5237      LDI R1,0
.org 0x3EDF
    LDI R1,0x00 ; dungeon_quest.c:5238      LDI R1,0
.org 0x3EE2
    PUSH16 RP0 ; dungeon_quest.c:5239      PUSH16 RP0
.org 0x3EE4
    LDXI R0,[RP3+2] ; dungeon_quest.c:5240      LDXI R0,[RP3+2]
.org 0x3EE7
    LDI R1,0x00 ; dungeon_quest.c:5241      LDI R1,0
.org 0x3EEA
    LDI R1,0x00 ; dungeon_quest.c:5242      LDI R1,0
.org 0x3EED
    PUSH16 RP0 ; dungeon_quest.c:5243      PUSH16 RP0
.org 0x3EEF
    CALL 0x2C61 ; dungeon_quest.c:5244      CALL c_656E656D795F6174
.org 0x3EF2
    ADJSP +4 ; dungeon_quest.c:5245      ADJSP +4
.org 0x3EF4
    LDI16 RP1,0x00FF ; dungeon_quest.c:5246      LDI16 RP1,0x00FF
.org 0x3EF8
    CMP16 RP0,RP1 ; dungeon_quest.c:5247      CMP16 RP0,RP1
.org 0x3EFA
    BEQ +10 ; dungeon_quest.c:5248      BEQ L_566
.org 0x3EFC
    CALL 0x2D4C ; dungeon_quest.c:5250      CALL c_68757274
.org 0x3EFF
    LDI16 RP0,0x0000 ; dungeon_quest.c:5251      LDI16 RP0,0
.org 0x3F03
    JMP 0x4124 ; dungeon_quest.c:5252      JMP L_543
.org 0x3F06
    LDXI R0,[RP3+3] ; dungeon_quest.c:5256      LDXI R0,[RP3+3]
.org 0x3F09
    LDI R1,0x00 ; dungeon_quest.c:5257      LDI R1,0
.org 0x3F0C
    LDI16 RP1,0x0045 ; dungeon_quest.c:5258      LDI16 RP1,0x0045
.org 0x3F10
    CMP16 RP0,RP1 ; dungeon_quest.c:5259      CMP16 RP0,RP1
.org 0x3F12
    BEQ +3 ; dungeon_quest.c:5260      BEQ +3
.org 0x3F14
    JMP 0x3FF2 ; dungeon_quest.c:5261      JMP L_569
.org 0x3F17
    LD R0,[0x8F26] ; dungeon_quest.c:5262      LD R0,[c_6B6579]
.org 0x3F1B
    LDI R1,0x00 ; dungeon_quest.c:5263      LDI R1,0
.org 0x3F1E
    OR R0,R1 ; dungeon_quest.c:5264      OR R0,R1
.org 0x3F20
    LDI16 RP0,0x0000 ; dungeon_quest.c:5265      LDI16 RP0,0
.org 0x3F24
    BNE +2 ; dungeon_quest.c:5266      BNE +2
.org 0x3F26
    INC16 RP0 ; dungeon_quest.c:5267      INC16 RP0
.org 0x3F28
    OR R0,R1 ; dungeon_quest.c:5268      OR R0,R1
.org 0x3F2A
    BEQ +7 ; dungeon_quest.c:5269      BEQ L_572
.org 0x3F2C
    LDI16 RP0,0x0000 ; dungeon_quest.c:5271      LDI16 RP0,0
.org 0x3F30
    JMP 0x4124 ; dungeon_quest.c:5272      JMP L_543
.org 0x3F33
    LD R0,[0x8F23] ; dungeon_quest.c:5274      LD R0,[c_6C6576656C]
.org 0x3F37
    LDI R1,0x00 ; dungeon_quest.c:5275      LDI R1,0
.org 0x3F3A
    LDI16 RP1,0x0002 ; dungeon_quest.c:5276      LDI16 RP1,0x0002
.org 0x3F3E
    CMP16 RP0,RP1 ; dungeon_quest.c:5277      CMP16 RP0,RP1
.org 0x3F40
    BNE +21 ; dungeon_quest.c:5278      BNE L_574
.org 0x3F42
    LDI16 RP0,0x0002 ; dungeon_quest.c:5280      LDI16 RP0,0x0002
.org 0x3F46
    LDI R1,0x00 ; dungeon_quest.c:5281      LDI R1,0
.org 0x3F49
    PUSH16 RP0 ; dungeon_quest.c:5282      PUSH16 RP0
.org 0x3F4B
    CALL 0x2AAB ; dungeon_quest.c:5283      CALL c_73637265656E
.org 0x3F4E
    ADJSP +2 ; dungeon_quest.c:5284      ADJSP +2
.org 0x3F50
    LDI16 RP0,0x0000 ; dungeon_quest.c:5285      LDI16 RP0,0
.org 0x3F54
    JMP 0x4124 ; dungeon_quest.c:5286      JMP L_543
.org 0x3F57
    LD R0,[0x8F23] ; dungeon_quest.c:5289      LD R0,[c_6C6576656C]
.org 0x3F5B
    LDI R1,0x00 ; dungeon_quest.c:5290      LDI R1,0
.org 0x3F5E
    INC16 RP0 ; dungeon_quest.c:5291      INC16 RP0
.org 0x3F60
    LDI R1,0x00 ; dungeon_quest.c:5292      LDI R1,0
.org 0x3F63
    ST [0x8F23],R0 ; dungeon_quest.c:5293      ST [c_6C6576656C+0],R0
.org 0x3F67
    CALL 0x1FBF ; dungeon_quest.c:5294      CALL c_73696C656E6365
.org 0x3F6A
    LDI16 RP0,0x0004 ; dungeon_quest.c:5295      LDI16 RP0,0x0004
.org 0x3F6E
    LDI R1,0x00 ; dungeon_quest.c:5296      LDI R1,0
.org 0x3F71
    ST [0x8F27],R0 ; dungeon_quest.c:5297      ST [c_7374617465+0],R0
.org 0x3F75
    CALL 0x1876 ; dungeon_quest.c:5298      CALL c_626C616E6B
.org 0x3F78
    LDI16 RP0,0x000C ; dungeon_quest.c:5299      LDI16 RP0,0x000C
.org 0x3F7C
    LDI R1,0x00 ; dungeon_quest.c:5300      LDI R1,0
.org 0x3F7F
    PUSH16 RP0 ; dungeon_quest.c:5301      PUSH16 RP0
.org 0x3F81
    LDI16 RP0,0x0009 ; dungeon_quest.c:5302      LDI16 RP0,0x0009
.org 0x3F85
    LDI R1,0x00 ; dungeon_quest.c:5303      LDI R1,0
.org 0x3F88
    PUSH16 RP0 ; dungeon_quest.c:5304      PUSH16 RP0
.org 0x3F8A
    LDI16 RP0,0x4842 ; dungeon_quest.c:5305      LDI16 RP0,str_15
.org 0x3F8E
    PUSH16 RP0 ; dungeon_quest.c:5306      PUSH16 RP0
.org 0x3F90
    CALL 0x1319 ; dungeon_quest.c:5307      CALL c_746578745F6174
.org 0x3F93
    ADJSP +6 ; dungeon_quest.c:5308      ADJSP +6
.org 0x3F95
    LDI16 RP0,0x000B ; dungeon_quest.c:5309      LDI16 RP0,0x000B
.org 0x3F99
    LDI R1,0x00 ; dungeon_quest.c:5310      LDI R1,0
.org 0x3F9C
    PUSH16 RP0 ; dungeon_quest.c:5311      PUSH16 RP0
.org 0x3F9E
    LDI16 RP0,0x000E ; dungeon_quest.c:5312      LDI16 RP0,0x000E
.org 0x3FA2
    LDI R1,0x00 ; dungeon_quest.c:5313      LDI R1,0
.org 0x3FA5
    PUSH16 RP0 ; dungeon_quest.c:5314      PUSH16 RP0
.org 0x3FA7
    LDI16 RP0,0x4850 ; dungeon_quest.c:5315      LDI16 RP0,str_16
.org 0x3FAB
    PUSH16 RP0 ; dungeon_quest.c:5316      PUSH16 RP0
.org 0x3FAD
    CALL 0x1319 ; dungeon_quest.c:5317      CALL c_746578745F6174
.org 0x3FB0
    ADJSP +6 ; dungeon_quest.c:5318      ADJSP +6
.org 0x3FB2
    LDI16 RP0,0x001B ; dungeon_quest.c:5319      LDI16 RP0,0x001B
.org 0x3FB6
    LDI R1,0x00 ; dungeon_quest.c:5320      LDI R1,0
.org 0x3FB9
    PUSH16 RP0 ; dungeon_quest.c:5321      PUSH16 RP0
.org 0x3FBB
    LDI16 RP0,0x000E ; dungeon_quest.c:5322      LDI16 RP0,0x000E
.org 0x3FBF
    LDI R1,0x00 ; dungeon_quest.c:5323      LDI R1,0
.org 0x3FC2
    PUSH16 RP0 ; dungeon_quest.c:5324      PUSH16 RP0
.org 0x3FC4
    LD R0,[0x8F23] ; dungeon_quest.c:5325      LD R0,[c_6C6576656C]
.org 0x3FC8
    LDI R1,0x00 ; dungeon_quest.c:5326      LDI R1,0
.org 0x3FCB
    INC16 RP0 ; dungeon_quest.c:5327      INC16 RP0
.org 0x3FCD
    LDI R1,0x00 ; dungeon_quest.c:5328      LDI R1,0
.org 0x3FD0
    LDI R1,0x00 ; dungeon_quest.c:5329      LDI R1,0
.org 0x3FD3
    PUSH16 RP0 ; dungeon_quest.c:5330      PUSH16 RP0
.org 0x3FD5
    CALL 0x13B2 ; dungeon_quest.c:5331      CALL c_6E756D626572
.org 0x3FD8
    ADJSP +6 ; dungeon_quest.c:5332      ADJSP +6
.org 0x3FDA
    LDI16 RP0,0xF100 ; dungeon_quest.c:5333      LDI16 RP0,0xF100
.org 0x3FDE
    PUSH16 RP0 ; dungeon_quest.c:5334      PUSH16 RP0
.org 0x3FE0
    LDI16 RP0,0x0005 ; dungeon_quest.c:5335      LDI16 RP0,0x0005
.org 0x3FE4
    LDI R1,0x00 ; dungeon_quest.c:5336      LDI R1,0
.org 0x3FE7
    POP16 RP1 ; dungeon_quest.c:5337      POP16 RP1
.org 0x3FE9
    STX [RP1],R0 ; dungeon_quest.c:5338      STX [RP1],R0
.org 0x3FEB
    LDI16 RP0,0x0000 ; dungeon_quest.c:5339      LDI16 RP0,0
.org 0x3FEF
    JMP 0x4124 ; dungeon_quest.c:5340      JMP L_543
.org 0x3FF2
    LD R0,[0x8F28] ; dungeon_quest.c:5344      LD R0,[c_7078]
.org 0x3FF6
    LDI R1,0x00 ; dungeon_quest.c:5345      LDI R1,0
.org 0x3FF9
    LDI R1,0x00 ; dungeon_quest.c:5346      LDI R1,0
.org 0x3FFC
    STXI [RP3+4],R0 ; dungeon_quest.c:5347      STXI [RP3+4],R0
.org 0x3FFF
    LD R0,[0x8F29] ; dungeon_quest.c:5348      LD R0,[c_7079]
.org 0x4003
    LDI R1,0x00 ; dungeon_quest.c:5349      LDI R1,0
.org 0x4006
    LDI R1,0x00 ; dungeon_quest.c:5350      LDI R1,0
.org 0x4009
    STXI [RP3+5],R0 ; dungeon_quest.c:5351      STXI [RP3+5],R0
.org 0x400C
    LDXI R0,[RP3+1] ; dungeon_quest.c:5352      LDXI R0,[RP3+1]
.org 0x400F
    LDI R1,0x00 ; dungeon_quest.c:5353      LDI R1,0
.org 0x4012
    LDI R1,0x00 ; dungeon_quest.c:5354      LDI R1,0
.org 0x4015
    ST [0x8F28],R0 ; dungeon_quest.c:5355      ST [c_7078+0],R0
.org 0x4019
    LDXI R0,[RP3+2] ; dungeon_quest.c:5356      LDXI R0,[RP3+2]
.org 0x401C
    LDI R1,0x00 ; dungeon_quest.c:5357      LDI R1,0
.org 0x401F
    LDI R1,0x00 ; dungeon_quest.c:5358      LDI R1,0
.org 0x4022
    ST [0x8F29],R0 ; dungeon_quest.c:5359      ST [c_7079+0],R0
.org 0x4026
    LDXI R0,[RP3+3] ; dungeon_quest.c:5361      LDXI R0,[RP3+3]
.org 0x4029
    LDI R1,0x00 ; dungeon_quest.c:5362      LDI R1,0
.org 0x402C
    LDI16 RP1,0x004B ; dungeon_quest.c:5363      LDI16 RP1,0x004B
.org 0x4030
    CMP16 RP0,RP1 ; dungeon_quest.c:5364      CMP16 RP0,RP1
.org 0x4032
    BNE +25 ; dungeon_quest.c:5365      BNE L_577
.org 0x4034
    LDI16 RP0,0x0001 ; dungeon_quest.c:5367      LDI16 RP0,0x0001
.org 0x4038
    LDI R1,0x00 ; dungeon_quest.c:5368      LDI R1,0
.org 0x403B
    ST [0x8F26],R0 ; dungeon_quest.c:5369      ST [c_6B6579+0],R0
.org 0x403F
    LDI16 RP0,0x000F ; dungeon_quest.c:5370      LDI16 RP0,0x000F
.org 0x4043
    LDI R1,0x00 ; dungeon_quest.c:5371      LDI R1,0
.org 0x4046
    PUSH16 RP0 ; dungeon_quest.c:5372      PUSH16 RP0
.org 0x4048
    CALL 0x1DF5 ; dungeon_quest.c:5373      CALL c_656666656374
.org 0x404B
    ADJSP +2 ; dungeon_quest.c:5374      ADJSP +2
.org 0x404D
    LDXI R0,[RP3+3] ; dungeon_quest.c:5377      LDXI R0,[RP3+3]
.org 0x4050
    LDI R1,0x00 ; dungeon_quest.c:5378      LDI R1,0
.org 0x4053
    LDI16 RP1,0x0047 ; dungeon_quest.c:5379      LDI16 RP1,0x0047
.org 0x4057
    CMP16 RP0,RP1 ; dungeon_quest.c:5380      CMP16 RP0,RP1
.org 0x4059
    BNE +30 ; dungeon_quest.c:5381      BNE L_580
.org 0x405B
    LD R0,[0x8F25] ; dungeon_quest.c:5383      LD R0,[c_67656D73]
.org 0x405F
    LDI R1,0x00 ; dungeon_quest.c:5384      LDI R1,0
.org 0x4062
    INC16 RP0 ; dungeon_quest.c:5385      INC16 RP0
.org 0x4064
    LDI R1,0x00 ; dungeon_quest.c:5386      LDI R1,0
.org 0x4067
    ST [0x8F25],R0 ; dungeon_quest.c:5387      ST [c_67656D73+0],R0
.org 0x406B
    LDI16 RP0,0x000C ; dungeon_quest.c:5388      LDI16 RP0,0x000C
.org 0x406F
    LDI R1,0x00 ; dungeon_quest.c:5389      LDI R1,0
.org 0x4072
    PUSH16 RP0 ; dungeon_quest.c:5390      PUSH16 RP0
.org 0x4074
    CALL 0x1DF5 ; dungeon_quest.c:5391      CALL c_656666656374
.org 0x4077
    ADJSP +2 ; dungeon_quest.c:5392      ADJSP +2
.org 0x4079
    LDXI R0,[RP3+3] ; dungeon_quest.c:5395      LDXI R0,[RP3+3]
.org 0x407C
    LDI R1,0x00 ; dungeon_quest.c:5396      LDI R1,0
.org 0x407F
    LDI16 RP1,0x0048 ; dungeon_quest.c:5397      LDI16 RP1,0x0048
.org 0x4083
    CMP16 RP0,RP1 ; dungeon_quest.c:5398      CMP16 RP0,RP1
.org 0x4085
    BNE +60 ; dungeon_quest.c:5399      BNE L_583
.org 0x4087
    LD R0,[0x8F24] ; dungeon_quest.c:5401      LD R0,[c_6870]
.org 0x408B
    LDI R1,0x00 ; dungeon_quest.c:5402      LDI R1,0
.org 0x408E
    LDI16 RP1,0x0003 ; dungeon_quest.c:5403      LDI16 RP1,0x0003
.org 0x4092
    ADD16 RP0,RP1 ; dungeon_quest.c:5404      ADD16 RP0,RP1
.org 0x4094
    LDI R1,0x00 ; dungeon_quest.c:5405      LDI R1,0
.org 0x4097
    ST [0x8F24],R0 ; dungeon_quest.c:5406      ST [c_6870+0],R0
.org 0x409B
    LD R0,[0x8F24] ; dungeon_quest.c:5407      LD R0,[c_6870]
.org 0x409F
    LDI R1,0x00 ; dungeon_quest.c:5408      LDI R1,0
.org 0x40A2
    LDI16 RP1,0x000C ; dungeon_quest.c:5409      LDI16 RP1,0x000C
.org 0x40A6
    CMP16 RP0,RP1 ; dungeon_quest.c:5410      CMP16 RP0,RP1
.org 0x40A8
    BLE +11 ; dungeon_quest.c:5411      BLE L_586
.org 0x40AA
    LDI16 RP0,0x000C ; dungeon_quest.c:5413      LDI16 RP0,0x000C
.org 0x40AE
    LDI R1,0x00 ; dungeon_quest.c:5414      LDI R1,0
.org 0x40B1
    ST [0x8F24],R0 ; dungeon_quest.c:5415      ST [c_6870+0],R0
.org 0x40B5
    LDI16 RP0,0x000A ; dungeon_quest.c:5417      LDI16 RP0,0x000A
.org 0x40B9
    LDI R1,0x00 ; dungeon_quest.c:5418      LDI R1,0
.org 0x40BC
    PUSH16 RP0 ; dungeon_quest.c:5419      PUSH16 RP0
.org 0x40BE
    CALL 0x1DF5 ; dungeon_quest.c:5420      CALL c_656666656374
.org 0x40C1
    ADJSP +2 ; dungeon_quest.c:5421      ADJSP +2
.org 0x40C3
    LDI16 RP0,0x8BFE ; dungeon_quest.c:5425      LDI16 RP0,c_776F726C64
.org 0x40C7
    LDXI16 RP1,[RP3+6] ; dungeon_quest.c:5426      LDXI16 RP1,[RP3+6]
.org 0x40CA
    ADD16 RP0,RP1 ; dungeon_quest.c:5427      ADD16 RP0,RP1
.org 0x40CC
    PUSH16 RP0 ; dungeon_quest.c:5428      PUSH16 RP0
.org 0x40CE
    LDI16 RP0,0x002E ; dungeon_quest.c:5429      LDI16 RP0,0x002E
.org 0x40D2
    LDI R1,0x00 ; dungeon_quest.c:5430      LDI R1,0
.org 0x40D5
    POP16 RP1 ; dungeon_quest.c:5431      POP16 RP1
.org 0x40D7
    STX [RP1],R0 ; dungeon_quest.c:5432      STX [RP1],R0
.org 0x40D9
    LDXI R0,[RP3+4] ; dungeon_quest.c:5433      LDXI R0,[RP3+4]
.org 0x40DC
    LDI R1,0x00 ; dungeon_quest.c:5434      LDI R1,0
.org 0x40DF
    LDI R1,0x00 ; dungeon_quest.c:5435      LDI R1,0
.org 0x40E2
    PUSH16 RP0 ; dungeon_quest.c:5436      PUSH16 RP0
.org 0x40E4
    LDXI R0,[RP3+5] ; dungeon_quest.c:5437      LDXI R0,[RP3+5]
.org 0x40E7
    LDI R1,0x00 ; dungeon_quest.c:5438      LDI R1,0
.org 0x40EA
    LDI R1,0x00 ; dungeon_quest.c:5439      LDI R1,0
.org 0x40ED
    PUSH16 RP0 ; dungeon_quest.c:5440      PUSH16 RP0
.org 0x40EF
    CALL 0x15F7 ; dungeon_quest.c:5441      CALL c_63656C6C
.org 0x40F2
    ADJSP +4 ; dungeon_quest.c:5442      ADJSP +4
.org 0x40F4
    LDXI R0,[RP3+1] ; dungeon_quest.c:5443      LDXI R0,[RP3+1]
.org 0x40F7
    LDI R1,0x00 ; dungeon_quest.c:5444      LDI R1,0
.org 0x40FA
    LDI R1,0x00 ; dungeon_quest.c:5445      LDI R1,0
.org 0x40FD
    PUSH16 RP0 ; dungeon_quest.c:5446      PUSH16 RP0
.org 0x40FF
    LDXI R0,[RP3+2] ; dungeon_quest.c:5447      LDXI R0,[RP3+2]
.org 0x4102
    LDI R1,0x00 ; dungeon_quest.c:5448      LDI R1,0
.org 0x4105
    LDI R1,0x00 ; dungeon_quest.c:5449      LDI R1,0
.org 0x4108
    PUSH16 RP0 ; dungeon_quest.c:5450      PUSH16 RP0
.org 0x410A
    CALL 0x15F7 ; dungeon_quest.c:5451      CALL c_63656C6C
.org 0x410D
    ADJSP +4 ; dungeon_quest.c:5452      ADJSP +4
.org 0x410F
    LDXI R0,[RP3+3] ; dungeon_quest.c:5453      LDXI R0,[RP3+3]
.org 0x4112
    LDI R1,0x00 ; dungeon_quest.c:5454      LDI R1,0
.org 0x4115
    LDI16 RP1,0x002E ; dungeon_quest.c:5455      LDI16 RP1,0x002E
.org 0x4119
    CMP16 RP0,RP1 ; dungeon_quest.c:5456      CMP16 RP0,RP1
.org 0x411B
    BEQ +3 ; dungeon_quest.c:5457      BEQ L_588
.org 0x411D
    CALL 0x298A ; dungeon_quest.c:5459      CALL c_687564
.org 0x4120
    LDI16 RP0,0x0000 ; dungeon_quest.c:5462      LDI16 RP0,0
.org 0x4124
    LDI16 RP1,0x000C ; dungeon_quest.c:5464      LDI16 RP1,12
.org 0x4128
    ADD16 RP3,RP1 ; dungeon_quest.c:5465      ADD16 RP3,RP1
.org 0x412A
    RET ; dungeon_quest.c:5466      RET
.org 0x412B
    LDI16 RP1,0x0010 ; dungeon_quest.c:5470      LDI16 RP1,16
.org 0x412F
    SUB16 RP3,RP1 ; dungeon_quest.c:5471      SUB16 RP3,RP1
.org 0x4131
    LDI16 RP1,0xA000 ; dungeon_quest.c:5472      LDI16 RP1,0xA000
.org 0x4135
    CMP16 RP3,RP1 ; dungeon_quest.c:5473      CMP16 RP3,RP1
.org 0x4137
    BHS +3 ; dungeon_quest.c:5474      BHS +3
.org 0x4139
    JMP 0x46CB ; dungeon_quest.c:5475      JMP __frame_fault
.org 0x413C
    LDI16 RP0,0xF100 ; dungeon_quest.c:5482      LDI16 RP0,0xF100
.org 0x4140
    PUSH16 RP0 ; dungeon_quest.c:5483      PUSH16 RP0
.org 0x4142
    LDI16 RP0,0x0000 ; dungeon_quest.c:5484      LDI16 RP0,0x0000
.org 0x4146
    LDI R1,0x00 ; dungeon_quest.c:5485      LDI R1,0
.org 0x4149
    POP16 RP1 ; dungeon_quest.c:5486      POP16 RP1
.org 0x414B
    STX [RP1],R0 ; dungeon_quest.c:5487      STX [RP1],R0
.org 0x414D
    LDI16 RP0,0xF107 ; dungeon_quest.c:5488      LDI16 RP0,0xF107
.org 0x4151
    PUSH16 RP0 ; dungeon_quest.c:5489      PUSH16 RP0
.org 0x4153
    LDI16 RP0,0x0001 ; dungeon_quest.c:5490      LDI16 RP0,0x0001
.org 0x4157
    LDI R1,0x00 ; dungeon_quest.c:5491      LDI R1,0
.org 0x415A
    POP16 RP1 ; dungeon_quest.c:5492      POP16 RP1
.org 0x415C
    STX [RP1],R0 ; dungeon_quest.c:5493      STX [RP1],R0
.org 0x415E
    LDI16 RP0,0xF108 ; dungeon_quest.c:5494      LDI16 RP0,0xF108
.org 0x4162
    PUSH16 RP0 ; dungeon_quest.c:5495      PUSH16 RP0
.org 0x4164
    LDI16 RP0,0x0000 ; dungeon_quest.c:5496      LDI16 RP0,0x0000
.org 0x4168
    LDI R1,0x00 ; dungeon_quest.c:5497      LDI R1,0
.org 0x416B
    POP16 RP1 ; dungeon_quest.c:5498      POP16 RP1
.org 0x416D
    STX [RP1],R0 ; dungeon_quest.c:5499      STX [RP1],R0
.org 0x416F
    LDI16 RP0,0xF109 ; dungeon_quest.c:5500      LDI16 RP0,0xF109
.org 0x4173
    PUSH16 RP0 ; dungeon_quest.c:5501      PUSH16 RP0
.org 0x4175
    LDI16 RP0,0x0000 ; dungeon_quest.c:5502      LDI16 RP0,0x0000
.org 0x4179
    LDI R1,0x00 ; dungeon_quest.c:5503      LDI R1,0
.org 0x417C
    POP16 RP1 ; dungeon_quest.c:5504      POP16 RP1
.org 0x417E
    STX [RP1],R0 ; dungeon_quest.c:5505      STX [RP1],R0
.org 0x4180
    LDI16 RP0,0xF600 ; dungeon_quest.c:5506      LDI16 RP0,0xF600
.org 0x4184
    PUSH16 RP0 ; dungeon_quest.c:5507      PUSH16 RP0
.org 0x4186
    CALL 0x11B7 ; dungeon_quest.c:5508      CALL c_61646472657373
.org 0x4189
    ADJSP +2 ; dungeon_quest.c:5509      ADJSP +2
.org 0x418B
    LDI16 RP0,0x0000 ; dungeon_quest.c:5510      LDI16 RP0,0x0000
.org 0x418F
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5511      STXI16 [RP3+4],RP0
.org 0x4192
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5513      LDXI16 RP0,[RP3+4]
.org 0x4195
    LDI16 RP1,0x0200 ; dungeon_quest.c:5514      LDI16 RP1,0x0200
.org 0x4199
    CMP16 RP0,RP1 ; dungeon_quest.c:5515      CMP16 RP0,RP1
.org 0x419B
    BHS +27 ; dungeon_quest.c:5516      BHS L_601
.org 0x419D
    LDI16 RP0,0xF106 ; dungeon_quest.c:5518      LDI16 RP0,0xF106
.org 0x41A1
    PUSH16 RP0 ; dungeon_quest.c:5519      PUSH16 RP0
.org 0x41A3
    LDI16 RP0,0x0000 ; dungeon_quest.c:5520      LDI16 RP0,0x0000
.org 0x41A7
    LDI R1,0x00 ; dungeon_quest.c:5521      LDI R1,0
.org 0x41AA
    POP16 RP1 ; dungeon_quest.c:5522      POP16 RP1
.org 0x41AC
    STX [RP1],R0 ; dungeon_quest.c:5523      STX [RP1],R0
.org 0x41AE
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5525      LDXI16 RP0,[RP3+4]
.org 0x41B1
    INC16 RP0 ; dungeon_quest.c:5526      INC16 RP0
.org 0x41B3
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5527      STXI16 [RP3+4],RP0
.org 0x41B6
    JR -38 ; dungeon_quest.c:5528      JR L_599
.org 0x41B8
    CALL 0x18D8 ; dungeon_quest.c:5531      CALL c_6C6F61645F617274
.org 0x41BB
    LDI16 RP0,0xF110 ; dungeon_quest.c:5532      LDI16 RP0,0xF110
.org 0x41BF
    PUSH16 RP0 ; dungeon_quest.c:5533      PUSH16 RP0
.org 0x41C1
    LDI16 RP0,0x0000 ; dungeon_quest.c:5534      LDI16 RP0,0x0000
.org 0x41C5
    LDI R1,0x00 ; dungeon_quest.c:5535      LDI R1,0
.org 0x41C8
    POP16 RP1 ; dungeon_quest.c:5536      POP16 RP1
.org 0x41CA
    STX [RP1],R0 ; dungeon_quest.c:5537      STX [RP1],R0
.org 0x41CC
    LDI16 RP0,0xF111 ; dungeon_quest.c:5538      LDI16 RP0,0xF111
.org 0x41D0
    PUSH16 RP0 ; dungeon_quest.c:5539      PUSH16 RP0
.org 0x41D2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5540      LDI16 RP0,0x0000
.org 0x41D6
    LDI R1,0x00 ; dungeon_quest.c:5541      LDI R1,0
.org 0x41D9
    POP16 RP1 ; dungeon_quest.c:5542      POP16 RP1
.org 0x41DB
    STX [RP1],R0 ; dungeon_quest.c:5543      STX [RP1],R0
.org 0x41DD
    LDI16 RP0,0x0000 ; dungeon_quest.c:5544      LDI16 RP0,0x0000
.org 0x41E1
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5545      STXI16 [RP3+4],RP0
.org 0x41E4
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5547      LDXI16 RP0,[RP3+4]
.org 0x41E7
    LDI16 RP1,0x0020 ; dungeon_quest.c:5548      LDI16 RP1,0x0020
.org 0x41EB
    CMP16 RP0,RP1 ; dungeon_quest.c:5549      CMP16 RP0,RP1
.org 0x41ED
    BHS +37 ; dungeon_quest.c:5550      BHS L_605
.org 0x41EF
    LDI16 RP0,0xF112 ; dungeon_quest.c:5552      LDI16 RP0,0xF112
.org 0x41F3
    PUSH16 RP0 ; dungeon_quest.c:5553      PUSH16 RP0
.org 0x41F5
    LDI16 RP0,0x825C ; dungeon_quest.c:5554      LDI16 RP0,c_636F6C6F7273
.org 0x41F9
    LDXI16 RP1,[RP3+4] ; dungeon_quest.c:5555      LDXI16 RP1,[RP3+4]
.org 0x41FC
    ADD16 RP0,RP1 ; dungeon_quest.c:5556      ADD16 RP0,RP1
.org 0x41FE
    LDX R0,[RP0] ; dungeon_quest.c:5557      LDX R0,[RP0]
.org 0x4200
    LDI R1,0x00 ; dungeon_quest.c:5558      LDI R1,0
.org 0x4203
    LDI R1,0x00 ; dungeon_quest.c:5559      LDI R1,0
.org 0x4206
    POP16 RP1 ; dungeon_quest.c:5560      POP16 RP1
.org 0x4208
    STX [RP1],R0 ; dungeon_quest.c:5561      STX [RP1],R0
.org 0x420A
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5563      LDXI16 RP0,[RP3+4]
.org 0x420D
    INC16 RP0 ; dungeon_quest.c:5564      INC16 RP0
.org 0x420F
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5565      STXI16 [RP3+4],RP0
.org 0x4212
    JR -48 ; dungeon_quest.c:5566      JR L_603
.org 0x4214
    LDI16 RP0,0xF200 ; dungeon_quest.c:5569      LDI16 RP0,0xF200
.org 0x4218
    PUSH16 RP0 ; dungeon_quest.c:5570      PUSH16 RP0
.org 0x421A
    LDI16 RP0,0x0001 ; dungeon_quest.c:5571      LDI16 RP0,0x0001
.org 0x421E
    LDI R1,0x00 ; dungeon_quest.c:5572      LDI R1,0
.org 0x4221
    POP16 RP1 ; dungeon_quest.c:5573      POP16 RP1
.org 0x4223
    STX [RP1],R0 ; dungeon_quest.c:5574      STX [RP1],R0
.org 0x4225
    LDI16 RP0,0xF201 ; dungeon_quest.c:5575      LDI16 RP0,0xF201
.org 0x4229
    PUSH16 RP0 ; dungeon_quest.c:5576      PUSH16 RP0
.org 0x422B
    LDI16 RP0,0x00B4 ; dungeon_quest.c:5577      LDI16 RP0,0x00B4
.org 0x422F
    LDI R1,0x00 ; dungeon_quest.c:5578      LDI R1,0
.org 0x4232
    POP16 RP1 ; dungeon_quest.c:5579      POP16 RP1
.org 0x4234
    STX [RP1],R0 ; dungeon_quest.c:5580      STX [RP1],R0
.org 0x4236
    LDI16 RP0,0x0000 ; dungeon_quest.c:5581      LDI16 RP0,0x0000
.org 0x423A
    LDI R1,0x00 ; dungeon_quest.c:5582      LDI R1,0
.org 0x423D
    PUSH16 RP0 ; dungeon_quest.c:5583      PUSH16 RP0
.org 0x423F
    LDI16 RP0,0x0064 ; dungeon_quest.c:5584      LDI16 RP0,0x0064
.org 0x4243
    LDI R1,0x00 ; dungeon_quest.c:5585      LDI R1,0
.org 0x4246
    PUSH16 RP0 ; dungeon_quest.c:5586      PUSH16 RP0
.org 0x4248
    LDI16 RP0,0x005C ; dungeon_quest.c:5587      LDI16 RP0,0x005C
.org 0x424C
    LDI R1,0x00 ; dungeon_quest.c:5588      LDI R1,0
.org 0x424F
    PUSH16 RP0 ; dungeon_quest.c:5589      PUSH16 RP0
.org 0x4251
    LDI16 RP0,0x0010 ; dungeon_quest.c:5590      LDI16 RP0,0x0010
.org 0x4255
    LDI R1,0x00 ; dungeon_quest.c:5591      LDI R1,0
.org 0x4258
    PUSH16 RP0 ; dungeon_quest.c:5592      PUSH16 RP0
.org 0x425A
    LDI16 RP0,0x001E ; dungeon_quest.c:5593      LDI16 RP0,0x001E
.org 0x425E
    LDI R1,0x00 ; dungeon_quest.c:5594      LDI R1,0
.org 0x4261
    PUSH16 RP0 ; dungeon_quest.c:5595      PUSH16 RP0
.org 0x4263
    CALL 0x1A8E ; dungeon_quest.c:5596      CALL c_766F696365
.org 0x4266
    ADJSP +10 ; dungeon_quest.c:5597      ADJSP +10
.org 0x4268
    LDI16 RP0,0x0001 ; dungeon_quest.c:5598      LDI16 RP0,0x0001
.org 0x426C
    LDI R1,0x00 ; dungeon_quest.c:5599      LDI R1,0
.org 0x426F
    PUSH16 RP0 ; dungeon_quest.c:5600      PUSH16 RP0
.org 0x4271
    LDI16 RP0,0x005A ; dungeon_quest.c:5601      LDI16 RP0,0x005A
.org 0x4275
    LDI R1,0x00 ; dungeon_quest.c:5602      LDI R1,0
.org 0x4278
    PUSH16 RP0 ; dungeon_quest.c:5603      PUSH16 RP0
.org 0x427A
    LDI16 RP0,0x00AC ; dungeon_quest.c:5604      LDI16 RP0,0x00AC
.org 0x427E
    LDI R1,0x00 ; dungeon_quest.c:5605      LDI R1,0
.org 0x4281
    PUSH16 RP0 ; dungeon_quest.c:5606      PUSH16 RP0
.org 0x4283
    LDI16 RP0,0x0020 ; dungeon_quest.c:5607      LDI16 RP0,0x0020
.org 0x4287
    LDI R1,0x00 ; dungeon_quest.c:5608      LDI R1,0
.org 0x428A
    PUSH16 RP0 ; dungeon_quest.c:5609      PUSH16 RP0
.org 0x428C
    LDI16 RP0,0x002D ; dungeon_quest.c:5610      LDI16 RP0,0x002D
.org 0x4290
    LDI R1,0x00 ; dungeon_quest.c:5611      LDI R1,0
.org 0x4293
    PUSH16 RP0 ; dungeon_quest.c:5612      PUSH16 RP0
.org 0x4295
    CALL 0x1A8E ; dungeon_quest.c:5613      CALL c_766F696365
.org 0x4298
    ADJSP +10 ; dungeon_quest.c:5614      ADJSP +10
.org 0x429A
    LDI16 RP0,0x0002 ; dungeon_quest.c:5615      LDI16 RP0,0x0002
.org 0x429E
    LDI R1,0x00 ; dungeon_quest.c:5616      LDI R1,0
.org 0x42A1
    PUSH16 RP0 ; dungeon_quest.c:5617      PUSH16 RP0
.org 0x42A3
    LDI16 RP0,0x009B ; dungeon_quest.c:5618      LDI16 RP0,0x009B
.org 0x42A7
    LDI R1,0x00 ; dungeon_quest.c:5619      LDI R1,0
.org 0x42AA
    PUSH16 RP0 ; dungeon_quest.c:5620      PUSH16 RP0
.org 0x42AC
    LDI16 RP0,0x0080 ; dungeon_quest.c:5621      LDI16 RP0,0x0080
.org 0x42B0
    LDI R1,0x00 ; dungeon_quest.c:5622      LDI R1,0
.org 0x42B3
    PUSH16 RP0 ; dungeon_quest.c:5623      PUSH16 RP0
.org 0x42B5
    LDI16 RP0,0x0030 ; dungeon_quest.c:5624      LDI16 RP0,0x0030
.org 0x42B9
    LDI R1,0x00 ; dungeon_quest.c:5625      LDI R1,0
.org 0x42BC
    PUSH16 RP0 ; dungeon_quest.c:5626      PUSH16 RP0
.org 0x42BE
    LDI16 RP0,0x0041 ; dungeon_quest.c:5627      LDI16 RP0,0x0041
.org 0x42C2
    LDI R1,0x00 ; dungeon_quest.c:5628      LDI R1,0
.org 0x42C5
    PUSH16 RP0 ; dungeon_quest.c:5629      PUSH16 RP0
.org 0x42C7
    CALL 0x1A8E ; dungeon_quest.c:5630      CALL c_766F696365
.org 0x42CA
    ADJSP +10 ; dungeon_quest.c:5631      ADJSP +10
.org 0x42CC
    LDI16 RP0,0x0003 ; dungeon_quest.c:5632      LDI16 RP0,0x0003
.org 0x42D0
    LDI R1,0x00 ; dungeon_quest.c:5633      LDI R1,0
.org 0x42D3
    PUSH16 RP0 ; dungeon_quest.c:5634      PUSH16 RP0
.org 0x42D5
    LDI16 RP0,0x0041 ; dungeon_quest.c:5635      LDI16 RP0,0x0041
.org 0x42D9
    LDI R1,0x00 ; dungeon_quest.c:5636      LDI R1,0
.org 0x42DC
    PUSH16 RP0 ; dungeon_quest.c:5637      PUSH16 RP0
.org 0x42DE
    LDI16 RP0,0x0037 ; dungeon_quest.c:5638      LDI16 RP0,0x0037
.org 0x42E2
    LDI R1,0x00 ; dungeon_quest.c:5639      LDI R1,0
.org 0x42E5
    PUSH16 RP0 ; dungeon_quest.c:5640      PUSH16 RP0
.org 0x42E7
    LDI16 RP0,0x0020 ; dungeon_quest.c:5641      LDI16 RP0,0x0020
.org 0x42EB
    LDI R1,0x00 ; dungeon_quest.c:5642      LDI R1,0
.org 0x42EE
    PUSH16 RP0 ; dungeon_quest.c:5643      PUSH16 RP0
.org 0x42F0
    LDI16 RP0,0x001C ; dungeon_quest.c:5644      LDI16 RP0,0x001C
.org 0x42F4
    LDI R1,0x00 ; dungeon_quest.c:5645      LDI R1,0
.org 0x42F7
    PUSH16 RP0 ; dungeon_quest.c:5646      PUSH16 RP0
.org 0x42F9
    CALL 0x1A8E ; dungeon_quest.c:5647      CALL c_766F696365
.org 0x42FC
    ADJSP +10 ; dungeon_quest.c:5648      ADJSP +10
.org 0x42FE
    LDI16 RP0,0x0004 ; dungeon_quest.c:5649      LDI16 RP0,0x0004
.org 0x4302
    LDI R1,0x00 ; dungeon_quest.c:5650      LDI R1,0
.org 0x4305
    PUSH16 RP0 ; dungeon_quest.c:5651      PUSH16 RP0
.org 0x4307
    LDI16 RP0,0x0037 ; dungeon_quest.c:5652      LDI16 RP0,0x0037
.org 0x430B
    LDI R1,0x00 ; dungeon_quest.c:5653      LDI R1,0
.org 0x430E
    PUSH16 RP0 ; dungeon_quest.c:5654      PUSH16 RP0
.org 0x4310
    LDI16 RP0,0x00B9 ; dungeon_quest.c:5655      LDI16 RP0,0x00B9
.org 0x4314
    LDI R1,0x00 ; dungeon_quest.c:5656      LDI R1,0
.org 0x4317
    PUSH16 RP0 ; dungeon_quest.c:5657      PUSH16 RP0
.org 0x4319
    LDI16 RP0,0x0010 ; dungeon_quest.c:5658      LDI16 RP0,0x0010
.org 0x431D
    LDI R1,0x00 ; dungeon_quest.c:5659      LDI R1,0
.org 0x4320
    PUSH16 RP0 ; dungeon_quest.c:5660      PUSH16 RP0
.org 0x4322
    LDI16 RP0,0x000C ; dungeon_quest.c:5661      LDI16 RP0,0x000C
.org 0x4326
    LDI R1,0x00 ; dungeon_quest.c:5662      LDI R1,0
.org 0x4329
    PUSH16 RP0 ; dungeon_quest.c:5663      PUSH16 RP0
.org 0x432B
    CALL 0x1A8E ; dungeon_quest.c:5664      CALL c_766F696365
.org 0x432E
    ADJSP +10 ; dungeon_quest.c:5665      ADJSP +10
.org 0x4330
    LDI16 RP0,0x0005 ; dungeon_quest.c:5666      LDI16 RP0,0x0005
.org 0x4334
    LDI R1,0x00 ; dungeon_quest.c:5667      LDI R1,0
.org 0x4337
    PUSH16 RP0 ; dungeon_quest.c:5668      PUSH16 RP0
.org 0x4339
    LDI16 RP0,0x0030 ; dungeon_quest.c:5669      LDI16 RP0,0x0030
.org 0x433D
    LDI R1,0x00 ; dungeon_quest.c:5670      LDI R1,0
.org 0x4340
    PUSH16 RP0 ; dungeon_quest.c:5671      PUSH16 RP0
.org 0x4342
    LDI16 RP0,0x00DC ; dungeon_quest.c:5672      LDI16 RP0,0x00DC
.org 0x4346
    LDI R1,0x00 ; dungeon_quest.c:5673      LDI R1,0
.org 0x4349
    PUSH16 RP0 ; dungeon_quest.c:5674      PUSH16 RP0
.org 0x434B
    LDI16 RP0,0x0010 ; dungeon_quest.c:5675      LDI16 RP0,0x0010
.org 0x434F
    LDI R1,0x00 ; dungeon_quest.c:5676      LDI R1,0
.org 0x4352
    PUSH16 RP0 ; dungeon_quest.c:5677      PUSH16 RP0
.org 0x4354
    LDI16 RP0,0x0012 ; dungeon_quest.c:5678      LDI16 RP0,0x0012
.org 0x4358
    LDI R1,0x00 ; dungeon_quest.c:5679      LDI R1,0
.org 0x435B
    PUSH16 RP0 ; dungeon_quest.c:5680      PUSH16 RP0
.org 0x435D
    CALL 0x1A8E ; dungeon_quest.c:5681      CALL c_766F696365
.org 0x4360
    ADJSP +10 ; dungeon_quest.c:5682      ADJSP +10
.org 0x4362
    LDI16 RP0,0x0006 ; dungeon_quest.c:5683      LDI16 RP0,0x0006
.org 0x4366
    LDI R1,0x00 ; dungeon_quest.c:5684      LDI R1,0
.org 0x4369
    PUSH16 RP0 ; dungeon_quest.c:5685      PUSH16 RP0
.org 0x436B
    LDI16 RP0,0x0096 ; dungeon_quest.c:5686      LDI16 RP0,0x0096
.org 0x436F
    LDI R1,0x00 ; dungeon_quest.c:5687      LDI R1,0
.org 0x4372
    PUSH16 RP0 ; dungeon_quest.c:5688      PUSH16 RP0
.org 0x4374
    LDI16 RP0,0x0080 ; dungeon_quest.c:5689      LDI16 RP0,0x0080
.org 0x4378
    LDI R1,0x00 ; dungeon_quest.c:5690      LDI R1,0
.org 0x437B
    PUSH16 RP0 ; dungeon_quest.c:5691      PUSH16 RP0
.org 0x437D
    LDI16 RP0,0x0030 ; dungeon_quest.c:5692      LDI16 RP0,0x0030
.org 0x4381
    LDI R1,0x00 ; dungeon_quest.c:5693      LDI R1,0
.org 0x4384
    PUSH16 RP0 ; dungeon_quest.c:5694      PUSH16 RP0
.org 0x4386
    LDI16 RP0,0x0090 ; dungeon_quest.c:5695      LDI16 RP0,0x0090
.org 0x438A
    LDI R1,0x00 ; dungeon_quest.c:5696      LDI R1,0
.org 0x438D
    PUSH16 RP0 ; dungeon_quest.c:5697      PUSH16 RP0
.org 0x438F
    CALL 0x1A8E ; dungeon_quest.c:5698      CALL c_766F696365
.org 0x4392
    ADJSP +10 ; dungeon_quest.c:5699      ADJSP +10
.org 0x4394
    LDI16 RP0,0x0000 ; dungeon_quest.c:5700      LDI16 RP0,0x0000
.org 0x4398
    LDI R1,0x00 ; dungeon_quest.c:5701      LDI R1,0
.org 0x439B
    PUSH16 RP0 ; dungeon_quest.c:5702      PUSH16 RP0
.org 0x439D
    CALL 0x2AAB ; dungeon_quest.c:5703      CALL c_73637265656E
.org 0x43A0
    ADJSP +2 ; dungeon_quest.c:5704      ADJSP +2
.org 0x43A2
    LDI16 RP0,0x0001 ; dungeon_quest.c:5706      LDI16 RP0,0x0001
.org 0x43A6
    OR R0,R1 ; dungeon_quest.c:5707      OR R0,R1
.org 0x43A8
    BNE +3 ; dungeon_quest.c:5708      BNE +3
.org 0x43AA
    JMP 0x46BA ; dungeon_quest.c:5709      JMP L_609
.org 0x43AD
    LDI16 RP0,0xF101 ; dungeon_quest.c:5711      LDI16 RP0,0xF101
.org 0x43B1
    LDX R0,[RP0] ; dungeon_quest.c:5712      LDX R0,[RP0]
.org 0x43B3
    LDI R1,0x00 ; dungeon_quest.c:5713      LDI R1,0
.org 0x43B6
    ANDI R0,0x01 ; dungeon_quest.c:5714      ANDI R0,1
.org 0x43B9
    LDI R1,0x00 ; dungeon_quest.c:5715      LDI R1,0
.org 0x43BC
    OR R0,R1 ; dungeon_quest.c:5716      OR R0,R1
.org 0x43BE
    BEQ +2 ; dungeon_quest.c:5717      BEQ L_614
.org 0x43C0
    JR -21 ; dungeon_quest.c:5721      JR L_612
.org 0x43C2
    LDI16 RP0,0xF101 ; dungeon_quest.c:5725      LDI16 RP0,0xF101
.org 0x43C6
    LDX R0,[RP0] ; dungeon_quest.c:5726      LDX R0,[RP0]
.org 0x43C8
    LDI R1,0x00 ; dungeon_quest.c:5727      LDI R1,0
.org 0x43CB
    ANDI R0,0x01 ; dungeon_quest.c:5728      ANDI R0,1
.org 0x43CE
    LDI R1,0x00 ; dungeon_quest.c:5729      LDI R1,0
.org 0x43D1
    OR R0,R1 ; dungeon_quest.c:5730      OR R0,R1
.org 0x43D3
    LDI16 RP0,0x0000 ; dungeon_quest.c:5731      LDI16 RP0,0
.org 0x43D7
    BNE +2 ; dungeon_quest.c:5732      BNE +2
.org 0x43D9
    INC16 RP0 ; dungeon_quest.c:5733      INC16 RP0
.org 0x43DB
    OR R0,R1 ; dungeon_quest.c:5734      OR R0,R1
.org 0x43DD
    BEQ +2 ; dungeon_quest.c:5735      BEQ L_619
.org 0x43DF
    JR -31 ; dungeon_quest.c:5739      JR L_617
.org 0x43E1
    CALL 0x2678 ; dungeon_quest.c:5742      CALL c_6D75736963
.org 0x43E4
    CALL 0x2726 ; dungeon_quest.c:5743      CALL c_6B6579626F617264
.org 0x43E7
    LD R0,[0x8F27] ; dungeon_quest.c:5744      LD R0,[c_7374617465]
.org 0x43EB
    LDI R1,0x00 ; dungeon_quest.c:5745      LDI R1,0
.org 0x43EE
    OR R0,R1 ; dungeon_quest.c:5746      OR R0,R1
.org 0x43F0
    BNE +3 ; dungeon_quest.c:5747      BNE L_621
.org 0x43F2
    CALL 0x2818 ; dungeon_quest.c:5749      CALL c_696E74726F5F616E696D6174696F6E
.org 0x43F5
    LDI16 RP0,0xF410 ; dungeon_quest.c:5751      LDI16 RP0,0xF410
.org 0x43F9
    LDX R0,[RP0] ; dungeon_quest.c:5752      LDX R0,[RP0]
.org 0x43FB
    LDI R1,0x00 ; dungeon_quest.c:5753      LDI R1,0
.org 0x43FE
    LDI R1,0x00 ; dungeon_quest.c:5754      LDI R1,0
.org 0x4401
    STXI [RP3+0],R0 ; dungeon_quest.c:5755      STXI [RP3+0],R0
.org 0x4404
    LDI16 RP0,0xF411 ; dungeon_quest.c:5756      LDI16 RP0,0xF411
.org 0x4408
    LDX R0,[RP0] ; dungeon_quest.c:5757      LDX R0,[RP0]
.org 0x440A
    LDI R1,0x00 ; dungeon_quest.c:5758      LDI R1,0
.org 0x440D
    LDI R1,0x00 ; dungeon_quest.c:5759      LDI R1,0
.org 0x4410
    STXI [RP3+1],R0 ; dungeon_quest.c:5760      STXI [RP3+1],R0
.org 0x4413
    LDXI R0,[RP3+0] ; dungeon_quest.c:5761      LDXI R0,[RP3+0]
.org 0x4416
    LDI R1,0x00 ; dungeon_quest.c:5762      LDI R1,0
.org 0x4419
    ANDI R0,0x04 ; dungeon_quest.c:5763      ANDI R0,4
.org 0x441C
    LDI R1,0x00 ; dungeon_quest.c:5764      LDI R1,0
.org 0x441F
    OR R0,R1 ; dungeon_quest.c:5765      OR R0,R1
.org 0x4421
    BEQ +27 ; dungeon_quest.c:5766      BEQ L_623
.org 0x4423
    CALL 0x1FBF ; dungeon_quest.c:5768      CALL c_73696C656E6365
.org 0x4426
    LDI16 RP0,0xF200 ; dungeon_quest.c:5769      LDI16 RP0,0xF200
.org 0x442A
    PUSH16 RP0 ; dungeon_quest.c:5770      PUSH16 RP0
.org 0x442C
    LDI16 RP0,0x0000 ; dungeon_quest.c:5771      LDI16 RP0,0x0000
.org 0x4430
    LDI R1,0x00 ; dungeon_quest.c:5772      LDI R1,0
.org 0x4433
    POP16 RP1 ; dungeon_quest.c:5773      POP16 RP1
.org 0x4435
    STX [RP1],R0 ; dungeon_quest.c:5774      STX [RP1],R0
.org 0x4437
    LDI16 RP0,0x0000 ; dungeon_quest.c:5775      LDI16 RP0,0x0000
.org 0x443B
    JMP 0x46C4 ; dungeon_quest.c:5776      JMP L_590
.org 0x443E
    LDXI R0,[RP3+0] ; dungeon_quest.c:5779      LDXI R0,[RP3+0]
.org 0x4441
    LDI R1,0x00 ; dungeon_quest.c:5780      LDI R1,0
.org 0x4444
    ANDI R0,0x08 ; dungeon_quest.c:5781      ANDI R0,8
.org 0x4447
    LDI R1,0x00 ; dungeon_quest.c:5782      LDI R1,0
.org 0x444A
    LDI R1,0x00 ; dungeon_quest.c:5783      LDI R1,0
.org 0x444D
    LDI R1,0x00 ; dungeon_quest.c:5784      LDI R1,0
.org 0x4450
    STXI [RP3+2],R0 ; dungeon_quest.c:5785      STXI [RP3+2],R0
.org 0x4453
    LDXI R0,[RP3+0] ; dungeon_quest.c:5786      LDXI R0,[RP3+0]
.org 0x4456
    LDI R1,0x00 ; dungeon_quest.c:5787      LDI R1,0
.org 0x4459
    ANDI R0,0xF0 ; dungeon_quest.c:5788      ANDI R0,240
.org 0x445C
    LDI R1,0x00 ; dungeon_quest.c:5789      LDI R1,0
.org 0x445F
    LDI R1,0x00 ; dungeon_quest.c:5790      LDI R1,0
.org 0x4462
    LDI R1,0x00 ; dungeon_quest.c:5791      LDI R1,0
.org 0x4465
    STXI [RP3+3],R0 ; dungeon_quest.c:5792      STXI [RP3+3],R0
.org 0x4468
    LD R0,[0x8F27] ; dungeon_quest.c:5793      LD R0,[c_7374617465]
.org 0x446C
    LDI R1,0x00 ; dungeon_quest.c:5794      LDI R1,0
.org 0x446F
    LDI16 RP1,0x0001 ; dungeon_quest.c:5795      LDI16 RP1,0x0001
.org 0x4473
    CMP16 RP0,RP1 ; dungeon_quest.c:5796      CMP16 RP0,RP1
.org 0x4475
    BNE +3 ; dungeon_quest.c:5797      BNE +3
.org 0x4477
    JMP 0x450E ; dungeon_quest.c:5798      JMP L_626
.org 0x447A
    LD R0,[0x8F27] ; dungeon_quest.c:5799      LD R0,[c_7374617465]
.org 0x447E
    LDI R1,0x00 ; dungeon_quest.c:5800      LDI R1,0
.org 0x4481
    LDI16 RP1,0x0004 ; dungeon_quest.c:5801      LDI16 RP1,0x0004
.org 0x4485
    CMP16 RP0,RP1 ; dungeon_quest.c:5802      CMP16 RP0,RP1
.org 0x4487
    BEQ +18 ; dungeon_quest.c:5803      BEQ L_633
.org 0x4489
    LDXI R0,[RP3+2] ; dungeon_quest.c:5805      LDXI R0,[RP3+2]
.org 0x448C
    LDI R1,0x00 ; dungeon_quest.c:5806      LDI R1,0
.org 0x448F
    OR R0,R1 ; dungeon_quest.c:5807      OR R0,R1
.org 0x4491
    LDI16 RP0,0x0000 ; dungeon_quest.c:5808      LDI16 RP0,0
.org 0x4495
    BEQ +2 ; dungeon_quest.c:5809      BEQ +2
.org 0x4497
    INC16 RP0 ; dungeon_quest.c:5810      INC16 RP0
.org 0x4499
    JR +4 ; dungeon_quest.c:5811      JR L_634
.org 0x449B
    LDI16 RP0,0x0000 ; dungeon_quest.c:5813      LDI16 RP0,0
.org 0x449F
    OR R0,R1 ; dungeon_quest.c:5815      OR R0,R1
.org 0x44A1
    BEQ +35 ; dungeon_quest.c:5816      BEQ L_631
.org 0x44A3
    LD R0,[0x8F2C] ; dungeon_quest.c:5818      LD R0,[c_70726576]
.org 0x44A7
    LDI R1,0x00 ; dungeon_quest.c:5819      LDI R1,0
.org 0x44AA
    ANDI R0,0x08 ; dungeon_quest.c:5820      ANDI R0,8
.org 0x44AD
    LDI R1,0x00 ; dungeon_quest.c:5821      LDI R1,0
.org 0x44B0
    OR R0,R1 ; dungeon_quest.c:5822      OR R0,R1
.org 0x44B2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5823      LDI16 RP0,0
.org 0x44B6
    BNE +2 ; dungeon_quest.c:5824      BNE +2
.org 0x44B8
    INC16 RP0 ; dungeon_quest.c:5825      INC16 RP0
.org 0x44BA
    OR R0,R1 ; dungeon_quest.c:5826      OR R0,R1
.org 0x44BC
    LDI16 RP0,0x0000 ; dungeon_quest.c:5827      LDI16 RP0,0
.org 0x44C0
    BEQ +2 ; dungeon_quest.c:5828      BEQ +2
.org 0x44C2
    INC16 RP0 ; dungeon_quest.c:5829      INC16 RP0
.org 0x44C4
    JR +4 ; dungeon_quest.c:5830      JR L_632
.org 0x44C6
    LDI16 RP0,0x0000 ; dungeon_quest.c:5832      LDI16 RP0,0
.org 0x44CA
    OR R0,R1 ; dungeon_quest.c:5834      OR R0,R1
.org 0x44CC
    BEQ +61 ; dungeon_quest.c:5835      BEQ L_629
.org 0x44CE
    CALL 0x1FBF ; dungeon_quest.c:5837      CALL c_73696C656E6365
.org 0x44D1
    LDI16 RP0,0x0000 ; dungeon_quest.c:5838      LDI16 RP0,0x0000
.org 0x44D5
    LDI R1,0x00 ; dungeon_quest.c:5839      LDI R1,0
.org 0x44D8
    ST [0x8F23],R0 ; dungeon_quest.c:5840      ST [c_6C6576656C+0],R0
.org 0x44DC
    LDI16 RP0,0x000C ; dungeon_quest.c:5841      LDI16 RP0,0x000C
.org 0x44E0
    LDI R1,0x00 ; dungeon_quest.c:5842      LDI R1,0
.org 0x44E3
    ST [0x8F24],R0 ; dungeon_quest.c:5843      ST [c_6870+0],R0
.org 0x44E7
    LDI16 RP0,0x0000 ; dungeon_quest.c:5844      LDI16 RP0,0x0000
.org 0x44EB
    LDI R1,0x00 ; dungeon_quest.c:5845      LDI R1,0
.org 0x44EE
    ST [0x8F25],R0 ; dungeon_quest.c:5846      ST [c_67656D73+0],R0
.org 0x44F2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5847      LDI16 RP0,0x0000
.org 0x44F6
    LDI R1,0x00 ; dungeon_quest.c:5848      LDI R1,0
.org 0x44F9
    ST [0x8F59],R0 ; dungeon_quest.c:5849      ST [c_6B696C6C73+0],R0
.org 0x44FD
    LDI16 RP0,0x0001 ; dungeon_quest.c:5850      LDI16 RP0,0x0001
.org 0x4501
    LDI R1,0x00 ; dungeon_quest.c:5851      LDI R1,0
.org 0x4504
    ST [0x8F27],R0 ; dungeon_quest.c:5852      ST [c_7374617465+0],R0
.org 0x4508
    CALL 0x22BB ; dungeon_quest.c:5853      CALL c_7365747570
.org 0x450B
    JMP 0x46AA ; dungeon_quest.c:5857      JMP L_627
.org 0x450E
    LD R0,[0x8F2D] ; dungeon_quest.c:5859      LD R0,[c_64656C6179]
.org 0x4512
    LDI R1,0x00 ; dungeon_quest.c:5860      LDI R1,0
.org 0x4515
    OR R0,R1 ; dungeon_quest.c:5861      OR R0,R1
.org 0x4517
    BEQ +16 ; dungeon_quest.c:5862      BEQ L_637
.org 0x4519
    LD R0,[0x8F2D] ; dungeon_quest.c:5864      LD R0,[c_64656C6179]
.org 0x451D
    LDI R1,0x00 ; dungeon_quest.c:5865      LDI R1,0
.org 0x4520
    DEC16 RP0 ; dungeon_quest.c:5866      DEC16 RP0
.org 0x4522
    LDI R1,0x00 ; dungeon_quest.c:5867      LDI R1,0
.org 0x4525
    ST [0x8F2D],R0 ; dungeon_quest.c:5868      ST [c_64656C6179+0],R0
.org 0x4529
    LDXI R0,[RP3+3] ; dungeon_quest.c:5870      LDXI R0,[RP3+3]
.org 0x452C
    LDI R1,0x00 ; dungeon_quest.c:5871      LDI R1,0
.org 0x452F
    OR R0,R1 ; dungeon_quest.c:5872      OR R0,R1
.org 0x4531
    BEQ +86 ; dungeon_quest.c:5873      BEQ L_641
.org 0x4533
    LD R0,[0x8F2D] ; dungeon_quest.c:5875      LD R0,[c_64656C6179]
.org 0x4537
    LDI R1,0x00 ; dungeon_quest.c:5876      LDI R1,0
.org 0x453A
    OR R0,R1 ; dungeon_quest.c:5877      OR R0,R1
.org 0x453C
    LDI16 RP0,0x0000 ; dungeon_quest.c:5878      LDI16 RP0,0
.org 0x4540
    BNE +2 ; dungeon_quest.c:5879      BNE +2
.org 0x4542
    INC16 RP0 ; dungeon_quest.c:5880      INC16 RP0
.org 0x4544
    OR R0,R1 ; dungeon_quest.c:5881      OR R0,R1
.org 0x4546
    BNE +49 ; dungeon_quest.c:5882      BNE L_643
.org 0x4548
    LDXI R0,[RP3+3] ; dungeon_quest.c:5884      LDXI R0,[RP3+3]
.org 0x454B
    LDI R1,0x00 ; dungeon_quest.c:5885      LDI R1,0
.org 0x454E
    PUSH16 RP0 ; dungeon_quest.c:5886      PUSH16 RP0
.org 0x4550
    LD R0,[0x8F2C] ; dungeon_quest.c:5887      LD R0,[c_70726576]
.org 0x4554
    LDI R1,0x00 ; dungeon_quest.c:5888      LDI R1,0
.org 0x4557
    ANDI R0,0xF0 ; dungeon_quest.c:5889      ANDI R0,240
.org 0x455A
    LDI R1,0x00 ; dungeon_quest.c:5890      LDI R1,0
.org 0x455D
    MOV16 RP1,RP0 ; dungeon_quest.c:5891      MOV16 RP1,RP0
.org 0x455F
    POP16 RP0 ; dungeon_quest.c:5892      POP16 RP0
.org 0x4561
    CMP16 RP0,RP1 ; dungeon_quest.c:5893      CMP16 RP0,RP1
.org 0x4563
    LDI16 RP0,0x0001 ; dungeon_quest.c:5894      LDI16 RP0,1
.org 0x4567
    BNE +4 ; dungeon_quest.c:5895      BNE +4
.org 0x4569
    LDI16 RP0,0x0000 ; dungeon_quest.c:5896      LDI16 RP0,0
.org 0x456D
    OR R0,R1 ; dungeon_quest.c:5897      OR R0,R1
.org 0x456F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5898      LDI16 RP0,0
.org 0x4573
    BEQ +2 ; dungeon_quest.c:5899      BEQ +2
.org 0x4575
    INC16 RP0 ; dungeon_quest.c:5900      INC16 RP0
.org 0x4577
    JR +4 ; dungeon_quest.c:5901      JR L_644
.org 0x4579
    LDI16 RP0,0x0001 ; dungeon_quest.c:5903      LDI16 RP0,1
.org 0x457D
    OR R0,R1 ; dungeon_quest.c:5905      OR R0,R1
.org 0x457F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5906      LDI16 RP0,0
.org 0x4583
    BEQ +2 ; dungeon_quest.c:5907      BEQ +2
.org 0x4585
    INC16 RP0 ; dungeon_quest.c:5908      INC16 RP0
.org 0x4587
    JR +4 ; dungeon_quest.c:5909      JR L_642
.org 0x4589
    LDI16 RP0,0x0000 ; dungeon_quest.c:5911      LDI16 RP0,0
.org 0x458D
    OR R0,R1 ; dungeon_quest.c:5913      OR R0,R1
.org 0x458F
    BEQ +27 ; dungeon_quest.c:5914      BEQ L_639
.org 0x4591
    LDI16 RP0,0x0006 ; dungeon_quest.c:5916      LDI16 RP0,0x0006
.org 0x4595
    LDI R1,0x00 ; dungeon_quest.c:5917      LDI R1,0
.org 0x4598
    ST [0x8F2D],R0 ; dungeon_quest.c:5918      ST [c_64656C6179+0],R0
.org 0x459C
    LDXI R0,[RP3+3] ; dungeon_quest.c:5919      LDXI R0,[RP3+3]
.org 0x459F
    LDI R1,0x00 ; dungeon_quest.c:5920      LDI R1,0
.org 0x45A2
    LDI R1,0x00 ; dungeon_quest.c:5921      LDI R1,0
.org 0x45A5
    PUSH16 RP0 ; dungeon_quest.c:5922      PUSH16 RP0
.org 0x45A7
    CALL 0x3DAD ; dungeon_quest.c:5923      CALL c_6D6F7665
.org 0x45AA
    ADJSP +2 ; dungeon_quest.c:5924      ADJSP +2
.org 0x45AC
    LD R0,[0x8F27] ; dungeon_quest.c:5927      LD R0,[c_7374617465]
.org 0x45B0
    LDI R1,0x00 ; dungeon_quest.c:5928      LDI R1,0
.org 0x45B3
    LDI16 RP1,0x0001 ; dungeon_quest.c:5929      LDI16 RP1,0x0001
.org 0x45B7
    CMP16 RP0,RP1 ; dungeon_quest.c:5930      CMP16 RP0,RP1
.org 0x45B9
    BEQ +3 ; dungeon_quest.c:5931      BEQ +3
.org 0x45BB
    JMP 0x46AA ; dungeon_quest.c:5932      JMP L_646
.org 0x45BE
    LD R0,[0x8F58] ; dungeon_quest.c:5933      LD R0,[c_696E76756C]
.org 0x45C2
    LDI R1,0x00 ; dungeon_quest.c:5934      LDI R1,0
.org 0x45C5
    OR R0,R1 ; dungeon_quest.c:5935      OR R0,R1
.org 0x45C7
    BEQ +16 ; dungeon_quest.c:5936      BEQ L_649
.org 0x45C9
    LD R0,[0x8F58] ; dungeon_quest.c:5938      LD R0,[c_696E76756C]
.org 0x45CD
    LDI R1,0x00 ; dungeon_quest.c:5939      LDI R1,0
.org 0x45D0
    DEC16 RP0 ; dungeon_quest.c:5940      DEC16 RP0
.org 0x45D2
    LDI R1,0x00 ; dungeon_quest.c:5941      LDI R1,0
.org 0x45D5
    ST [0x8F58],R0 ; dungeon_quest.c:5942      ST [c_696E76756C+0],R0
.org 0x45D9
    LD R0,[0x8F55] ; dungeon_quest.c:5944      LD R0,[c_666972655F64656C6179]
.org 0x45DD
    LDI R1,0x00 ; dungeon_quest.c:5945      LDI R1,0
.org 0x45E0
    OR R0,R1 ; dungeon_quest.c:5946      OR R0,R1
.org 0x45E2
    BEQ +16 ; dungeon_quest.c:5947      BEQ L_651
.org 0x45E4
    LD R0,[0x8F55] ; dungeon_quest.c:5949      LD R0,[c_666972655F64656C6179]
.org 0x45E8
    LDI R1,0x00 ; dungeon_quest.c:5950      LDI R1,0
.org 0x45EB
    DEC16 RP0 ; dungeon_quest.c:5951      DEC16 RP0
.org 0x45ED
    LDI R1,0x00 ; dungeon_quest.c:5952      LDI R1,0
.org 0x45F0
    ST [0x8F55],R0 ; dungeon_quest.c:5953      ST [c_666972655F64656C6179+0],R0
.org 0x45F4
    LD R0,[0x8F5E] ; dungeon_quest.c:5955      LD R0,[c_73706163655F646F776E]
.org 0x45F8
    LDI R1,0x00 ; dungeon_quest.c:5956      LDI R1,0
.org 0x45FB
    OR R0,R1 ; dungeon_quest.c:5957      OR R0,R1
.org 0x45FD
    BNE +24 ; dungeon_quest.c:5958      BNE L_657
.org 0x45FF
    LDXI R0,[RP3+0] ; dungeon_quest.c:5960      LDXI R0,[RP3+0]
.org 0x4602
    LDI R1,0x00 ; dungeon_quest.c:5961      LDI R1,0
.org 0x4605
    ANDI R0,0x01 ; dungeon_quest.c:5962      ANDI R0,1
.org 0x4608
    LDI R1,0x00 ; dungeon_quest.c:5963      LDI R1,0
.org 0x460B
    OR R0,R1 ; dungeon_quest.c:5964      OR R0,R1
.org 0x460D
    LDI16 RP0,0x0000 ; dungeon_quest.c:5965      LDI16 RP0,0
.org 0x4611
    BEQ +2 ; dungeon_quest.c:5966      BEQ +2
.org 0x4613
    INC16 RP0 ; dungeon_quest.c:5967      INC16 RP0
.org 0x4615
    JR +4 ; dungeon_quest.c:5968      JR L_658
.org 0x4617
    LDI16 RP0,0x0001 ; dungeon_quest.c:5970      LDI16 RP0,1
.org 0x461B
    OR R0,R1 ; dungeon_quest.c:5972      OR R0,R1
.org 0x461D
    BNE +24 ; dungeon_quest.c:5973      BNE L_655
.org 0x461F
    LDXI R0,[RP3+1] ; dungeon_quest.c:5975      LDXI R0,[RP3+1]
.org 0x4622
    LDI R1,0x00 ; dungeon_quest.c:5976      LDI R1,0
.org 0x4625
    ANDI R0,0x01 ; dungeon_quest.c:5977      ANDI R0,1
.org 0x4628
    LDI R1,0x00 ; dungeon_quest.c:5978      LDI R1,0
.org 0x462B
    OR R0,R1 ; dungeon_quest.c:5979      OR R0,R1
.org 0x462D
    LDI16 RP0,0x0000 ; dungeon_quest.c:5980      LDI16 RP0,0
.org 0x4631
    BEQ +2 ; dungeon_quest.c:5981      BEQ +2
.org 0x4633
    INC16 RP0 ; dungeon_quest.c:5982      INC16 RP0
.org 0x4635
    JR +4 ; dungeon_quest.c:5983      JR L_656
.org 0x4637
    LDI16 RP0,0x0001 ; dungeon_quest.c:5985      LDI16 RP0,1
.org 0x463B
    OR R0,R1 ; dungeon_quest.c:5987      OR R0,R1
.org 0x463D
    BEQ +3 ; dungeon_quest.c:5988      BEQ L_653
.org 0x463F
    CALL 0x3662 ; dungeon_quest.c:5990      CALL c_73686F6F74
.org 0x4642
    LD R0,[0x8F57] ; dungeon_quest.c:5992      LD R0,[c_62756C6C65745F636C6F636B]
.org 0x4646
    LDI R1,0x00 ; dungeon_quest.c:5993      LDI R1,0
.org 0x4649
    INC16 RP0 ; dungeon_quest.c:5994      INC16 RP0
.org 0x464B
    LDI R1,0x00 ; dungeon_quest.c:5995      LDI R1,0
.org 0x464E
    ST [0x8F57],R0 ; dungeon_quest.c:5996      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x4652
    LDI16 RP1,0x0002 ; dungeon_quest.c:5997      LDI16 RP1,0x0002
.org 0x4656
    CMP16 RP0,RP1 ; dungeon_quest.c:5998      CMP16 RP0,RP1
.org 0x4658
    BLT +14 ; dungeon_quest.c:5999      BLT L_659
.org 0x465A
    LDI16 RP0,0x0000 ; dungeon_quest.c:6001      LDI16 RP0,0x0000
.org 0x465E
    LDI R1,0x00 ; dungeon_quest.c:6002      LDI R1,0
.org 0x4661
    ST [0x8F57],R0 ; dungeon_quest.c:6003      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x4665
    CALL 0x3777 ; dungeon_quest.c:6004      CALL c_62756C6C657473
.org 0x4668
    LD R0,[0x8F56] ; dungeon_quest.c:6007      LD R0,[c_656E656D795F636C6F636B]
.org 0x466C
    LDI R1,0x00 ; dungeon_quest.c:6008      LDI R1,0
.org 0x466F
    INC16 RP0 ; dungeon_quest.c:6009      INC16 RP0
.org 0x4671
    LDI R1,0x00 ; dungeon_quest.c:6010      LDI R1,0
.org 0x4674
    ST [0x8F56],R0 ; dungeon_quest.c:6011      ST [c_656E656D795F636C6F636B+0],R0
.org 0x4678
    PUSH16 RP0 ; dungeon_quest.c:6012      PUSH16 RP0
.org 0x467A
    LDI16 RP0,0x0012 ; dungeon_quest.c:6013      LDI16 RP0,0x0012
.org 0x467E
    PUSH16 RP0 ; dungeon_quest.c:6014      PUSH16 RP0
.org 0x4680
    LD R0,[0x8F23] ; dungeon_quest.c:6015      LD R0,[c_6C6576656C]
.org 0x4684
    LDI R1,0x00 ; dungeon_quest.c:6016      LDI R1,0
.org 0x4687
    LDI16 RP1,0x0003 ; dungeon_quest.c:6017      LDI16 RP1,0x0003
.org 0x468B
    CALL 0x46CE ; dungeon_quest.c:6018      CALL __mul
.org 0x468E
    MOV16 RP1,RP0 ; dungeon_quest.c:6019      MOV16 RP1,RP0
.org 0x4690
    POP16 RP0 ; dungeon_quest.c:6020      POP16 RP0
.org 0x4692
    SUB16 RP0,RP1 ; dungeon_quest.c:6021      SUB16 RP0,RP1
.org 0x4694
    MOV16 RP1,RP0 ; dungeon_quest.c:6022      MOV16 RP1,RP0
.org 0x4696
    POP16 RP0 ; dungeon_quest.c:6023      POP16 RP0
.org 0x4698
    CMP16 RP0,RP1 ; dungeon_quest.c:6024      CMP16 RP0,RP1
.org 0x469A
    BLT +14 ; dungeon_quest.c:6025      BLT L_662
.org 0x469C
    LDI16 RP0,0x0000 ; dungeon_quest.c:6027      LDI16 RP0,0x0000
.org 0x46A0
    LDI R1,0x00 ; dungeon_quest.c:6028      LDI R1,0
.org 0x46A3
    ST [0x8F56],R0 ; dungeon_quest.c:6029      ST [c_656E656D795F636C6F636B+0],R0
.org 0x46A7
    CALL 0x2FE7 ; dungeon_quest.c:6030      CALL c_656E656D696573
.org 0x46AA
    LDXI R0,[RP3+0] ; dungeon_quest.c:6037      LDXI R0,[RP3+0]
.org 0x46AD
    LDI R1,0x00 ; dungeon_quest.c:6038      LDI R1,0
.org 0x46B0
    LDI R1,0x00 ; dungeon_quest.c:6039      LDI R1,0
.org 0x46B3
    ST [0x8F2C],R0 ; dungeon_quest.c:6040      ST [c_70726576+0],R0
.org 0x46B7
    JMP 0x43A2 ; dungeon_quest.c:6043      JMP L_607
.org 0x46BA
    LDI16 RP0,0x0000 ; dungeon_quest.c:6046      LDI16 RP0,0x0000
.org 0x46BE
    JR +4 ; dungeon_quest.c:6047      JR L_590
.org 0x46C0
    LDI16 RP0,0x0000 ; dungeon_quest.c:6049      LDI16 RP0,0
.org 0x46C4
    LDI16 RP1,0x0010 ; dungeon_quest.c:6051      LDI16 RP1,16
.org 0x46C8
    ADD16 RP3,RP1 ; dungeon_quest.c:6052      ADD16 RP3,RP1
.org 0x46CA
    RET ; dungeon_quest.c:6053      RET
.org 0x46CB
    HALT ; dungeon_quest.c:6055      HALT
.org 0x46CC
    JR -3 ; dungeon_quest.c:6056      JR __frame_fault
.org 0x46CE
    LDI16 RP2,0x0000 ; dungeon_quest.c:6059      LDI16 RP2,0
.org 0x46D2
    SHR R3 ; dungeon_quest.c:6061      SHR R3
.org 0x46D4
    RCR R2 ; dungeon_quest.c:6062      RCR R2
.org 0x46D6
    BCC +2 ; dungeon_quest.c:6063      BCC __mul_next
.org 0x46D8
    ADD16 RP2,RP0 ; dungeon_quest.c:6064      ADD16 RP2,RP0
.org 0x46DA
    ADD16 RP0,RP0 ; dungeon_quest.c:6066      ADD16 RP0,RP0
.org 0x46DC
    TEST R3,R3 ; dungeon_quest.c:6067      TEST R3,R3
.org 0x46DE
    BNE -14 ; dungeon_quest.c:6068      BNE __mul_loop
.org 0x46E0
    TEST R2,R2 ; dungeon_quest.c:6069      TEST R2,R2
.org 0x46E2
    BNE -18 ; dungeon_quest.c:6070      BNE __mul_loop
.org 0x46E4
    MOV16 RP0,RP2 ; dungeon_quest.c:6071      MOV16 RP0,RP2
.org 0x46E6
    RET ; dungeon_quest.c:6072      RET
.org 0x46E7
    PUSH16 RP3 ; dungeon_quest.c:6077      PUSH16 RP3
.org 0x46E9
    LDI R7,0x00 ; dungeon_quest.c:6078      LDI R7,0
.org 0x46EC
    TEST R1,R1 ; dungeon_quest.c:6079      TEST R1,R1
.org 0x46EE
    BPL +9 ; dungeon_quest.c:6080      BPL __div_rhs
.org 0x46F0
    NOT R0 ; dungeon_quest.c:6081      NOT R0
.org 0x46F2
    NOT R1 ; dungeon_quest.c:6082      NOT R1
.org 0x46F4
    INC16 RP0 ; dungeon_quest.c:6083      INC16 RP0
.org 0x46F6
    LDI R7,0x03 ; dungeon_quest.c:6084      LDI R7,3
.org 0x46F9
    TEST R3,R3 ; dungeon_quest.c:6086      TEST R3,R3
.org 0x46FB
    BPL +16 ; dungeon_quest.c:6087      BPL __div_run
.org 0x46FD
    NOT R2 ; dungeon_quest.c:6088      NOT R2
.org 0x46FF
    NOT R3 ; dungeon_quest.c:6089      NOT R3
.org 0x4701
    INC16 RP1 ; dungeon_quest.c:6090      INC16 RP1
.org 0x4703
    XORI R7,0x01 ; dungeon_quest.c:6091      XORI R7,1
.org 0x4706
    JR +5 ; dungeon_quest.c:6092      JR __div_run
.org 0x4708
    PUSH16 RP3 ; dungeon_quest.c:6094      PUSH16 RP3
.org 0x470A
    LDI R7,0x00 ; dungeon_quest.c:6095      LDI R7,0
.org 0x470D
    MOV R6,R2 ; dungeon_quest.c:6097      MOV R6,R2
.org 0x470F
    OR R6,R3 ; dungeon_quest.c:6098      OR R6,R3
.org 0x4711
    BEQ +46 ; dungeon_quest.c:6099      BEQ __div_zero
.org 0x4713
    LDI R6,0x10 ; dungeon_quest.c:6100      LDI R6,16
.org 0x4716
    LDI16 RP2,0x0000 ; dungeon_quest.c:6101      LDI16 RP2,0
.org 0x471A
    ADD16 RP0,RP0 ; dungeon_quest.c:6103      ADD16 RP0,RP0
.org 0x471C
    ADC16 RP2,RP2 ; dungeon_quest.c:6104      ADC16 RP2,RP2
.org 0x471E
    CMP16 RP2,RP1 ; dungeon_quest.c:6105      CMP16 RP2,RP1
.org 0x4720
    BLO +4 ; dungeon_quest.c:6106      BLO __div_next
.org 0x4722
    SUB16 RP2,RP1 ; dungeon_quest.c:6107      SUB16 RP2,RP1
.org 0x4724
    INC16 RP0 ; dungeon_quest.c:6108      INC16 RP0
.org 0x4726
    DEC R6 ; dungeon_quest.c:6110      DEC R6
.org 0x4728
    BNE -16 ; dungeon_quest.c:6111      BNE __div_loop
.org 0x472A
    SHR R7 ; dungeon_quest.c:6112      SHR R7
.org 0x472C
    BCC +6 ; dungeon_quest.c:6113      BCC __div_sign_r
.org 0x472E
    NOT R0 ; dungeon_quest.c:6114      NOT R0
.org 0x4730
    NOT R1 ; dungeon_quest.c:6115      NOT R1
.org 0x4732
    INC16 RP0 ; dungeon_quest.c:6116      INC16 RP0
.org 0x4734
    SHR R7 ; dungeon_quest.c:6118      SHR R7
.org 0x4736
    BCC +6 ; dungeon_quest.c:6119      BCC __div_done
.org 0x4738
    NOT R4 ; dungeon_quest.c:6120      NOT R4
.org 0x473A
    NOT R5 ; dungeon_quest.c:6121      NOT R5
.org 0x473C
    INC16 RP2 ; dungeon_quest.c:6122      INC16 RP2
.org 0x473E
    POP16 RP3 ; dungeon_quest.c:6124      POP16 RP3
.org 0x4740
    RET ; dungeon_quest.c:6125      RET
.org 0x4741
    HALT ; dungeon_quest.c:6127      HALT
.org 0x4742
    JR -3 ; dungeon_quest.c:6128      JR __div_zero
.org 0x4744
    .byte 0x44,0x45,0x50,0x54,0x48,0x00
.org 0x474A
    .byte 0x48,0x50,0x00
.org 0x474D
    .byte 0x47,0x45,0x4D,0x53,0x00
.org 0x4752
    .byte 0x4B,0x45,0x59,0x00
.org 0x4756
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x53,0x50,0x41
.org 0x4766
    .byte 0x43,0x45,0x20,0x46,0x49,0x52,0x45,0x00
.org 0x476E
    .byte 0x44,0x55,0x4E,0x47,0x45,0x4F,0x4E,0x20,0x51,0x55,0x45,0x53,0x54,0x00
.org 0x477C
    .byte 0x54,0x48,0x45,0x20,0x54,0x48,0x52,0x45,0x45,0x20,0x56,0x41,0x55,0x4C,0x54,0x53
.org 0x478C
    .byte 0x20,0x4F,0x46,0x20,0x41,0x53,0x48,0x00
.org 0x4794
    .byte 0x46,0x49,0x4E,0x44,0x20,0x54,0x48,0x45,0x20,0x4B,0x45,0x59,0x20,0x4F,0x4E,0x20
.org 0x47A4
    .byte 0x45,0x41,0x43,0x48,0x20,0x46,0x4C,0x4F,0x4F,0x52,0x00
.org 0x47AF
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x54,0x4F,0x20,0x41,0x55,0x54,0x4F,0x20,0x41,0x49
.org 0x47BF
    .byte 0x4D,0x20,0x41,0x4E,0x44,0x20,0x46,0x49,0x52,0x45,0x00
.org 0x47CA
    .byte 0x47,0x45,0x4D,0x53,0x20,0x53,0x43,0x4F,0x52,0x45,0x20,0x20,0x50,0x4F,0x54,0x49
.org 0x47DA
    .byte 0x4F,0x4E,0x53,0x20,0x48,0x45,0x41,0x4C,0x00
.org 0x47E3
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x47F3
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x47F8
    .byte 0x54,0x48,0x45,0x20,0x56,0x41,0x55,0x4C,0x54,0x53,0x20,0x41,0x52,0x45,0x20,0x43
.org 0x4808
    .byte 0x4F,0x4E,0x51,0x55,0x45,0x52,0x45,0x44,0x00
.org 0x4811
    .byte 0x4C,0x4F,0x53,0x54,0x20,0x49,0x4E,0x20,0x54,0x48,0x45,0x20,0x44,0x41,0x52,0x4B
.org 0x4821
    .byte 0x00
.org 0x4822
    .byte 0x47,0x45,0x4D,0x53,0x20,0x46,0x4F,0x55,0x4E,0x44,0x00
.org 0x482D
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52
.org 0x483D
    .byte 0x45,0x54,0x52,0x59,0x00
.org 0x4842
    .byte 0x56,0x41,0x55,0x4C,0x54,0x20,0x43,0x4C,0x45,0x41,0x52,0x45,0x44,0x00
.org 0x4850
    .byte 0x45,0x4E,0x54,0x45,0x52,0x49,0x4E,0x47,0x20,0x44,0x45,0x50,0x54,0x48,0x00
.org 0x485F
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x486F
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x487F
    .byte 0x44,0x44,0x44,0x44,0x45,0x55,0x45,0x55,0x45,0x55,0x45,0x55,0x44,0x44,0x44,0x44
.org 0x488F
    .byte 0x55,0x45,0x55,0x45,0x55,0x45,0x55,0x45,0x44,0x44,0x44,0x44,0x33,0x33,0x33,0x33
.org 0x489F
    .byte 0x33,0x33,0x33,0x33,0x36,0x66,0x66,0x63,0x36,0x77,0x77,0x63,0x36,0x76,0x76,0x63
.org 0x48AF
    .byte 0x36,0x77,0x77,0x63,0x36,0x76,0x76,0x63,0x36,0x66,0x66,0x63,0x33,0x33,0x33,0x33
.org 0x48BF
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x19,0x11,0x11,0x11,0x99,0x91,0x11
.org 0x48CF
    .byte 0x11,0x19,0x11,0x11,0x11,0x19,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x48DF
    .byte 0x11,0x11,0x11,0x11,0x11,0x1A,0xA1,0x11,0x11,0xAA,0xAA,0x11,0x11,0xAF,0xAA,0x11
.org 0x48EF
    .byte 0x11,0x1A,0xA1,0x11,0x11,0x1A,0xA1,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x48FF
    .byte 0x11,0x11,0x11,0x11,0x11,0x1C,0xC1,0x11,0x11,0x1C,0xC1,0x11,0x1C,0xCC,0xCC,0xC1
.org 0x490F
    .byte 0x1C,0xCC,0xCC,0xC1,0x11,0x1C,0xC1,0x11,0x11,0x1C,0xC1,0x11,0x11,0x11,0x11,0x11
.org 0x491F
    .byte 0x11,0x11,0x11,0x11,0x11,0x88,0x88,0x11,0x18,0xFF,0xFF,0x81,0x18,0xF8,0x8F,0x81
.org 0x492F
    .byte 0x18,0x88,0x88,0x81,0x11,0x88,0x88,0x11,0x11,0x81,0x18,0x11,0x11,0x11,0x11,0x11
.org 0x493F
    .byte 0x11,0x11,0x11,0x11,0x11,0x1B,0xB1,0x11,0x11,0xBB,0xBB,0x11,0x1B,0xFB,0xFB,0xB1
.org 0x494F
    .byte 0x1B,0xBB,0xBB,0xB1,0x11,0xBB,0xBB,0x11,0x1B,0x1B,0xB1,0xB1,0x11,0x11,0x11,0x11
.org 0x495F
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x1F,0xF1,0x11,0x11,0xFF,0xFF,0x11
.org 0x496F
    .byte 0x11,0xFF,0xFF,0x11,0x11,0x1F,0xF1,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x497F
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x498F
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x499F
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x49AF
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x49BF
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x49CF
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x49DF
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x49EF
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x49FF
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x4A0F
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x4A1F
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x4A2F
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x4A3F
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x4A4F
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x4A5F
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x4A6F
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x4A7B
    .byte 0x00,0x00,0x00,0x9A,0xB2,0x00,0x7A,0xC8,0x00,0x07,0xE1,0x00,0x9A,0x0B,0x01,0x35
.org 0x4A8B
    .byte 0x65,0x01,0x34,0x17,0x02,0x51,0xA2,0x02,0x6A,0xCA,0x02,0xE7,0x21,0x03,0x1A,0x84
.org 0x4A9B
    .byte 0x03,0xA0,0xB9,0x03,0x69,0x2E,0x04,0x7E,0xB1,0x04,0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x4AAB
    .byte 0x00,0x00,0x12,0x01,0x23,0x02,0x34,0x03,0x45,0x04,0x67,0x06,0x89,0x08,0xAB,0x0A
.org 0x4ABB
    .byte 0xCD,0x0C,0xEF,0x0E,0xCF,0x0C,0x8E,0x03,0x4F,0x02,0xAF,0x05,0xFF,0x0A,0xFF,0x0F
.org 0x4ACB
    .byte 0x03,0x00,0x06,0x08,0x05,0x00,0x08,0x0A,0x03,0x06,0x08,0x00,0x02,0x05,0x07,0x00
.org 0x4ADB
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4AEB
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4AFB
    .byte 0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4B0B
    .byte 0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x23
.org 0x4B1B
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4B2B
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4B3B
    .byte 0x23,0x2E,0x23,0x23,0x23,0x4B,0x23,0x2E,0x23,0x23,0x2E,0x23,0x47,0x2E,0x2E,0x2E
.org 0x4B4B
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x45,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4B5B
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x4B6B
    .byte 0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E
.org 0x4B7B
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4B8B
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4B9B
    .byte 0x48,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4BAB
    .byte 0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4BBB
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4BCB
    .byte 0x2E,0x2E,0x23,0x4D,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4BDB
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x48,0x2E,0x47,0x2E,0x23
.org 0x4BEB
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4BFB
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4C0B
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4C1B
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4C2B
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23
.org 0x4C3B
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4C4B
    .byte 0x23,0x4D,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4C5B
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4C6B
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4C7B
    .byte 0x2E,0x2E,0x2E,0x23,0x23,0x48,0x2E,0x2E,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x23
.org 0x4C8B
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4C9B
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4CAB
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4CBB
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4CCB
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4CDB
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x4D,0x23,0x2E,0x23,0x23,0x2E,0x2E
.org 0x4CEB
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4CFB
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4D0B
    .byte 0x23,0x47,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x4D
.org 0x4D1B
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x4D2B
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4D3B
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4D4B
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4D5B
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4D6B
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4D7B
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4D8B
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x47,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x4D9B
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4DAB
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4DBB
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4DCB
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4DDB
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4DEB
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4DFB
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x4E01
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E11
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E21
    .byte 0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x4E31
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4E41
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x4E51
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4E61
    .byte 0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4E71
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x48,0x23
.org 0x4E81
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x45,0x23,0x23,0x2E,0x23,0x2E
.org 0x4E91
    .byte 0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x47
.org 0x4EA1
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4EB1
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4EC1
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x4B,0x2E
.org 0x4ED1
    .byte 0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4EE1
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x4D
.org 0x4EF1
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4F01
    .byte 0x2E,0x23,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x4F11
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23
.org 0x4F21
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4F31
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4F41
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x4F51
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x2E
.org 0x4F61
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4F71
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x23
.org 0x4F81
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4F91
    .byte 0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x48,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4FA1
    .byte 0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x4FB1
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4FC1
    .byte 0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4FD1
    .byte 0x2E,0x23,0x4D,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4FE1
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x4FF1
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5001
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23
.org 0x5011
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5021
    .byte 0x2E,0x4D,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5031
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5041
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5051
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5061
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x47,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5071
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x5081
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5091
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x50A1
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x4D,0x2E
.org 0x50B1
    .byte 0x2E,0x23,0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x50C1
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x50D1
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x50E1
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x48,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x50F1
    .byte 0x2E,0x2E,0x2E,0x47,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5101
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5111
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5121
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x5127
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5137
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5147
    .byte 0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5157
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5167
    .byte 0x2E,0x2E,0x47,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5177
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x5187
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x4D,0x48,0x2E,0x2E
.org 0x5197
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E
.org 0x51A7
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23
.org 0x51B7
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x51C7
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x4D,0x2E,0x23,0x23
.org 0x51D7
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x51E7
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x51F7
    .byte 0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5207
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x5217
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5227
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x47,0x2E,0x23,0x2E,0x2E
.org 0x5237
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5247
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5257
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E
.org 0x5267
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5277
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E
.org 0x5287
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5297
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x52A7
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x52B7
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x47,0x2E,0x23
.org 0x52C7
    .byte 0x2E,0x2E,0x45,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x52D7
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x52E7
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x52F7
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5307
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5317
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x48,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5327
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E
.org 0x5337
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x5347
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5357
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x5367
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x4D
.org 0x5377
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5387
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x4D,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5397
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x53A7
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x53B7
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x48,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x53C7
    .byte 0x4D,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x47,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x53D7
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x53E7
    .byte 0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x53F7
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x4D,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5407
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x4B,0x2E,0x2E,0x23
.org 0x5417
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5427
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5437
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5447
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x544D
    .byte 0x00,0x00,0x09,0x00,0x00,0x06,0x00,0x00,0x04,0x00,0x80,0x02,0x00,0x80,0x01,0x00
.org 0x545D
    .byte 0xC0,0x00
.org 0x545F
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x546F
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x547F
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x548F
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x549F
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x54AF
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x54BF
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x54CF
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x54DF
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x54EF
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x54F5
    .byte 0x22,0x00,0x25,0x27,0x29,0x27,0x25,0x22,0x1E,0x00,0x22,0x23,0x25,0x23,0x22,0x1E
.org 0x5505
    .byte 0x22,0x25,0x2A,0x00,0x29,0x25,0x22,0x00,0x20,0x22,0x25,0x29,0x27,0x25,0x20,0x00
.org 0x5515
    .byte 0x27,0x29,0x2A,0x2E,0x2C,0x2A,0x29,0x27,0x23,0x27,0x2C,0x00,0x2A,0x27,0x23,0x00
.org 0x5525
    .byte 0x22,0x26,0x29,0x2E,0x2C,0x29,0x26,0x22,0x27,0x00,0x22,0x1E,0x1B,0x00,0x00,0x00
.org 0x5535
    .byte 0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00,0x00,0x00,0x0B,0x00,0x00,0x00,0x0B,0x00
.org 0x5545
    .byte 0x06,0x00,0x12,0x00,0x06,0x00,0x12,0x00,0x01,0x00,0x0D,0x00,0x01,0x00,0x0D,0x00
.org 0x5555
    .byte 0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00,0x08,0x00,0x14,0x00,0x08,0x00,0x14,0x00
.org 0x5565
    .byte 0x00,0x00,0x0A,0x00,0x00,0x00,0x0A,0x00,0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00
.org 0x5575
    .byte 0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12,0x0B,0x0F,0x12,0x0F,0x0B,0x0F,0x12,0x0F
.org 0x5585
    .byte 0x12,0x16,0x19,0x16,0x12,0x16,0x19,0x16,0x0D,0x11,0x14,0x11,0x0D,0x11,0x14,0x11
.org 0x5595
    .byte 0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12,0x14,0x17,0x1B,0x17,0x14,0x17,0x1B,0x17
.org 0x55A5
    .byte 0x0A,0x0E,0x11,0x0E,0x0A,0x0E,0x11,0x0E,0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12
.org 0x55B5
    .byte 0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x0F,0x00,0x00,0x00,0x12,0x00,0x00,0x00
.org 0x55C5
    .byte 0x16,0x00,0x00,0x00,0x19,0x00,0x00,0x00,0x11,0x00,0x00,0x00,0x14,0x00,0x00,0x00
.org 0x55D5
    .byte 0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x17,0x00,0x00,0x00,0x1B,0x00,0x00,0x00
.org 0x55E5
    .byte 0x0E,0x00,0x00,0x00,0x11,0x00,0x00,0x00,0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00
.org 0x55F5
    .byte 0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x12,0x00,0x00,0x00,0x17,0x00,0x00,0x00
.org 0x5605
    .byte 0x19,0x00,0x00,0x00,0x1E,0x00,0x00,0x00,0x14,0x00,0x00,0x00,0x19,0x00,0x00,0x00
.org 0x5615
    .byte 0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x20,0x00,0x00,0x00
.org 0x5625
    .byte 0x11,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00
.org 0x5635
    .byte 0x22,0x26,0x29,0x2E,0x29,0x2E,0x30,0x2E,0x2E,0x00,0x00,0x00,0x16,0x16,0x1D,0x22
.org 0x5645
    .byte 0x1D,0x22,0x24,0x22,0x22,0x00,0x00,0x00,0x0F,0x00,0x16,0x00,0x11,0x00,0x16,0x00
.org 0x5655
    .byte 0x0F,0x00,0x00,0x00,0x1A,0x1D,0x22,0x26,0x22,0x26,0x29,0x26,0x26,0x00,0x00,0x00
