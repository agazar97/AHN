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
    CALL 0x4351 ; CALL 17233
.org 0x1063
    HALT ; HALT
.org 0x1064
    JR -3 ; JR __stop
.org 0x1066
    LDI16 RP0,0x8010 ; dungeon_quest.c:191      LDI16 RP0,c_617274
.org 0x106A
    LDI16 RP1,0x4AE2 ; dungeon_quest.c:192      LDI16 RP1,init_0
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
    LDI16 RP1,0x4C02 ; dungeon_quest.c:205      LDI16 RP1,init_1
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
    LDI16 RP1,0x4CFE ; dungeon_quest.c:218      LDI16 RP1,init_2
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
    LDI16 RP1,0x4D2E ; dungeon_quest.c:231      LDI16 RP1,init_3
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
    LDI16 RP1,0x4D4E ; dungeon_quest.c:244      LDI16 RP1,init_4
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
    LDI16 RP1,0x4D5E ; dungeon_quest.c:257      LDI16 RP1,init_5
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
    LDI16 RP1,0x5084 ; dungeon_quest.c:270      LDI16 RP1,init_6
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
    LDI16 RP1,0x53AA ; dungeon_quest.c:283      LDI16 RP1,init_7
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
    LDI16 RP1,0x56D0 ; dungeon_quest.c:296      LDI16 RP1,init_8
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
    LDI16 RP1,0x56E2 ; dungeon_quest.c:309      LDI16 RP1,init_9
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
    LDI16 RP1,0x5778 ; dungeon_quest.c:322      LDI16 RP1,init_10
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
    LDI16 RP1,0x58B8 ; dungeon_quest.c:335      LDI16 RP1,init_11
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
    JMP 0x494E ; dungeon_quest.c:355      JMP __frame_fault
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
    LDI16 RP1,0x0008 ; dungeon_quest.c:369      LDI16 RP1,0x0008
.org 0x11EE
    ANDI R2,0x0F ; dungeon_quest.c:370      ANDI R2,15
.org 0x11F1
    BEQ +8 ; dungeon_quest.c:371      BEQ L_17
.org 0x11F3
    SHR R1 ; dungeon_quest.c:373      SHR R1
.org 0x11F5
    RCR R0 ; dungeon_quest.c:374      RCR R0
.org 0x11F7
    DEC R2 ; dungeon_quest.c:375      DEC R2
.org 0x11F9
    BNE -8 ; dungeon_quest.c:376      BNE L_16
.org 0x11FB
    LDI R1,0x00 ; dungeon_quest.c:378      LDI R1,0
.org 0x11FE
    LDI R1,0x00 ; dungeon_quest.c:379      LDI R1,0
.org 0x1201
    POP16 RP1 ; dungeon_quest.c:380      POP16 RP1
.org 0x1203
    STX [RP1],R0 ; dungeon_quest.c:381      STX [RP1],R0
.org 0x1205
    LDI16 RP0,0x0000 ; dungeon_quest.c:383      LDI16 RP0,0
.org 0x1209
    LDI16 RP1,0x0008 ; dungeon_quest.c:385      LDI16 RP1,8
.org 0x120D
    ADD16 RP3,RP1 ; dungeon_quest.c:386      ADD16 RP3,RP1
.org 0x120F
    RET ; dungeon_quest.c:387      RET
.org 0x1210
    LDI16 RP1,0x0008 ; dungeon_quest.c:391      LDI16 RP1,8
.org 0x1214
    SUB16 RP3,RP1 ; dungeon_quest.c:392      SUB16 RP3,RP1
.org 0x1216
    LDI16 RP1,0xA000 ; dungeon_quest.c:393      LDI16 RP1,0xA000
.org 0x121A
    CMP16 RP3,RP1 ; dungeon_quest.c:394      CMP16 RP3,RP1
.org 0x121C
    BHS +3 ; dungeon_quest.c:395      BHS +3
.org 0x121E
    JMP 0x494E ; dungeon_quest.c:396      JMP __frame_fault
.org 0x1221
    LDS16 RP0,[SP+2] ; dungeon_quest.c:397      LDS16 RP0,[SP+2]
.org 0x1224
    STXI [RP3+0],R0 ; dungeon_quest.c:398      STXI [RP3+0],R0
.org 0x1227
    LDI16 RP0,0xF106 ; dungeon_quest.c:400      LDI16 RP0,0xF106
.org 0x122B
    PUSH16 RP0 ; dungeon_quest.c:401      PUSH16 RP0
.org 0x122D
    LDXI R0,[RP3+0] ; dungeon_quest.c:402      LDXI R0,[RP3+0]
.org 0x1230
    LDI R1,0x00 ; dungeon_quest.c:403      LDI R1,0
.org 0x1233
    LDI R1,0x00 ; dungeon_quest.c:404      LDI R1,0
.org 0x1236
    POP16 RP1 ; dungeon_quest.c:405      POP16 RP1
.org 0x1238
    STX [RP1],R0 ; dungeon_quest.c:406      STX [RP1],R0
.org 0x123A
    LDI16 RP0,0xF106 ; dungeon_quest.c:407      LDI16 RP0,0xF106
.org 0x123E
    PUSH16 RP0 ; dungeon_quest.c:408      PUSH16 RP0
.org 0x1240
    LDI16 RP0,0x0000 ; dungeon_quest.c:409      LDI16 RP0,0x0000
.org 0x1244
    LDI R1,0x00 ; dungeon_quest.c:410      LDI R1,0
.org 0x1247
    POP16 RP1 ; dungeon_quest.c:411      POP16 RP1
.org 0x1249
    STX [RP1],R0 ; dungeon_quest.c:412      STX [RP1],R0
.org 0x124B
    LDI16 RP0,0x0000 ; dungeon_quest.c:414      LDI16 RP0,0
.org 0x124F
    LDI16 RP1,0x0008 ; dungeon_quest.c:416      LDI16 RP1,8
.org 0x1253
    ADD16 RP3,RP1 ; dungeon_quest.c:417      ADD16 RP3,RP1
.org 0x1255
    RET ; dungeon_quest.c:418      RET
.org 0x1256
    LDI16 RP1,0x0008 ; dungeon_quest.c:422      LDI16 RP1,8
.org 0x125A
    SUB16 RP3,RP1 ; dungeon_quest.c:423      SUB16 RP3,RP1
.org 0x125C
    LDI16 RP1,0xA000 ; dungeon_quest.c:424      LDI16 RP1,0xA000
.org 0x1260
    CMP16 RP3,RP1 ; dungeon_quest.c:425      CMP16 RP3,RP1
.org 0x1262
    BHS +3 ; dungeon_quest.c:426      BHS +3
.org 0x1264
    JMP 0x494E ; dungeon_quest.c:427      JMP __frame_fault
.org 0x1267
    LDS16 RP0,[SP+2] ; dungeon_quest.c:428      LDS16 RP0,[SP+2]
.org 0x126A
    STXI [RP3+0],R0 ; dungeon_quest.c:429      STXI [RP3+0],R0
.org 0x126D
    LDXI R0,[RP3+0] ; dungeon_quest.c:431      LDXI R0,[RP3+0]
.org 0x1270
    LDI R1,0x00 ; dungeon_quest.c:432      LDI R1,0
.org 0x1273
    LDI16 RP1,0x0041 ; dungeon_quest.c:433      LDI16 RP1,0x0041
.org 0x1277
    CMP16 RP0,RP1 ; dungeon_quest.c:434      CMP16 RP0,RP1
.org 0x1279
    BGE +3 ; dungeon_quest.c:435      BGE +3
.org 0x127B
    JMP 0x12A1 ; dungeon_quest.c:436      JMP L_26
.org 0x127E
    LDXI R0,[RP3+0] ; dungeon_quest.c:437      LDXI R0,[RP3+0]
.org 0x1281
    LDI R1,0x00 ; dungeon_quest.c:438      LDI R1,0
.org 0x1284
    LDI16 RP1,0x005A ; dungeon_quest.c:439      LDI16 RP1,0x005A
.org 0x1288
    CMP16 RP0,RP1 ; dungeon_quest.c:440      CMP16 RP0,RP1
.org 0x128A
    LDI16 RP0,0x0001 ; dungeon_quest.c:441      LDI16 RP0,1
.org 0x128E
    BLE +4 ; dungeon_quest.c:442      BLE +4
.org 0x1290
    LDI16 RP0,0x0000 ; dungeon_quest.c:443      LDI16 RP0,0
.org 0x1294
    OR R0,R1 ; dungeon_quest.c:444      OR R0,R1
.org 0x1296
    LDI16 RP0,0x0000 ; dungeon_quest.c:445      LDI16 RP0,0
.org 0x129A
    BEQ +2 ; dungeon_quest.c:446      BEQ +2
.org 0x129C
    INC16 RP0 ; dungeon_quest.c:447      INC16 RP0
.org 0x129E
    JMP 0x12A5 ; dungeon_quest.c:448      JMP L_27
.org 0x12A1
    LDI16 RP0,0x0000 ; dungeon_quest.c:450      LDI16 RP0,0
.org 0x12A5
    OR R0,R1 ; dungeon_quest.c:452      OR R0,R1
.org 0x12A7
    BNE +3 ; dungeon_quest.c:453      BNE +3
.org 0x12A9
    JMP 0x12C7 ; dungeon_quest.c:454      JMP L_24
.org 0x12AC
    LDI16 RP0,0x0020 ; dungeon_quest.c:455      LDI16 RP0,0x0020
.org 0x12B0
    LDXI R2,[RP3+0] ; dungeon_quest.c:456      LDXI R2,[RP3+0]
.org 0x12B3
    LDI R3,0x00 ; dungeon_quest.c:457      LDI R3,0
.org 0x12B6
    ADD16 RP0,RP1 ; dungeon_quest.c:458      ADD16 RP0,RP1
.org 0x12B8
    LDI16 RP1,0x0041 ; dungeon_quest.c:459      LDI16 RP1,0x0041
.org 0x12BC
    SUB16 RP0,RP1 ; dungeon_quest.c:460      SUB16 RP0,RP1
.org 0x12BE
    LDI R1,0x00 ; dungeon_quest.c:461      LDI R1,0
.org 0x12C1
    LDI R1,0x00 ; dungeon_quest.c:462      LDI R1,0
.org 0x12C4
    JMP 0x132F ; dungeon_quest.c:463      JMP L_21
.org 0x12C7
    LDXI R0,[RP3+0] ; dungeon_quest.c:465      LDXI R0,[RP3+0]
.org 0x12CA
    LDI R1,0x00 ; dungeon_quest.c:466      LDI R1,0
.org 0x12CD
    LDI16 RP1,0x0030 ; dungeon_quest.c:467      LDI16 RP1,0x0030
.org 0x12D1
    CMP16 RP0,RP1 ; dungeon_quest.c:468      CMP16 RP0,RP1
.org 0x12D3
    BGE +3 ; dungeon_quest.c:469      BGE +3
.org 0x12D5
    JMP 0x12FB ; dungeon_quest.c:470      JMP L_30
.org 0x12D8
    LDXI R0,[RP3+0] ; dungeon_quest.c:471      LDXI R0,[RP3+0]
.org 0x12DB
    LDI R1,0x00 ; dungeon_quest.c:472      LDI R1,0
.org 0x12DE
    LDI16 RP1,0x0039 ; dungeon_quest.c:473      LDI16 RP1,0x0039
.org 0x12E2
    CMP16 RP0,RP1 ; dungeon_quest.c:474      CMP16 RP0,RP1
.org 0x12E4
    LDI16 RP0,0x0001 ; dungeon_quest.c:475      LDI16 RP0,1
.org 0x12E8
    BLE +4 ; dungeon_quest.c:476      BLE +4
.org 0x12EA
    LDI16 RP0,0x0000 ; dungeon_quest.c:477      LDI16 RP0,0
.org 0x12EE
    OR R0,R1 ; dungeon_quest.c:478      OR R0,R1
.org 0x12F0
    LDI16 RP0,0x0000 ; dungeon_quest.c:479      LDI16 RP0,0
.org 0x12F4
    BEQ +2 ; dungeon_quest.c:480      BEQ +2
.org 0x12F6
    INC16 RP0 ; dungeon_quest.c:481      INC16 RP0
.org 0x12F8
    JMP 0x12FF ; dungeon_quest.c:482      JMP L_31
.org 0x12FB
    LDI16 RP0,0x0000 ; dungeon_quest.c:484      LDI16 RP0,0
.org 0x12FF
    OR R0,R1 ; dungeon_quest.c:486      OR R0,R1
.org 0x1301
    BNE +3 ; dungeon_quest.c:487      BNE +3
.org 0x1303
    JMP 0x1321 ; dungeon_quest.c:488      JMP L_28
.org 0x1306
    LDI16 RP0,0x003A ; dungeon_quest.c:489      LDI16 RP0,0x003A
.org 0x130A
    LDXI R2,[RP3+0] ; dungeon_quest.c:490      LDXI R2,[RP3+0]
.org 0x130D
    LDI R3,0x00 ; dungeon_quest.c:491      LDI R3,0
.org 0x1310
    ADD16 RP0,RP1 ; dungeon_quest.c:492      ADD16 RP0,RP1
.org 0x1312
    LDI16 RP1,0x0030 ; dungeon_quest.c:493      LDI16 RP1,0x0030
.org 0x1316
    SUB16 RP0,RP1 ; dungeon_quest.c:494      SUB16 RP0,RP1
.org 0x1318
    LDI R1,0x00 ; dungeon_quest.c:495      LDI R1,0
.org 0x131B
    LDI R1,0x00 ; dungeon_quest.c:496      LDI R1,0
.org 0x131E
    JMP 0x132F ; dungeon_quest.c:497      JMP L_21
.org 0x1321
    LDI16 RP0,0x0000 ; dungeon_quest.c:499      LDI16 RP0,0x0000
.org 0x1325
    LDI R1,0x00 ; dungeon_quest.c:500      LDI R1,0
.org 0x1328
    JMP 0x132F ; dungeon_quest.c:501      JMP L_21
.org 0x132B
    LDI16 RP0,0x0000 ; dungeon_quest.c:503      LDI16 RP0,0
.org 0x132F
    LDI16 RP1,0x0008 ; dungeon_quest.c:505      LDI16 RP1,8
.org 0x1333
    ADD16 RP3,RP1 ; dungeon_quest.c:506      ADD16 RP3,RP1
.org 0x1335
    RET ; dungeon_quest.c:507      RET
.org 0x1336
    LDI16 RP1,0x0008 ; dungeon_quest.c:511      LDI16 RP1,8
.org 0x133A
    SUB16 RP3,RP1 ; dungeon_quest.c:512      SUB16 RP3,RP1
.org 0x133C
    LDI16 RP1,0xA000 ; dungeon_quest.c:513      LDI16 RP1,0xA000
.org 0x1340
    CMP16 RP3,RP1 ; dungeon_quest.c:514      CMP16 RP3,RP1
.org 0x1342
    BHS +3 ; dungeon_quest.c:515      BHS +3
.org 0x1344
    JMP 0x494E ; dungeon_quest.c:516      JMP __frame_fault
.org 0x1347
    LDS16 RP0,[SP+6] ; dungeon_quest.c:517      LDS16 RP0,[SP+6]
.org 0x134A
    STXI [RP3+0],R0 ; dungeon_quest.c:518      STXI [RP3+0],R0
.org 0x134D
    LDS16 RP0,[SP+4] ; dungeon_quest.c:519      LDS16 RP0,[SP+4]
.org 0x1350
    STXI [RP3+1],R0 ; dungeon_quest.c:520      STXI [RP3+1],R0
.org 0x1353
    LDS16 RP0,[SP+2] ; dungeon_quest.c:521      LDS16 RP0,[SP+2]
.org 0x1356
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:522      STXI16 [RP3+2],RP0
.org 0x1359
    LDI16 RP0,0xD600 ; dungeon_quest.c:524      LDI16 RP0,0xD600
.org 0x135D
    PUSH16 RP0 ; dungeon_quest.c:525      PUSH16 RP0
.org 0x135F
    LDXI R0,[RP3+1] ; dungeon_quest.c:526      LDXI R0,[RP3+1]
.org 0x1362
    LDI R1,0x00 ; dungeon_quest.c:527      LDI R1,0
.org 0x1365
    LDI16 RP1,0x0007 ; dungeon_quest.c:528      LDI16 RP1,0x0007
.org 0x1369
    ANDI R2,0x0F ; dungeon_quest.c:529      ANDI R2,15
.org 0x136C
    BEQ +8 ; dungeon_quest.c:530      BEQ L_36
.org 0x136E
    SHL R0 ; dungeon_quest.c:532      SHL R0
.org 0x1370
    RCL R1 ; dungeon_quest.c:533      RCL R1
.org 0x1372
    DEC R2 ; dungeon_quest.c:534      DEC R2
.org 0x1374
    BNE -8 ; dungeon_quest.c:535      BNE L_35
.org 0x1376
    MOV16 RP1,RP0 ; dungeon_quest.c:537      MOV16 RP1,RP0
.org 0x1378
    POP16 RP0 ; dungeon_quest.c:538      POP16 RP0
.org 0x137A
    ADD16 RP0,RP1 ; dungeon_quest.c:539      ADD16 RP0,RP1
.org 0x137C
    PUSH16 RP0 ; dungeon_quest.c:540      PUSH16 RP0
.org 0x137E
    LDXI R0,[RP3+0] ; dungeon_quest.c:541      LDXI R0,[RP3+0]
.org 0x1381
    LDI R1,0x00 ; dungeon_quest.c:542      LDI R1,0
.org 0x1384
    SHL R0 ; dungeon_quest.c:543      SHL R0
.org 0x1386
    RCL R1 ; dungeon_quest.c:544      RCL R1
.org 0x1388
    MOV16 RP1,RP0 ; dungeon_quest.c:545      MOV16 RP1,RP0
.org 0x138A
    POP16 RP0 ; dungeon_quest.c:546      POP16 RP0
.org 0x138C
    ADD16 RP0,RP1 ; dungeon_quest.c:547      ADD16 RP0,RP1
.org 0x138E
    PUSH16 RP0 ; dungeon_quest.c:548      PUSH16 RP0
.org 0x1390
    CALL 0x11B7 ; dungeon_quest.c:549      CALL c_61646472657373
.org 0x1393
    ADJSP +2 ; dungeon_quest.c:550      ADJSP +2
.org 0x1395
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:552      LDXI16 RP0,[RP3+2]
.org 0x1398
    LDX R0,[RP0] ; dungeon_quest.c:553      LDX R0,[RP0]
.org 0x139A
    LDI R1,0x00 ; dungeon_quest.c:554      LDI R1,0
.org 0x139D
    OR R0,R1 ; dungeon_quest.c:555      OR R0,R1
.org 0x139F
    BNE +3 ; dungeon_quest.c:556      BNE +3
.org 0x13A1
    JMP 0x13CE ; dungeon_quest.c:557      JMP L_40
.org 0x13A4
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:558      LDXI16 RP0,[RP3+2]
.org 0x13A7
    LDX R0,[RP0] ; dungeon_quest.c:559      LDX R0,[RP0]
.org 0x13A9
    LDI R1,0x00 ; dungeon_quest.c:560      LDI R1,0
.org 0x13AC
    LDI R1,0x00 ; dungeon_quest.c:561      LDI R1,0
.org 0x13AF
    LDI R1,0x00 ; dungeon_quest.c:562      LDI R1,0
.org 0x13B2
    PUSH16 RP0 ; dungeon_quest.c:563      PUSH16 RP0
.org 0x13B4
    CALL 0x1256 ; dungeon_quest.c:564      CALL c_676C797068
.org 0x13B7
    ADJSP +2 ; dungeon_quest.c:565      ADJSP +2
.org 0x13B9
    LDI R1,0x00 ; dungeon_quest.c:566      LDI R1,0
.org 0x13BC
    PUSH16 RP0 ; dungeon_quest.c:567      PUSH16 RP0
.org 0x13BE
    CALL 0x1210 ; dungeon_quest.c:568      CALL c_74696C65
.org 0x13C1
    ADJSP +2 ; dungeon_quest.c:569      ADJSP +2
.org 0x13C3
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:570      LDXI16 RP0,[RP3+2]
.org 0x13C6
    INC16 RP0 ; dungeon_quest.c:571      INC16 RP0
.org 0x13C8
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:572      STXI16 [RP3+2],RP0
.org 0x13CB
    JMP 0x1395 ; dungeon_quest.c:575      JMP L_38
.org 0x13CE
    LDI16 RP0,0x0000 ; dungeon_quest.c:579      LDI16 RP0,0
.org 0x13D2
    LDI16 RP1,0x0008 ; dungeon_quest.c:581      LDI16 RP1,8
.org 0x13D6
    ADD16 RP3,RP1 ; dungeon_quest.c:582      ADD16 RP3,RP1
.org 0x13D8
    RET ; dungeon_quest.c:583      RET
.org 0x13D9
    LDI16 RP1,0x0008 ; dungeon_quest.c:587      LDI16 RP1,8
.org 0x13DD
    SUB16 RP3,RP1 ; dungeon_quest.c:588      SUB16 RP3,RP1
.org 0x13DF
    LDI16 RP1,0xA000 ; dungeon_quest.c:589      LDI16 RP1,0xA000
.org 0x13E3
    CMP16 RP3,RP1 ; dungeon_quest.c:590      CMP16 RP3,RP1
.org 0x13E5
    BHS +3 ; dungeon_quest.c:591      BHS +3
.org 0x13E7
    JMP 0x494E ; dungeon_quest.c:592      JMP __frame_fault
.org 0x13EA
    LDS16 RP0,[SP+6] ; dungeon_quest.c:593      LDS16 RP0,[SP+6]
.org 0x13ED
    STXI [RP3+0],R0 ; dungeon_quest.c:594      STXI [RP3+0],R0
.org 0x13F0
    LDS16 RP0,[SP+4] ; dungeon_quest.c:595      LDS16 RP0,[SP+4]
.org 0x13F3
    STXI [RP3+1],R0 ; dungeon_quest.c:596      STXI [RP3+1],R0
.org 0x13F6
    LDS16 RP0,[SP+2] ; dungeon_quest.c:597      LDS16 RP0,[SP+2]
.org 0x13F9
    STXI [RP3+2],R0 ; dungeon_quest.c:598      STXI [RP3+2],R0
.org 0x13FC
    LDI16 RP0,0xD600 ; dungeon_quest.c:600      LDI16 RP0,0xD600
.org 0x1400
    PUSH16 RP0 ; dungeon_quest.c:601      PUSH16 RP0
.org 0x1402
    LDXI R0,[RP3+1] ; dungeon_quest.c:602      LDXI R0,[RP3+1]
.org 0x1405
    LDI R1,0x00 ; dungeon_quest.c:603      LDI R1,0
.org 0x1408
    LDI16 RP1,0x0007 ; dungeon_quest.c:604      LDI16 RP1,0x0007
.org 0x140C
    ANDI R2,0x0F ; dungeon_quest.c:605      ANDI R2,15
.org 0x140F
    BEQ +8 ; dungeon_quest.c:606      BEQ L_46
.org 0x1411
    SHL R0 ; dungeon_quest.c:608      SHL R0
.org 0x1413
    RCL R1 ; dungeon_quest.c:609      RCL R1
.org 0x1415
    DEC R2 ; dungeon_quest.c:610      DEC R2
.org 0x1417
    BNE -8 ; dungeon_quest.c:611      BNE L_45
.org 0x1419
    MOV16 RP1,RP0 ; dungeon_quest.c:613      MOV16 RP1,RP0
.org 0x141B
    POP16 RP0 ; dungeon_quest.c:614      POP16 RP0
.org 0x141D
    ADD16 RP0,RP1 ; dungeon_quest.c:615      ADD16 RP0,RP1
.org 0x141F
    PUSH16 RP0 ; dungeon_quest.c:616      PUSH16 RP0
.org 0x1421
    LDXI R0,[RP3+0] ; dungeon_quest.c:617      LDXI R0,[RP3+0]
.org 0x1424
    LDI R1,0x00 ; dungeon_quest.c:618      LDI R1,0
.org 0x1427
    SHL R0 ; dungeon_quest.c:619      SHL R0
.org 0x1429
    RCL R1 ; dungeon_quest.c:620      RCL R1
.org 0x142B
    MOV16 RP1,RP0 ; dungeon_quest.c:621      MOV16 RP1,RP0
.org 0x142D
    POP16 RP0 ; dungeon_quest.c:622      POP16 RP0
.org 0x142F
    ADD16 RP0,RP1 ; dungeon_quest.c:623      ADD16 RP0,RP1
.org 0x1431
    PUSH16 RP0 ; dungeon_quest.c:624      PUSH16 RP0
.org 0x1433
    CALL 0x11B7 ; dungeon_quest.c:625      CALL c_61646472657373
.org 0x1436
    ADJSP +2 ; dungeon_quest.c:626      ADJSP +2
.org 0x1438
    LDI16 RP0,0x003A ; dungeon_quest.c:627      LDI16 RP0,0x003A
.org 0x143C
    PUSH16 RP0 ; dungeon_quest.c:628      PUSH16 RP0
.org 0x143E
    LDXI R0,[RP3+2] ; dungeon_quest.c:629      LDXI R0,[RP3+2]
.org 0x1441
    LDI R1,0x00 ; dungeon_quest.c:630      LDI R1,0
.org 0x1444
    LDI16 RP1,0x000A ; dungeon_quest.c:631      LDI16 RP1,0x000A
.org 0x1448
    CALL 0x496A ; dungeon_quest.c:632      CALL __sdiv
.org 0x144B
    MOV16 RP1,RP0 ; dungeon_quest.c:633      MOV16 RP1,RP0
.org 0x144D
    POP16 RP0 ; dungeon_quest.c:634      POP16 RP0
.org 0x144F
    ADD16 RP0,RP1 ; dungeon_quest.c:635      ADD16 RP0,RP1
.org 0x1451
    LDI R1,0x00 ; dungeon_quest.c:636      LDI R1,0
.org 0x1454
    LDI R1,0x00 ; dungeon_quest.c:637      LDI R1,0
.org 0x1457
    PUSH16 RP0 ; dungeon_quest.c:638      PUSH16 RP0
.org 0x1459
    CALL 0x1210 ; dungeon_quest.c:639      CALL c_74696C65
.org 0x145C
    ADJSP +2 ; dungeon_quest.c:640      ADJSP +2
.org 0x145E
    LDI16 RP0,0x003A ; dungeon_quest.c:641      LDI16 RP0,0x003A
.org 0x1462
    PUSH16 RP0 ; dungeon_quest.c:642      PUSH16 RP0
.org 0x1464
    LDXI R0,[RP3+2] ; dungeon_quest.c:643      LDXI R0,[RP3+2]
.org 0x1467
    LDI R1,0x00 ; dungeon_quest.c:644      LDI R1,0
.org 0x146A
    LDI16 RP1,0x000A ; dungeon_quest.c:645      LDI16 RP1,0x000A
.org 0x146E
    CALL 0x496A ; dungeon_quest.c:646      CALL __sdiv
.org 0x1471
    MOV16 RP0,RP2 ; dungeon_quest.c:647      MOV16 RP0,RP2
.org 0x1473
    MOV16 RP1,RP0 ; dungeon_quest.c:648      MOV16 RP1,RP0
.org 0x1475
    POP16 RP0 ; dungeon_quest.c:649      POP16 RP0
.org 0x1477
    ADD16 RP0,RP1 ; dungeon_quest.c:650      ADD16 RP0,RP1
.org 0x1479
    LDI R1,0x00 ; dungeon_quest.c:651      LDI R1,0
.org 0x147C
    LDI R1,0x00 ; dungeon_quest.c:652      LDI R1,0
.org 0x147F
    PUSH16 RP0 ; dungeon_quest.c:653      PUSH16 RP0
.org 0x1481
    CALL 0x1210 ; dungeon_quest.c:654      CALL c_74696C65
.org 0x1484
    ADJSP +2 ; dungeon_quest.c:655      ADJSP +2
.org 0x1486
    LDI16 RP0,0x0000 ; dungeon_quest.c:657      LDI16 RP0,0
.org 0x148A
    LDI16 RP1,0x0008 ; dungeon_quest.c:659      LDI16 RP1,8
.org 0x148E
    ADD16 RP3,RP1 ; dungeon_quest.c:660      ADD16 RP3,RP1
.org 0x1490
    RET ; dungeon_quest.c:661      RET
.org 0x1491
    LDI16 RP1,0x0008 ; dungeon_quest.c:665      LDI16 RP1,8
.org 0x1495
    SUB16 RP3,RP1 ; dungeon_quest.c:666      SUB16 RP3,RP1
.org 0x1497
    LDI16 RP1,0xA000 ; dungeon_quest.c:667      LDI16 RP1,0xA000
.org 0x149B
    CMP16 RP3,RP1 ; dungeon_quest.c:668      CMP16 RP3,RP1
.org 0x149D
    BHS +3 ; dungeon_quest.c:669      BHS +3
.org 0x149F
    JMP 0x494E ; dungeon_quest.c:670      JMP __frame_fault
.org 0x14A2
    LDS16 RP0,[SP+6] ; dungeon_quest.c:671      LDS16 RP0,[SP+6]
.org 0x14A5
    STXI [RP3+0],R0 ; dungeon_quest.c:672      STXI [RP3+0],R0
.org 0x14A8
    LDS16 RP0,[SP+4] ; dungeon_quest.c:673      LDS16 RP0,[SP+4]
.org 0x14AB
    STXI [RP3+1],R0 ; dungeon_quest.c:674      STXI [RP3+1],R0
.org 0x14AE
    LDS16 RP0,[SP+2] ; dungeon_quest.c:675      LDS16 RP0,[SP+2]
.org 0x14B1
    STXI [RP3+2],R0 ; dungeon_quest.c:676      STXI [RP3+2],R0
.org 0x14B4
    LDI16 RP0,0xD600 ; dungeon_quest.c:678      LDI16 RP0,0xD600
.org 0x14B8
    PUSH16 RP0 ; dungeon_quest.c:679      PUSH16 RP0
.org 0x14BA
    LDXI R0,[RP3+1] ; dungeon_quest.c:680      LDXI R0,[RP3+1]
.org 0x14BD
    LDI R1,0x00 ; dungeon_quest.c:681      LDI R1,0
.org 0x14C0
    LDI16 RP1,0x0004 ; dungeon_quest.c:682      LDI16 RP1,0x0004
.org 0x14C4
    ADD16 RP0,RP1 ; dungeon_quest.c:683      ADD16 RP0,RP1
.org 0x14C6
    LDI16 RP1,0x0007 ; dungeon_quest.c:684      LDI16 RP1,0x0007
.org 0x14CA
    ANDI R2,0x0F ; dungeon_quest.c:685      ANDI R2,15
.org 0x14CD
    BEQ +8 ; dungeon_quest.c:686      BEQ L_51
.org 0x14CF
    SHL R0 ; dungeon_quest.c:688      SHL R0
.org 0x14D1
    RCL R1 ; dungeon_quest.c:689      RCL R1
.org 0x14D3
    DEC R2 ; dungeon_quest.c:690      DEC R2
.org 0x14D5
    BNE -8 ; dungeon_quest.c:691      BNE L_50
.org 0x14D7
    MOV16 RP1,RP0 ; dungeon_quest.c:693      MOV16 RP1,RP0
.org 0x14D9
    POP16 RP0 ; dungeon_quest.c:694      POP16 RP0
.org 0x14DB
    ADD16 RP0,RP1 ; dungeon_quest.c:695      ADD16 RP0,RP1
.org 0x14DD
    PUSH16 RP0 ; dungeon_quest.c:696      PUSH16 RP0
.org 0x14DF
    LDXI R0,[RP3+0] ; dungeon_quest.c:697      LDXI R0,[RP3+0]
.org 0x14E2
    LDI R1,0x00 ; dungeon_quest.c:698      LDI R1,0
.org 0x14E5
    INC16 RP0 ; dungeon_quest.c:699      INC16 RP0
.org 0x14E7
    INC16 RP0 ; dungeon_quest.c:700      INC16 RP0
.org 0x14E9
    SHL R0 ; dungeon_quest.c:701      SHL R0
.org 0x14EB
    RCL R1 ; dungeon_quest.c:702      RCL R1
.org 0x14ED
    MOV16 RP1,RP0 ; dungeon_quest.c:703      MOV16 RP1,RP0
.org 0x14EF
    POP16 RP0 ; dungeon_quest.c:704      POP16 RP0
.org 0x14F1
    ADD16 RP0,RP1 ; dungeon_quest.c:705      ADD16 RP0,RP1
.org 0x14F3
    PUSH16 RP0 ; dungeon_quest.c:706      PUSH16 RP0
.org 0x14F5
    CALL 0x11B7 ; dungeon_quest.c:707      CALL c_61646472657373
.org 0x14F8
    ADJSP +2 ; dungeon_quest.c:708      ADJSP +2
.org 0x14FA
    LDXI R0,[RP3+2] ; dungeon_quest.c:709      LDXI R0,[RP3+2]
.org 0x14FD
    LDI R1,0x00 ; dungeon_quest.c:710      LDI R1,0
.org 0x1500
    LDI R1,0x00 ; dungeon_quest.c:711      LDI R1,0
.org 0x1503
    PUSH16 RP0 ; dungeon_quest.c:712      PUSH16 RP0
.org 0x1505
    CALL 0x1210 ; dungeon_quest.c:713      CALL c_74696C65
.org 0x1508
    ADJSP +2 ; dungeon_quest.c:714      ADJSP +2
.org 0x150A
    LDI16 RP0,0x0000 ; dungeon_quest.c:716      LDI16 RP0,0
.org 0x150E
    LDI16 RP1,0x0008 ; dungeon_quest.c:718      LDI16 RP1,8
.org 0x1512
    ADD16 RP3,RP1 ; dungeon_quest.c:719      ADD16 RP3,RP1
.org 0x1514
    RET ; dungeon_quest.c:720      RET
.org 0x1515
    LDI16 RP1,0x0008 ; dungeon_quest.c:724      LDI16 RP1,8
.org 0x1519
    SUB16 RP3,RP1 ; dungeon_quest.c:725      SUB16 RP3,RP1
.org 0x151B
    LDI16 RP1,0xA000 ; dungeon_quest.c:726      LDI16 RP1,0xA000
.org 0x151F
    CMP16 RP3,RP1 ; dungeon_quest.c:727      CMP16 RP3,RP1
.org 0x1521
    BHS +3 ; dungeon_quest.c:728      BHS +3
.org 0x1523
    JMP 0x494E ; dungeon_quest.c:729      JMP __frame_fault
.org 0x1526
    LDS16 RP0,[SP+4] ; dungeon_quest.c:730      LDS16 RP0,[SP+4]
.org 0x1529
    STXI [RP3+0],R0 ; dungeon_quest.c:731      STXI [RP3+0],R0
.org 0x152C
    LDS16 RP0,[SP+2] ; dungeon_quest.c:732      LDS16 RP0,[SP+2]
.org 0x152F
    STXI [RP3+1],R0 ; dungeon_quest.c:733      STXI [RP3+1],R0
.org 0x1532
    LDXI R0,[RP3+1] ; dungeon_quest.c:735      LDXI R0,[RP3+1]
.org 0x1535
    LDI R1,0x00 ; dungeon_quest.c:736      LDI R1,0
.org 0x1538
    LDI16 RP1,0x0023 ; dungeon_quest.c:737      LDI16 RP1,0x0023
.org 0x153C
    CALL 0x4951 ; dungeon_quest.c:738      CALL __mul
.org 0x153F
    LDXI R2,[RP3+0] ; dungeon_quest.c:739      LDXI R2,[RP3+0]
.org 0x1542
    LDI R3,0x00 ; dungeon_quest.c:740      LDI R3,0
.org 0x1545
    ADD16 RP0,RP1 ; dungeon_quest.c:741      ADD16 RP0,RP1
.org 0x1547
    JMP 0x154E ; dungeon_quest.c:742      JMP L_52
.org 0x154A
    LDI16 RP0,0x0000 ; dungeon_quest.c:744      LDI16 RP0,0
.org 0x154E
    LDI16 RP1,0x0008 ; dungeon_quest.c:746      LDI16 RP1,8
.org 0x1552
    ADD16 RP3,RP1 ; dungeon_quest.c:747      ADD16 RP3,RP1
.org 0x1554
    RET ; dungeon_quest.c:748      RET
.org 0x1555
    LDI16 RP1,0x000C ; dungeon_quest.c:752      LDI16 RP1,12
.org 0x1559
    SUB16 RP3,RP1 ; dungeon_quest.c:753      SUB16 RP3,RP1
.org 0x155B
    LDI16 RP1,0xA000 ; dungeon_quest.c:754      LDI16 RP1,0xA000
.org 0x155F
    CMP16 RP3,RP1 ; dungeon_quest.c:755      CMP16 RP3,RP1
.org 0x1561
    BHS +3 ; dungeon_quest.c:756      BHS +3
.org 0x1563
    JMP 0x494E ; dungeon_quest.c:757      JMP __frame_fault
.org 0x1566
    LDS16 RP0,[SP+4] ; dungeon_quest.c:758      LDS16 RP0,[SP+4]
.org 0x1569
    STXI [RP3+0],R0 ; dungeon_quest.c:759      STXI [RP3+0],R0
.org 0x156C
    LDS16 RP0,[SP+2] ; dungeon_quest.c:760      LDS16 RP0,[SP+2]
.org 0x156F
    STXI [RP3+1],R0 ; dungeon_quest.c:761      STXI [RP3+1],R0
.org 0x1572
    LDI16 RP0,0x8BFE ; dungeon_quest.c:763      LDI16 RP0,c_776F726C64
.org 0x1576
    PUSH16 RP0 ; dungeon_quest.c:764      PUSH16 RP0
.org 0x1578
    LDXI R0,[RP3+0] ; dungeon_quest.c:765      LDXI R0,[RP3+0]
.org 0x157B
    LDI R1,0x00 ; dungeon_quest.c:766      LDI R1,0
.org 0x157E
    LDI R1,0x00 ; dungeon_quest.c:767      LDI R1,0
.org 0x1581
    PUSH16 RP0 ; dungeon_quest.c:768      PUSH16 RP0
.org 0x1583
    LDXI R0,[RP3+1] ; dungeon_quest.c:769      LDXI R0,[RP3+1]
.org 0x1586
    LDI R1,0x00 ; dungeon_quest.c:770      LDI R1,0
.org 0x1589
    LDI R1,0x00 ; dungeon_quest.c:771      LDI R1,0
.org 0x158C
    PUSH16 RP0 ; dungeon_quest.c:772      PUSH16 RP0
.org 0x158E
    CALL 0x1515 ; dungeon_quest.c:773      CALL c_706F73
.org 0x1591
    ADJSP +4 ; dungeon_quest.c:774      ADJSP +4
.org 0x1593
    MOV16 RP1,RP0 ; dungeon_quest.c:775      MOV16 RP1,RP0
.org 0x1595
    POP16 RP0 ; dungeon_quest.c:776      POP16 RP0
.org 0x1597
    ADD16 RP0,RP1 ; dungeon_quest.c:777      ADD16 RP0,RP1
.org 0x1599
    LDX R0,[RP0] ; dungeon_quest.c:778      LDX R0,[RP0]
.org 0x159B
    LDI R1,0x00 ; dungeon_quest.c:779      LDI R1,0
.org 0x159E
    LDI R1,0x00 ; dungeon_quest.c:780      LDI R1,0
.org 0x15A1
    STXI [RP3+2],R0 ; dungeon_quest.c:781      STXI [RP3+2],R0
.org 0x15A4
    LDXI R0,[RP3+2] ; dungeon_quest.c:783      LDXI R0,[RP3+2]
.org 0x15A7
    LDI R1,0x00 ; dungeon_quest.c:784      LDI R1,0
.org 0x15AA
    LDI16 RP1,0x0023 ; dungeon_quest.c:785      LDI16 RP1,0x0023
.org 0x15AE
    CMP16 RP0,RP1 ; dungeon_quest.c:786      CMP16 RP0,RP1
.org 0x15B0
    BEQ +3 ; dungeon_quest.c:787      BEQ +3
.org 0x15B2
    JMP 0x15BF ; dungeon_quest.c:788      JMP L_59
.org 0x15B5
    LDI16 RP0,0x0001 ; dungeon_quest.c:789      LDI16 RP0,0x0001
.org 0x15B9
    LDI R1,0x00 ; dungeon_quest.c:790      LDI R1,0
.org 0x15BC
    JMP 0x1639 ; dungeon_quest.c:791      JMP L_55
.org 0x15BF
    LDXI R0,[RP3+2] ; dungeon_quest.c:793      LDXI R0,[RP3+2]
.org 0x15C2
    LDI R1,0x00 ; dungeon_quest.c:794      LDI R1,0
.org 0x15C5
    LDI16 RP1,0x0045 ; dungeon_quest.c:795      LDI16 RP1,0x0045
.org 0x15C9
    CMP16 RP0,RP1 ; dungeon_quest.c:796      CMP16 RP0,RP1
.org 0x15CB
    BEQ +3 ; dungeon_quest.c:797      BEQ +3
.org 0x15CD
    JMP 0x15DA ; dungeon_quest.c:798      JMP L_61
.org 0x15D0
    LDI16 RP0,0x0002 ; dungeon_quest.c:799      LDI16 RP0,0x0002
.org 0x15D4
    LDI R1,0x00 ; dungeon_quest.c:800      LDI R1,0
.org 0x15D7
    JMP 0x1639 ; dungeon_quest.c:801      JMP L_55
.org 0x15DA
    LDXI R0,[RP3+2] ; dungeon_quest.c:803      LDXI R0,[RP3+2]
.org 0x15DD
    LDI R1,0x00 ; dungeon_quest.c:804      LDI R1,0
.org 0x15E0
    LDI16 RP1,0x0047 ; dungeon_quest.c:805      LDI16 RP1,0x0047
.org 0x15E4
    CMP16 RP0,RP1 ; dungeon_quest.c:806      CMP16 RP0,RP1
.org 0x15E6
    BEQ +3 ; dungeon_quest.c:807      BEQ +3
.org 0x15E8
    JMP 0x15F5 ; dungeon_quest.c:808      JMP L_63
.org 0x15EB
    LDI16 RP0,0x0003 ; dungeon_quest.c:809      LDI16 RP0,0x0003
.org 0x15EF
    LDI R1,0x00 ; dungeon_quest.c:810      LDI R1,0
.org 0x15F2
    JMP 0x1639 ; dungeon_quest.c:811      JMP L_55
.org 0x15F5
    LDXI R0,[RP3+2] ; dungeon_quest.c:813      LDXI R0,[RP3+2]
.org 0x15F8
    LDI R1,0x00 ; dungeon_quest.c:814      LDI R1,0
.org 0x15FB
    LDI16 RP1,0x004B ; dungeon_quest.c:815      LDI16 RP1,0x004B
.org 0x15FF
    CMP16 RP0,RP1 ; dungeon_quest.c:816      CMP16 RP0,RP1
.org 0x1601
    BEQ +3 ; dungeon_quest.c:817      BEQ +3
.org 0x1603
    JMP 0x1610 ; dungeon_quest.c:818      JMP L_65
.org 0x1606
    LDI16 RP0,0x0004 ; dungeon_quest.c:819      LDI16 RP0,0x0004
.org 0x160A
    LDI R1,0x00 ; dungeon_quest.c:820      LDI R1,0
.org 0x160D
    JMP 0x1639 ; dungeon_quest.c:821      JMP L_55
.org 0x1610
    LDXI R0,[RP3+2] ; dungeon_quest.c:823      LDXI R0,[RP3+2]
.org 0x1613
    LDI R1,0x00 ; dungeon_quest.c:824      LDI R1,0
.org 0x1616
    LDI16 RP1,0x0048 ; dungeon_quest.c:825      LDI16 RP1,0x0048
.org 0x161A
    CMP16 RP0,RP1 ; dungeon_quest.c:826      CMP16 RP0,RP1
.org 0x161C
    BEQ +3 ; dungeon_quest.c:827      BEQ +3
.org 0x161E
    JMP 0x162B ; dungeon_quest.c:828      JMP L_67
.org 0x1621
    LDI16 RP0,0x0005 ; dungeon_quest.c:829      LDI16 RP0,0x0005
.org 0x1625
    LDI R1,0x00 ; dungeon_quest.c:830      LDI R1,0
.org 0x1628
    JMP 0x1639 ; dungeon_quest.c:831      JMP L_55
.org 0x162B
    LDI16 RP0,0x0000 ; dungeon_quest.c:833      LDI16 RP0,0x0000
.org 0x162F
    LDI R1,0x00 ; dungeon_quest.c:834      LDI R1,0
.org 0x1632
    JMP 0x1639 ; dungeon_quest.c:835      JMP L_55
.org 0x1635
    LDI16 RP0,0x0000 ; dungeon_quest.c:837      LDI16 RP0,0
.org 0x1639
    LDI16 RP1,0x000C ; dungeon_quest.c:839      LDI16 RP1,12
.org 0x163D
    ADD16 RP3,RP1 ; dungeon_quest.c:840      ADD16 RP3,RP1
.org 0x163F
    RET ; dungeon_quest.c:841      RET
.org 0x1640
    LDI16 RP1,0x000E ; dungeon_quest.c:845      LDI16 RP1,14
.org 0x1644
    SUB16 RP3,RP1 ; dungeon_quest.c:846      SUB16 RP3,RP1
.org 0x1646
    LDI16 RP1,0xA000 ; dungeon_quest.c:847      LDI16 RP1,0xA000
.org 0x164A
    CMP16 RP3,RP1 ; dungeon_quest.c:848      CMP16 RP3,RP1
.org 0x164C
    BHS +3 ; dungeon_quest.c:849      BHS +3
.org 0x164E
    JMP 0x494E ; dungeon_quest.c:850      JMP __frame_fault
.org 0x1651
    LDS16 RP0,[SP+4] ; dungeon_quest.c:851      LDS16 RP0,[SP+4]
.org 0x1654
    STXI [RP3+0],R0 ; dungeon_quest.c:852      STXI [RP3+0],R0
.org 0x1657
    LDS16 RP0,[SP+2] ; dungeon_quest.c:853      LDS16 RP0,[SP+2]
.org 0x165A
    STXI [RP3+1],R0 ; dungeon_quest.c:854      STXI [RP3+1],R0
.org 0x165D
    LDXI R0,[RP3+0] ; dungeon_quest.c:857      LDXI R0,[RP3+0]
.org 0x1660
    LDI R1,0x00 ; dungeon_quest.c:858      LDI R1,0
.org 0x1663
    LD R2,[0x8F28] ; dungeon_quest.c:859      LD R2,[c_7078]
.org 0x1667
    LDI R3,0x00 ; dungeon_quest.c:860      LDI R3,0
.org 0x166A
    CMP16 RP0,RP1 ; dungeon_quest.c:861      CMP16 RP0,RP1
.org 0x166C
    BEQ +3 ; dungeon_quest.c:862      BEQ +3
.org 0x166E
    JMP 0x1697 ; dungeon_quest.c:863      JMP L_75
.org 0x1671
    LDXI R0,[RP3+1] ; dungeon_quest.c:864      LDXI R0,[RP3+1]
.org 0x1674
    LDI R1,0x00 ; dungeon_quest.c:865      LDI R1,0
.org 0x1677
    LD R2,[0x8F29] ; dungeon_quest.c:866      LD R2,[c_7079]
.org 0x167B
    LDI R3,0x00 ; dungeon_quest.c:867      LDI R3,0
.org 0x167E
    CMP16 RP0,RP1 ; dungeon_quest.c:868      CMP16 RP0,RP1
.org 0x1680
    LDI16 RP0,0x0001 ; dungeon_quest.c:869      LDI16 RP0,1
.org 0x1684
    BEQ +4 ; dungeon_quest.c:870      BEQ +4
.org 0x1686
    LDI16 RP0,0x0000 ; dungeon_quest.c:871      LDI16 RP0,0
.org 0x168A
    OR R0,R1 ; dungeon_quest.c:872      OR R0,R1
.org 0x168C
    LDI16 RP0,0x0000 ; dungeon_quest.c:873      LDI16 RP0,0
.org 0x1690
    BEQ +2 ; dungeon_quest.c:874      BEQ +2
.org 0x1692
    INC16 RP0 ; dungeon_quest.c:875      INC16 RP0
.org 0x1694
    JMP 0x169B ; dungeon_quest.c:876      JMP L_76
.org 0x1697
    LDI16 RP0,0x0000 ; dungeon_quest.c:878      LDI16 RP0,0
.org 0x169B
    OR R0,R1 ; dungeon_quest.c:880      OR R0,R1
.org 0x169D
    BNE +3 ; dungeon_quest.c:881      BNE +3
.org 0x169F
    JMP 0x16CD ; dungeon_quest.c:882      JMP L_73
.org 0x16A2
    LDXI R0,[RP3+0] ; dungeon_quest.c:883      LDXI R0,[RP3+0]
.org 0x16A5
    LDI R1,0x00 ; dungeon_quest.c:884      LDI R1,0
.org 0x16A8
    LDI R1,0x00 ; dungeon_quest.c:885      LDI R1,0
.org 0x16AB
    PUSH16 RP0 ; dungeon_quest.c:886      PUSH16 RP0
.org 0x16AD
    LDXI R0,[RP3+1] ; dungeon_quest.c:887      LDXI R0,[RP3+1]
.org 0x16B0
    LDI R1,0x00 ; dungeon_quest.c:888      LDI R1,0
.org 0x16B3
    LDI R1,0x00 ; dungeon_quest.c:889      LDI R1,0
.org 0x16B6
    PUSH16 RP0 ; dungeon_quest.c:890      PUSH16 RP0
.org 0x16B8
    LDI16 RP0,0x0006 ; dungeon_quest.c:891      LDI16 RP0,0x0006
.org 0x16BC
    LDI R1,0x00 ; dungeon_quest.c:892      LDI R1,0
.org 0x16BF
    PUSH16 RP0 ; dungeon_quest.c:893      PUSH16 RP0
.org 0x16C1
    CALL 0x1491 ; dungeon_quest.c:894      CALL c_707574
.org 0x16C4
    ADJSP +6 ; dungeon_quest.c:895      ADJSP +6
.org 0x16C6
    LDI16 RP0,0x0000 ; dungeon_quest.c:896      LDI16 RP0,0
.org 0x16CA
    JMP 0x18D6 ; dungeon_quest.c:897      JMP L_69
.org 0x16CD
    LDI16 RP0,0x0000 ; dungeon_quest.c:900      LDI16 RP0,0x0000
.org 0x16D1
    LDI R1,0x00 ; dungeon_quest.c:901      LDI R1,0
.org 0x16D4
    STXI [RP3+2],R0 ; dungeon_quest.c:902      STXI [RP3+2],R0
.org 0x16D7
    LDXI R0,[RP3+2] ; dungeon_quest.c:904      LDXI R0,[RP3+2]
.org 0x16DA
    LDI R1,0x00 ; dungeon_quest.c:905      LDI R1,0
.org 0x16DD
    LDI16 RP1,0x0007 ; dungeon_quest.c:906      LDI16 RP1,0x0007
.org 0x16E1
    CMP16 RP0,RP1 ; dungeon_quest.c:907      CMP16 RP0,RP1
.org 0x16E3
    BLT +3 ; dungeon_quest.c:908      BLT +3
.org 0x16E5
    JMP 0x17B2 ; dungeon_quest.c:909      JMP L_81
.org 0x16E8
    LDI16 RP0,0x8F3C ; dungeon_quest.c:910      LDI16 RP0,c_6568
.org 0x16EC
    LDXI R2,[RP3+2] ; dungeon_quest.c:911      LDXI R2,[RP3+2]
.org 0x16EF
    LDI R3,0x00 ; dungeon_quest.c:912      LDI R3,0
.org 0x16F2
    ADD16 RP0,RP1 ; dungeon_quest.c:913      ADD16 RP0,RP1
.org 0x16F4
    LDX R0,[RP0] ; dungeon_quest.c:914      LDX R0,[RP0]
.org 0x16F6
    LDI R1,0x00 ; dungeon_quest.c:915      LDI R1,0
.org 0x16F9
    OR R0,R1 ; dungeon_quest.c:916      OR R0,R1
.org 0x16FB
    BNE +3 ; dungeon_quest.c:917      BNE +3
.org 0x16FD
    JMP 0x1730 ; dungeon_quest.c:918      JMP L_86
.org 0x1700
    LDI16 RP0,0x8F2E ; dungeon_quest.c:919      LDI16 RP0,c_6578
.org 0x1704
    LDXI R2,[RP3+2] ; dungeon_quest.c:920      LDXI R2,[RP3+2]
.org 0x1707
    LDI R3,0x00 ; dungeon_quest.c:921      LDI R3,0
.org 0x170A
    ADD16 RP0,RP1 ; dungeon_quest.c:922      ADD16 RP0,RP1
.org 0x170C
    LDX R0,[RP0] ; dungeon_quest.c:923      LDX R0,[RP0]
.org 0x170E
    LDI R1,0x00 ; dungeon_quest.c:924      LDI R1,0
.org 0x1711
    LDXI R2,[RP3+0] ; dungeon_quest.c:925      LDXI R2,[RP3+0]
.org 0x1714
    LDI R3,0x00 ; dungeon_quest.c:926      LDI R3,0
.org 0x1717
    CMP16 RP0,RP1 ; dungeon_quest.c:927      CMP16 RP0,RP1
.org 0x1719
    LDI16 RP0,0x0001 ; dungeon_quest.c:928      LDI16 RP0,1
.org 0x171D
    BEQ +4 ; dungeon_quest.c:929      BEQ +4
.org 0x171F
    LDI16 RP0,0x0000 ; dungeon_quest.c:930      LDI16 RP0,0
.org 0x1723
    OR R0,R1 ; dungeon_quest.c:931      OR R0,R1
.org 0x1725
    LDI16 RP0,0x0000 ; dungeon_quest.c:932      LDI16 RP0,0
.org 0x1729
    BEQ +2 ; dungeon_quest.c:933      BEQ +2
.org 0x172B
    INC16 RP0 ; dungeon_quest.c:934      INC16 RP0
.org 0x172D
    JMP 0x1734 ; dungeon_quest.c:935      JMP L_87
.org 0x1730
    LDI16 RP0,0x0000 ; dungeon_quest.c:937      LDI16 RP0,0
.org 0x1734
    OR R0,R1 ; dungeon_quest.c:939      OR R0,R1
.org 0x1736
    BNE +3 ; dungeon_quest.c:940      BNE +3
.org 0x1738
    JMP 0x176B ; dungeon_quest.c:941      JMP L_84
.org 0x173B
    LDI16 RP0,0x8F35 ; dungeon_quest.c:942      LDI16 RP0,c_6579
.org 0x173F
    LDXI R2,[RP3+2] ; dungeon_quest.c:943      LDXI R2,[RP3+2]
.org 0x1742
    LDI R3,0x00 ; dungeon_quest.c:944      LDI R3,0
.org 0x1745
    ADD16 RP0,RP1 ; dungeon_quest.c:945      ADD16 RP0,RP1
.org 0x1747
    LDX R0,[RP0] ; dungeon_quest.c:946      LDX R0,[RP0]
.org 0x1749
    LDI R1,0x00 ; dungeon_quest.c:947      LDI R1,0
.org 0x174C
    LDXI R2,[RP3+1] ; dungeon_quest.c:948      LDXI R2,[RP3+1]
.org 0x174F
    LDI R3,0x00 ; dungeon_quest.c:949      LDI R3,0
.org 0x1752
    CMP16 RP0,RP1 ; dungeon_quest.c:950      CMP16 RP0,RP1
.org 0x1754
    LDI16 RP0,0x0001 ; dungeon_quest.c:951      LDI16 RP0,1
.org 0x1758
    BEQ +4 ; dungeon_quest.c:952      BEQ +4
.org 0x175A
    LDI16 RP0,0x0000 ; dungeon_quest.c:953      LDI16 RP0,0
.org 0x175E
    OR R0,R1 ; dungeon_quest.c:954      OR R0,R1
.org 0x1760
    LDI16 RP0,0x0000 ; dungeon_quest.c:955      LDI16 RP0,0
.org 0x1764
    BEQ +2 ; dungeon_quest.c:956      BEQ +2
.org 0x1766
    INC16 RP0 ; dungeon_quest.c:957      INC16 RP0
.org 0x1768
    JMP 0x176F ; dungeon_quest.c:958      JMP L_85
.org 0x176B
    LDI16 RP0,0x0000 ; dungeon_quest.c:960      LDI16 RP0,0
.org 0x176F
    OR R0,R1 ; dungeon_quest.c:962      OR R0,R1
.org 0x1771
    BNE +3 ; dungeon_quest.c:963      BNE +3
.org 0x1773
    JMP 0x17A1 ; dungeon_quest.c:964      JMP L_82
.org 0x1776
    LDXI R0,[RP3+0] ; dungeon_quest.c:965      LDXI R0,[RP3+0]
.org 0x1779
    LDI R1,0x00 ; dungeon_quest.c:966      LDI R1,0
.org 0x177C
    LDI R1,0x00 ; dungeon_quest.c:967      LDI R1,0
.org 0x177F
    PUSH16 RP0 ; dungeon_quest.c:968      PUSH16 RP0
.org 0x1781
    LDXI R0,[RP3+1] ; dungeon_quest.c:969      LDXI R0,[RP3+1]
.org 0x1784
    LDI R1,0x00 ; dungeon_quest.c:970      LDI R1,0
.org 0x1787
    LDI R1,0x00 ; dungeon_quest.c:971      LDI R1,0
.org 0x178A
    PUSH16 RP0 ; dungeon_quest.c:972      PUSH16 RP0
.org 0x178C
    LDI16 RP0,0x0007 ; dungeon_quest.c:973      LDI16 RP0,0x0007
.org 0x1790
    LDI R1,0x00 ; dungeon_quest.c:974      LDI R1,0
.org 0x1793
    PUSH16 RP0 ; dungeon_quest.c:975      PUSH16 RP0
.org 0x1795
    CALL 0x1491 ; dungeon_quest.c:976      CALL c_707574
.org 0x1798
    ADJSP +6 ; dungeon_quest.c:977      ADJSP +6
.org 0x179A
    LDI16 RP0,0x0000 ; dungeon_quest.c:978      LDI16 RP0,0
.org 0x179E
    JMP 0x18D6 ; dungeon_quest.c:979      JMP L_69
.org 0x17A1
    LDXI R0,[RP3+2] ; dungeon_quest.c:983      LDXI R0,[RP3+2]
.org 0x17A4
    LDI R1,0x00 ; dungeon_quest.c:984      LDI R1,0
.org 0x17A7
    INC16 RP0 ; dungeon_quest.c:985      INC16 RP0
.org 0x17A9
    LDI R1,0x00 ; dungeon_quest.c:986      LDI R1,0
.org 0x17AC
    STXI [RP3+2],R0 ; dungeon_quest.c:987      STXI [RP3+2],R0
.org 0x17AF
    JMP 0x16D7 ; dungeon_quest.c:988      JMP L_79
.org 0x17B2
    LDI16 RP0,0x0000 ; dungeon_quest.c:991      LDI16 RP0,0x0000
.org 0x17B6
    LDI R1,0x00 ; dungeon_quest.c:992      LDI R1,0
.org 0x17B9
    STXI [RP3+2],R0 ; dungeon_quest.c:993      STXI [RP3+2],R0
.org 0x17BC
    LDXI R0,[RP3+2] ; dungeon_quest.c:995      LDXI R0,[RP3+2]
.org 0x17BF
    LDI R1,0x00 ; dungeon_quest.c:996      LDI R1,0
.org 0x17C2
    LDI16 RP1,0x0004 ; dungeon_quest.c:997      LDI16 RP1,0x0004
.org 0x17C6
    CMP16 RP0,RP1 ; dungeon_quest.c:998      CMP16 RP0,RP1
.org 0x17C8
    BLT +3 ; dungeon_quest.c:999      BLT +3
.org 0x17CA
    JMP 0x1897 ; dungeon_quest.c:1000      JMP L_92
.org 0x17CD
    LDI16 RP0,0x8F50 ; dungeon_quest.c:1001      LDI16 RP0,c_616374697665
.org 0x17D1
    LDXI R2,[RP3+2] ; dungeon_quest.c:1002      LDXI R2,[RP3+2]
.org 0x17D4
    LDI R3,0x00 ; dungeon_quest.c:1003      LDI R3,0
.org 0x17D7
    ADD16 RP0,RP1 ; dungeon_quest.c:1004      ADD16 RP0,RP1
.org 0x17D9
    LDX R0,[RP0] ; dungeon_quest.c:1005      LDX R0,[RP0]
.org 0x17DB
    LDI R1,0x00 ; dungeon_quest.c:1006      LDI R1,0
.org 0x17DE
    OR R0,R1 ; dungeon_quest.c:1007      OR R0,R1
.org 0x17E0
    BNE +3 ; dungeon_quest.c:1008      BNE +3
.org 0x17E2
    JMP 0x1815 ; dungeon_quest.c:1009      JMP L_97
.org 0x17E5
    LDI16 RP0,0x8F44 ; dungeon_quest.c:1010      LDI16 RP0,c_6278
.org 0x17E9
    LDXI R2,[RP3+2] ; dungeon_quest.c:1011      LDXI R2,[RP3+2]
.org 0x17EC
    LDI R3,0x00 ; dungeon_quest.c:1012      LDI R3,0
.org 0x17EF
    ADD16 RP0,RP1 ; dungeon_quest.c:1013      ADD16 RP0,RP1
.org 0x17F1
    LDX R0,[RP0] ; dungeon_quest.c:1014      LDX R0,[RP0]
.org 0x17F3
    LDI R1,0x00 ; dungeon_quest.c:1015      LDI R1,0
.org 0x17F6
    LDXI R2,[RP3+0] ; dungeon_quest.c:1016      LDXI R2,[RP3+0]
.org 0x17F9
    LDI R3,0x00 ; dungeon_quest.c:1017      LDI R3,0
.org 0x17FC
    CMP16 RP0,RP1 ; dungeon_quest.c:1018      CMP16 RP0,RP1
.org 0x17FE
    LDI16 RP0,0x0001 ; dungeon_quest.c:1019      LDI16 RP0,1
.org 0x1802
    BEQ +4 ; dungeon_quest.c:1020      BEQ +4
.org 0x1804
    LDI16 RP0,0x0000 ; dungeon_quest.c:1021      LDI16 RP0,0
.org 0x1808
    OR R0,R1 ; dungeon_quest.c:1022      OR R0,R1
.org 0x180A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1023      LDI16 RP0,0
.org 0x180E
    BEQ +2 ; dungeon_quest.c:1024      BEQ +2
.org 0x1810
    INC16 RP0 ; dungeon_quest.c:1025      INC16 RP0
.org 0x1812
    JMP 0x1819 ; dungeon_quest.c:1026      JMP L_98
.org 0x1815
    LDI16 RP0,0x0000 ; dungeon_quest.c:1028      LDI16 RP0,0
.org 0x1819
    OR R0,R1 ; dungeon_quest.c:1030      OR R0,R1
.org 0x181B
    BNE +3 ; dungeon_quest.c:1031      BNE +3
.org 0x181D
    JMP 0x1850 ; dungeon_quest.c:1032      JMP L_95
.org 0x1820
    LDI16 RP0,0x8F48 ; dungeon_quest.c:1033      LDI16 RP0,c_6279
.org 0x1824
    LDXI R2,[RP3+2] ; dungeon_quest.c:1034      LDXI R2,[RP3+2]
.org 0x1827
    LDI R3,0x00 ; dungeon_quest.c:1035      LDI R3,0
.org 0x182A
    ADD16 RP0,RP1 ; dungeon_quest.c:1036      ADD16 RP0,RP1
.org 0x182C
    LDX R0,[RP0] ; dungeon_quest.c:1037      LDX R0,[RP0]
.org 0x182E
    LDI R1,0x00 ; dungeon_quest.c:1038      LDI R1,0
.org 0x1831
    LDXI R2,[RP3+1] ; dungeon_quest.c:1039      LDXI R2,[RP3+1]
.org 0x1834
    LDI R3,0x00 ; dungeon_quest.c:1040      LDI R3,0
.org 0x1837
    CMP16 RP0,RP1 ; dungeon_quest.c:1041      CMP16 RP0,RP1
.org 0x1839
    LDI16 RP0,0x0001 ; dungeon_quest.c:1042      LDI16 RP0,1
.org 0x183D
    BEQ +4 ; dungeon_quest.c:1043      BEQ +4
.org 0x183F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1044      LDI16 RP0,0
.org 0x1843
    OR R0,R1 ; dungeon_quest.c:1045      OR R0,R1
.org 0x1845
    LDI16 RP0,0x0000 ; dungeon_quest.c:1046      LDI16 RP0,0
.org 0x1849
    BEQ +2 ; dungeon_quest.c:1047      BEQ +2
.org 0x184B
    INC16 RP0 ; dungeon_quest.c:1048      INC16 RP0
.org 0x184D
    JMP 0x1854 ; dungeon_quest.c:1049      JMP L_96
.org 0x1850
    LDI16 RP0,0x0000 ; dungeon_quest.c:1051      LDI16 RP0,0
.org 0x1854
    OR R0,R1 ; dungeon_quest.c:1053      OR R0,R1
.org 0x1856
    BNE +3 ; dungeon_quest.c:1054      BNE +3
.org 0x1858
    JMP 0x1886 ; dungeon_quest.c:1055      JMP L_93
.org 0x185B
    LDXI R0,[RP3+0] ; dungeon_quest.c:1056      LDXI R0,[RP3+0]
.org 0x185E
    LDI R1,0x00 ; dungeon_quest.c:1057      LDI R1,0
.org 0x1861
    LDI R1,0x00 ; dungeon_quest.c:1058      LDI R1,0
.org 0x1864
    PUSH16 RP0 ; dungeon_quest.c:1059      PUSH16 RP0
.org 0x1866
    LDXI R0,[RP3+1] ; dungeon_quest.c:1060      LDXI R0,[RP3+1]
.org 0x1869
    LDI R1,0x00 ; dungeon_quest.c:1061      LDI R1,0
.org 0x186C
    LDI R1,0x00 ; dungeon_quest.c:1062      LDI R1,0
.org 0x186F
    PUSH16 RP0 ; dungeon_quest.c:1063      PUSH16 RP0
.org 0x1871
    LDI16 RP0,0x0008 ; dungeon_quest.c:1064      LDI16 RP0,0x0008
.org 0x1875
    LDI R1,0x00 ; dungeon_quest.c:1065      LDI R1,0
.org 0x1878
    PUSH16 RP0 ; dungeon_quest.c:1066      PUSH16 RP0
.org 0x187A
    CALL 0x1491 ; dungeon_quest.c:1067      CALL c_707574
.org 0x187D
    ADJSP +6 ; dungeon_quest.c:1068      ADJSP +6
.org 0x187F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1069      LDI16 RP0,0
.org 0x1883
    JMP 0x18D6 ; dungeon_quest.c:1070      JMP L_69
.org 0x1886
    LDXI R0,[RP3+2] ; dungeon_quest.c:1074      LDXI R0,[RP3+2]
.org 0x1889
    LDI R1,0x00 ; dungeon_quest.c:1075      LDI R1,0
.org 0x188C
    INC16 RP0 ; dungeon_quest.c:1076      INC16 RP0
.org 0x188E
    LDI R1,0x00 ; dungeon_quest.c:1077      LDI R1,0
.org 0x1891
    STXI [RP3+2],R0 ; dungeon_quest.c:1078      STXI [RP3+2],R0
.org 0x1894
    JMP 0x17BC ; dungeon_quest.c:1079      JMP L_90
.org 0x1897
    LDXI R0,[RP3+0] ; dungeon_quest.c:1082      LDXI R0,[RP3+0]
.org 0x189A
    LDI R1,0x00 ; dungeon_quest.c:1083      LDI R1,0
.org 0x189D
    LDI R1,0x00 ; dungeon_quest.c:1084      LDI R1,0
.org 0x18A0
    PUSH16 RP0 ; dungeon_quest.c:1085      PUSH16 RP0
.org 0x18A2
    LDXI R0,[RP3+1] ; dungeon_quest.c:1086      LDXI R0,[RP3+1]
.org 0x18A5
    LDI R1,0x00 ; dungeon_quest.c:1087      LDI R1,0
.org 0x18A8
    LDI R1,0x00 ; dungeon_quest.c:1088      LDI R1,0
.org 0x18AB
    PUSH16 RP0 ; dungeon_quest.c:1089      PUSH16 RP0
.org 0x18AD
    LDXI R0,[RP3+0] ; dungeon_quest.c:1090      LDXI R0,[RP3+0]
.org 0x18B0
    LDI R1,0x00 ; dungeon_quest.c:1091      LDI R1,0
.org 0x18B3
    LDI R1,0x00 ; dungeon_quest.c:1092      LDI R1,0
.org 0x18B6
    PUSH16 RP0 ; dungeon_quest.c:1093      PUSH16 RP0
.org 0x18B8
    LDXI R0,[RP3+1] ; dungeon_quest.c:1094      LDXI R0,[RP3+1]
.org 0x18BB
    LDI R1,0x00 ; dungeon_quest.c:1095      LDI R1,0
.org 0x18BE
    LDI R1,0x00 ; dungeon_quest.c:1096      LDI R1,0
.org 0x18C1
    PUSH16 RP0 ; dungeon_quest.c:1097      PUSH16 RP0
.org 0x18C3
    CALL 0x1555 ; dungeon_quest.c:1098      CALL c_7465727261696E
.org 0x18C6
    ADJSP +4 ; dungeon_quest.c:1099      ADJSP +4
.org 0x18C8
    LDI R1,0x00 ; dungeon_quest.c:1100      LDI R1,0
.org 0x18CB
    PUSH16 RP0 ; dungeon_quest.c:1101      PUSH16 RP0
.org 0x18CD
    CALL 0x1491 ; dungeon_quest.c:1102      CALL c_707574
.org 0x18D0
    ADJSP +6 ; dungeon_quest.c:1103      ADJSP +6
.org 0x18D2
    LDI16 RP0,0x0000 ; dungeon_quest.c:1105      LDI16 RP0,0
.org 0x18D6
    LDI16 RP1,0x000E ; dungeon_quest.c:1107      LDI16 RP1,14
.org 0x18DA
    ADD16 RP3,RP1 ; dungeon_quest.c:1108      ADD16 RP3,RP1
.org 0x18DC
    RET ; dungeon_quest.c:1109      RET
.org 0x18DD
    LDI16 RP1,0x0008 ; dungeon_quest.c:1113      LDI16 RP1,8
.org 0x18E1
    SUB16 RP3,RP1 ; dungeon_quest.c:1114      SUB16 RP3,RP1
.org 0x18E3
    LDI16 RP1,0xA000 ; dungeon_quest.c:1115      LDI16 RP1,0xA000
.org 0x18E7
    CMP16 RP3,RP1 ; dungeon_quest.c:1116      CMP16 RP3,RP1
.org 0x18E9
    BHS +3 ; dungeon_quest.c:1117      BHS +3
.org 0x18EB
    JMP 0x494E ; dungeon_quest.c:1118      JMP __frame_fault
.org 0x18EE
    LDI16 RP0,0xF100 ; dungeon_quest.c:1121      LDI16 RP0,0xF100
.org 0x18F2
    PUSH16 RP0 ; dungeon_quest.c:1122      PUSH16 RP0
.org 0x18F4
    LDI16 RP0,0x0000 ; dungeon_quest.c:1123      LDI16 RP0,0x0000
.org 0x18F8
    LDI R1,0x00 ; dungeon_quest.c:1124      LDI R1,0
.org 0x18FB
    POP16 RP1 ; dungeon_quest.c:1125      POP16 RP1
.org 0x18FD
    STX [RP1],R0 ; dungeon_quest.c:1126      STX [RP1],R0
.org 0x18FF
    LDI16 RP0,0xD600 ; dungeon_quest.c:1127      LDI16 RP0,0xD600
.org 0x1903
    PUSH16 RP0 ; dungeon_quest.c:1128      PUSH16 RP0
.org 0x1905
    CALL 0x11B7 ; dungeon_quest.c:1129      CALL c_61646472657373
.org 0x1908
    ADJSP +2 ; dungeon_quest.c:1130      ADJSP +2
.org 0x190A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1131      LDI16 RP0,0x0000
.org 0x190E
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1132      STXI16 [RP3+0],RP0
.org 0x1911
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1134      LDXI16 RP0,[RP3+0]
.org 0x1914
    LDI16 RP1,0x0780 ; dungeon_quest.c:1135      LDI16 RP1,0x0780
.org 0x1918
    CMP16 RP0,RP1 ; dungeon_quest.c:1136      CMP16 RP0,RP1
.org 0x191A
    BLO +3 ; dungeon_quest.c:1137      BLO +3
.org 0x191C
    JMP 0x1938 ; dungeon_quest.c:1138      JMP L_107
.org 0x191F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1139      LDI16 RP0,0x0000
.org 0x1923
    LDI R1,0x00 ; dungeon_quest.c:1140      LDI R1,0
.org 0x1926
    PUSH16 RP0 ; dungeon_quest.c:1141      PUSH16 RP0
.org 0x1928
    CALL 0x1210 ; dungeon_quest.c:1142      CALL c_74696C65
.org 0x192B
    ADJSP +2 ; dungeon_quest.c:1143      ADJSP +2
.org 0x192D
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1145      LDXI16 RP0,[RP3+0]
.org 0x1930
    INC16 RP0 ; dungeon_quest.c:1146      INC16 RP0
.org 0x1932
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1147      STXI16 [RP3+0],RP0
.org 0x1935
    JMP 0x1911 ; dungeon_quest.c:1148      JMP L_105
.org 0x1938
    LDI16 RP0,0x0000 ; dungeon_quest.c:1152      LDI16 RP0,0
.org 0x193C
    LDI16 RP1,0x0008 ; dungeon_quest.c:1154      LDI16 RP1,8
.org 0x1940
    ADD16 RP3,RP1 ; dungeon_quest.c:1155      ADD16 RP3,RP1
.org 0x1942
    RET ; dungeon_quest.c:1156      RET
.org 0x1943
    LDI16 RP1,0x0008 ; dungeon_quest.c:1160      LDI16 RP1,8
.org 0x1947
    SUB16 RP3,RP1 ; dungeon_quest.c:1161      SUB16 RP3,RP1
.org 0x1949
    LDI16 RP1,0xA000 ; dungeon_quest.c:1162      LDI16 RP1,0xA000
.org 0x194D
    CMP16 RP3,RP1 ; dungeon_quest.c:1163      CMP16 RP3,RP1
.org 0x194F
    BHS +3 ; dungeon_quest.c:1164      BHS +3
.org 0x1951
    JMP 0x494E ; dungeon_quest.c:1165      JMP __frame_fault
.org 0x1954
    LDI16 RP0,0x9600 ; dungeon_quest.c:1173      LDI16 RP0,0x9600
.org 0x1958
    PUSH16 RP0 ; dungeon_quest.c:1174      PUSH16 RP0
.org 0x195A
    CALL 0x11B7 ; dungeon_quest.c:1175      CALL c_61646472657373
.org 0x195D
    ADJSP +2 ; dungeon_quest.c:1176      ADJSP +2
.org 0x195F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1177      LDI16 RP0,0x0000
.org 0x1963
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1178      STXI16 [RP3+0],RP0
.org 0x1966
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1180      LDXI16 RP0,[RP3+0]
.org 0x1969
    LDI16 RP1,0x0120 ; dungeon_quest.c:1181      LDI16 RP1,0x0120
.org 0x196D
    CMP16 RP0,RP1 ; dungeon_quest.c:1182      CMP16 RP0,RP1
.org 0x196F
    BLO +3 ; dungeon_quest.c:1183      BLO +3
.org 0x1971
    JMP 0x199A ; dungeon_quest.c:1184      JMP L_120
.org 0x1974
    LDI16 RP0,0xF106 ; dungeon_quest.c:1185      LDI16 RP0,0xF106
.org 0x1978
    PUSH16 RP0 ; dungeon_quest.c:1186      PUSH16 RP0
.org 0x197A
    LDI16 RP0,0x8010 ; dungeon_quest.c:1187      LDI16 RP0,c_617274
.org 0x197E
    LDXI16 RP1,[RP3+0] ; dungeon_quest.c:1188      LDXI16 RP1,[RP3+0]
.org 0x1981
    ADD16 RP0,RP1 ; dungeon_quest.c:1189      ADD16 RP0,RP1
.org 0x1983
    LDX R0,[RP0] ; dungeon_quest.c:1190      LDX R0,[RP0]
.org 0x1985
    LDI R1,0x00 ; dungeon_quest.c:1191      LDI R1,0
.org 0x1988
    LDI R1,0x00 ; dungeon_quest.c:1192      LDI R1,0
.org 0x198B
    POP16 RP1 ; dungeon_quest.c:1193      POP16 RP1
.org 0x198D
    STX [RP1],R0 ; dungeon_quest.c:1194      STX [RP1],R0
.org 0x198F
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1196      LDXI16 RP0,[RP3+0]
.org 0x1992
    INC16 RP0 ; dungeon_quest.c:1197      INC16 RP0
.org 0x1994
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1198      STXI16 [RP3+0],RP0
.org 0x1997
    JMP 0x1966 ; dungeon_quest.c:1199      JMP L_118
.org 0x199A
    LDI16 RP0,0x9A00 ; dungeon_quest.c:1202      LDI16 RP0,0x9A00
.org 0x199E
    PUSH16 RP0 ; dungeon_quest.c:1203      PUSH16 RP0
.org 0x19A0
    CALL 0x11B7 ; dungeon_quest.c:1204      CALL c_61646472657373
.org 0x19A3
    ADJSP +2 ; dungeon_quest.c:1205      ADJSP +2
.org 0x19A5
    LDI16 RP0,0x0000 ; dungeon_quest.c:1206      LDI16 RP0,0x0000
.org 0x19A9
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1207      STXI16 [RP3+0],RP0
.org 0x19AC
    LDI16 RP0,0x0000 ; dungeon_quest.c:1208      LDI16 RP0,0x0000
.org 0x19B0
    LDI R1,0x00 ; dungeon_quest.c:1209      LDI R1,0
.org 0x19B3
    STXI [RP3+2],R0 ; dungeon_quest.c:1210      STXI [RP3+2],R0
.org 0x19B6
    LDXI R0,[RP3+2] ; dungeon_quest.c:1212      LDXI R0,[RP3+2]
.org 0x19B9
    LDI R1,0x00 ; dungeon_quest.c:1213      LDI R1,0
.org 0x19BC
    LDI16 RP1,0x0024 ; dungeon_quest.c:1214      LDI16 RP1,0x0024
.org 0x19C0
    CMP16 RP0,RP1 ; dungeon_quest.c:1215      CMP16 RP0,RP1
.org 0x19C2
    BLT +3 ; dungeon_quest.c:1216      BLT +3
.org 0x19C4
    JMP 0x1B04 ; dungeon_quest.c:1217      JMP L_124
.org 0x19C7
    LDI16 RP0,0x0000 ; dungeon_quest.c:1218      LDI16 RP0,0x0000
.org 0x19CB
    LDI R1,0x00 ; dungeon_quest.c:1219      LDI R1,0
.org 0x19CE
    STXI [RP3+3],R0 ; dungeon_quest.c:1220      STXI [RP3+3],R0
.org 0x19D1
    LDXI R0,[RP3+3] ; dungeon_quest.c:1222      LDXI R0,[RP3+3]
.org 0x19D4
    LDI R1,0x00 ; dungeon_quest.c:1223      LDI R1,0
.org 0x19D7
    LDI16 RP1,0x0008 ; dungeon_quest.c:1224      LDI16 RP1,0x0008
.org 0x19DB
    CMP16 RP0,RP1 ; dungeon_quest.c:1225      CMP16 RP0,RP1
.org 0x19DD
    BLT +3 ; dungeon_quest.c:1226      BLT +3
.org 0x19DF
    JMP 0x1AF3 ; dungeon_quest.c:1227      JMP L_129
.org 0x19E2
    LDI16 RP0,0x0000 ; dungeon_quest.c:1228      LDI16 RP0,0x0000
.org 0x19E6
    LDI R1,0x00 ; dungeon_quest.c:1229      LDI R1,0
.org 0x19E9
    STXI [RP3+4],R0 ; dungeon_quest.c:1230      STXI [RP3+4],R0
.org 0x19EC
    LDXI R0,[RP3+3] ; dungeon_quest.c:1231      LDXI R0,[RP3+3]
.org 0x19EF
    LDI R1,0x00 ; dungeon_quest.c:1232      LDI R1,0
.org 0x19F2
    LDI16 RP1,0x0007 ; dungeon_quest.c:1233      LDI16 RP1,0x0007
.org 0x19F6
    CMP16 RP0,RP1 ; dungeon_quest.c:1234      CMP16 RP0,RP1
.org 0x19F8
    BLT +3 ; dungeon_quest.c:1235      BLT +3
.org 0x19FA
    JMP 0x1A20 ; dungeon_quest.c:1236      JMP L_131
.org 0x19FD
    LDI16 RP0,0x8130 ; dungeon_quest.c:1237      LDI16 RP0,c_666F6E745F726F7773
.org 0x1A01
    PUSH16 RP0 ; dungeon_quest.c:1238      PUSH16 RP0
.org 0x1A03
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1239      LDXI16 RP0,[RP3+0]
.org 0x1A06
    MOV16 RP2,RP0 ; dungeon_quest.c:1240      MOV16 RP2,RP0
.org 0x1A08
    INC16 RP0 ; dungeon_quest.c:1241      INC16 RP0
.org 0x1A0A
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1242      STXI16 [RP3+0],RP0
.org 0x1A0D
    MOV16 RP0,RP2 ; dungeon_quest.c:1243      MOV16 RP0,RP2
.org 0x1A0F
    MOV16 RP1,RP0 ; dungeon_quest.c:1244      MOV16 RP1,RP0
.org 0x1A11
    POP16 RP0 ; dungeon_quest.c:1245      POP16 RP0
.org 0x1A13
    ADD16 RP0,RP1 ; dungeon_quest.c:1246      ADD16 RP0,RP1
.org 0x1A15
    LDX R0,[RP0] ; dungeon_quest.c:1247      LDX R0,[RP0]
.org 0x1A17
    LDI R1,0x00 ; dungeon_quest.c:1248      LDI R1,0
.org 0x1A1A
    LDI R1,0x00 ; dungeon_quest.c:1249      LDI R1,0
.org 0x1A1D
    STXI [RP3+4],R0 ; dungeon_quest.c:1250      STXI [RP3+4],R0
.org 0x1A20
    LDXI R0,[RP3+4] ; dungeon_quest.c:1252      LDXI R0,[RP3+4]
.org 0x1A23
    LDI R1,0x00 ; dungeon_quest.c:1253      LDI R1,0
.org 0x1A26
    SHL R0 ; dungeon_quest.c:1254      SHL R0
.org 0x1A28
    RCL R1 ; dungeon_quest.c:1255      RCL R1
.org 0x1A2A
    SHL R0 ; dungeon_quest.c:1256      SHL R0
.org 0x1A2C
    RCL R1 ; dungeon_quest.c:1257      RCL R1
.org 0x1A2E
    LDI R1,0x00 ; dungeon_quest.c:1258      LDI R1,0
.org 0x1A31
    LDI R1,0x00 ; dungeon_quest.c:1259      LDI R1,0
.org 0x1A34
    STXI [RP3+4],R0 ; dungeon_quest.c:1260      STXI [RP3+4],R0
.org 0x1A37
    LDI16 RP0,0x0000 ; dungeon_quest.c:1261      LDI16 RP0,0x0000
.org 0x1A3B
    LDI R1,0x00 ; dungeon_quest.c:1262      LDI R1,0
.org 0x1A3E
    STXI [RP3+5],R0 ; dungeon_quest.c:1263      STXI [RP3+5],R0
.org 0x1A41
    LDXI R0,[RP3+5] ; dungeon_quest.c:1265      LDXI R0,[RP3+5]
.org 0x1A44
    LDI R1,0x00 ; dungeon_quest.c:1266      LDI R1,0
.org 0x1A47
    LDI16 RP1,0x0004 ; dungeon_quest.c:1267      LDI16 RP1,0x0004
.org 0x1A4B
    CMP16 RP0,RP1 ; dungeon_quest.c:1268      CMP16 RP0,RP1
.org 0x1A4D
    BLT +3 ; dungeon_quest.c:1269      BLT +3
.org 0x1A4F
    JMP 0x1AE2 ; dungeon_quest.c:1270      JMP L_136
.org 0x1A52
    LDI16 RP0,0x0000 ; dungeon_quest.c:1271      LDI16 RP0,0x0000
.org 0x1A56
    LDI R1,0x00 ; dungeon_quest.c:1272      LDI R1,0
.org 0x1A59
    STXI [RP3+6],R0 ; dungeon_quest.c:1273      STXI [RP3+6],R0
.org 0x1A5C
    LDXI R0,[RP3+4] ; dungeon_quest.c:1274      LDXI R0,[RP3+4]
.org 0x1A5F
    LDI R1,0x00 ; dungeon_quest.c:1275      LDI R1,0
.org 0x1A62
    LDI16 RP1,0x0080 ; dungeon_quest.c:1276      LDI16 RP1,0x0080
.org 0x1A66
    AND R0,R2 ; dungeon_quest.c:1277      AND R0,R2
.org 0x1A68
    AND R1,R3 ; dungeon_quest.c:1278      AND R1,R3
.org 0x1A6A
    OR R0,R1 ; dungeon_quest.c:1279      OR R0,R1
.org 0x1A6C
    BNE +3 ; dungeon_quest.c:1280      BNE +3
.org 0x1A6E
    JMP 0x1A7B ; dungeon_quest.c:1281      JMP L_138
.org 0x1A71
    LDI16 RP0,0x00F0 ; dungeon_quest.c:1282      LDI16 RP0,0x00F0
.org 0x1A75
    LDI R1,0x00 ; dungeon_quest.c:1283      LDI R1,0
.org 0x1A78
    STXI [RP3+6],R0 ; dungeon_quest.c:1284      STXI [RP3+6],R0
.org 0x1A7B
    LDXI R0,[RP3+4] ; dungeon_quest.c:1286      LDXI R0,[RP3+4]
.org 0x1A7E
    LDI R1,0x00 ; dungeon_quest.c:1287      LDI R1,0
.org 0x1A81
    LDI16 RP1,0x0040 ; dungeon_quest.c:1288      LDI16 RP1,0x0040
.org 0x1A85
    AND R0,R2 ; dungeon_quest.c:1289      AND R0,R2
.org 0x1A87
    AND R1,R3 ; dungeon_quest.c:1290      AND R1,R3
.org 0x1A89
    OR R0,R1 ; dungeon_quest.c:1291      OR R0,R1
.org 0x1A8B
    BNE +3 ; dungeon_quest.c:1292      BNE +3
.org 0x1A8D
    JMP 0x1AA7 ; dungeon_quest.c:1293      JMP L_140
.org 0x1A90
    LDXI R0,[RP3+6] ; dungeon_quest.c:1294      LDXI R0,[RP3+6]
.org 0x1A93
    LDI R1,0x00 ; dungeon_quest.c:1295      LDI R1,0
.org 0x1A96
    LDI16 RP1,0x000F ; dungeon_quest.c:1296      LDI16 RP1,0x000F
.org 0x1A9A
    OR R0,R2 ; dungeon_quest.c:1297      OR R0,R2
.org 0x1A9C
    OR R1,R3 ; dungeon_quest.c:1298      OR R1,R3
.org 0x1A9E
    LDI R1,0x00 ; dungeon_quest.c:1299      LDI R1,0
.org 0x1AA1
    LDI R1,0x00 ; dungeon_quest.c:1300      LDI R1,0
.org 0x1AA4
    STXI [RP3+6],R0 ; dungeon_quest.c:1301      STXI [RP3+6],R0
.org 0x1AA7
    LDI16 RP0,0xF106 ; dungeon_quest.c:1303      LDI16 RP0,0xF106
.org 0x1AAB
    PUSH16 RP0 ; dungeon_quest.c:1304      PUSH16 RP0
.org 0x1AAD
    LDXI R0,[RP3+6] ; dungeon_quest.c:1305      LDXI R0,[RP3+6]
.org 0x1AB0
    LDI R1,0x00 ; dungeon_quest.c:1306      LDI R1,0
.org 0x1AB3
    LDI R1,0x00 ; dungeon_quest.c:1307      LDI R1,0
.org 0x1AB6
    POP16 RP1 ; dungeon_quest.c:1308      POP16 RP1
.org 0x1AB8
    STX [RP1],R0 ; dungeon_quest.c:1309      STX [RP1],R0
.org 0x1ABA
    LDXI R0,[RP3+4] ; dungeon_quest.c:1310      LDXI R0,[RP3+4]
.org 0x1ABD
    LDI R1,0x00 ; dungeon_quest.c:1311      LDI R1,0
.org 0x1AC0
    SHL R0 ; dungeon_quest.c:1312      SHL R0
.org 0x1AC2
    RCL R1 ; dungeon_quest.c:1313      RCL R1
.org 0x1AC4
    SHL R0 ; dungeon_quest.c:1314      SHL R0
.org 0x1AC6
    RCL R1 ; dungeon_quest.c:1315      RCL R1
.org 0x1AC8
    LDI R1,0x00 ; dungeon_quest.c:1316      LDI R1,0
.org 0x1ACB
    LDI R1,0x00 ; dungeon_quest.c:1317      LDI R1,0
.org 0x1ACE
    STXI [RP3+4],R0 ; dungeon_quest.c:1318      STXI [RP3+4],R0
.org 0x1AD1
    LDXI R0,[RP3+5] ; dungeon_quest.c:1321      LDXI R0,[RP3+5]
.org 0x1AD4
    LDI R1,0x00 ; dungeon_quest.c:1322      LDI R1,0
.org 0x1AD7
    INC16 RP0 ; dungeon_quest.c:1323      INC16 RP0
.org 0x1AD9
    LDI R1,0x00 ; dungeon_quest.c:1324      LDI R1,0
.org 0x1ADC
    STXI [RP3+5],R0 ; dungeon_quest.c:1325      STXI [RP3+5],R0
.org 0x1ADF
    JMP 0x1A41 ; dungeon_quest.c:1326      JMP L_134
.org 0x1AE2
    LDXI R0,[RP3+3] ; dungeon_quest.c:1331      LDXI R0,[RP3+3]
.org 0x1AE5
    LDI R1,0x00 ; dungeon_quest.c:1332      LDI R1,0
.org 0x1AE8
    INC16 RP0 ; dungeon_quest.c:1333      INC16 RP0
.org 0x1AEA
    LDI R1,0x00 ; dungeon_quest.c:1334      LDI R1,0
.org 0x1AED
    STXI [RP3+3],R0 ; dungeon_quest.c:1335      STXI [RP3+3],R0
.org 0x1AF0
    JMP 0x19D1 ; dungeon_quest.c:1336      JMP L_127
.org 0x1AF3
    LDXI R0,[RP3+2] ; dungeon_quest.c:1341      LDXI R0,[RP3+2]
.org 0x1AF6
    LDI R1,0x00 ; dungeon_quest.c:1342      LDI R1,0
.org 0x1AF9
    INC16 RP0 ; dungeon_quest.c:1343      INC16 RP0
.org 0x1AFB
    LDI R1,0x00 ; dungeon_quest.c:1344      LDI R1,0
.org 0x1AFE
    STXI [RP3+2],R0 ; dungeon_quest.c:1345      STXI [RP3+2],R0
.org 0x1B01
    JMP 0x19B6 ; dungeon_quest.c:1346      JMP L_122
.org 0x1B04
    LDI16 RP0,0x0000 ; dungeon_quest.c:1350      LDI16 RP0,0
.org 0x1B08
    LDI16 RP1,0x0008 ; dungeon_quest.c:1352      LDI16 RP1,8
.org 0x1B0C
    ADD16 RP3,RP1 ; dungeon_quest.c:1353      ADD16 RP3,RP1
.org 0x1B0E
    RET ; dungeon_quest.c:1354      RET
.org 0x1B0F
    LDI16 RP1,0x0008 ; dungeon_quest.c:1358      LDI16 RP1,8
.org 0x1B13
    SUB16 RP3,RP1 ; dungeon_quest.c:1359      SUB16 RP3,RP1
.org 0x1B15
    LDI16 RP1,0xA000 ; dungeon_quest.c:1360      LDI16 RP1,0xA000
.org 0x1B19
    CMP16 RP3,RP1 ; dungeon_quest.c:1361      CMP16 RP3,RP1
.org 0x1B1B
    BHS +3 ; dungeon_quest.c:1362      BHS +3
.org 0x1B1D
    JMP 0x494E ; dungeon_quest.c:1363      JMP __frame_fault
.org 0x1B20
    LDS16 RP0,[SP+10] ; dungeon_quest.c:1364      LDS16 RP0,[SP+10]
.org 0x1B23
    STXI [RP3+0],R0 ; dungeon_quest.c:1365      STXI [RP3+0],R0
.org 0x1B26
    LDS16 RP0,[SP+8] ; dungeon_quest.c:1366      LDS16 RP0,[SP+8]
.org 0x1B29
    STXI [RP3+1],R0 ; dungeon_quest.c:1367      STXI [RP3+1],R0
.org 0x1B2C
    LDS16 RP0,[SP+6] ; dungeon_quest.c:1368      LDS16 RP0,[SP+6]
.org 0x1B2F
    STXI [RP3+2],R0 ; dungeon_quest.c:1369      STXI [RP3+2],R0
.org 0x1B32
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1370      LDS16 RP0,[SP+4]
.org 0x1B35
    STXI [RP3+3],R0 ; dungeon_quest.c:1371      STXI [RP3+3],R0
.org 0x1B38
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1372      LDS16 RP0,[SP+2]
.org 0x1B3B
    STXI [RP3+4],R0 ; dungeon_quest.c:1373      STXI [RP3+4],R0
.org 0x1B3E
    LDI16 RP0,0xF202 ; dungeon_quest.c:1376      LDI16 RP0,0xF202
.org 0x1B42
    PUSH16 RP0 ; dungeon_quest.c:1377      PUSH16 RP0
.org 0x1B44
    LDXI R0,[RP3+0] ; dungeon_quest.c:1378      LDXI R0,[RP3+0]
.org 0x1B47
    LDI R1,0x00 ; dungeon_quest.c:1379      LDI R1,0
.org 0x1B4A
    LDI R1,0x00 ; dungeon_quest.c:1380      LDI R1,0
.org 0x1B4D
    POP16 RP1 ; dungeon_quest.c:1381      POP16 RP1
.org 0x1B4F
    STX [RP1],R0 ; dungeon_quest.c:1382      STX [RP1],R0
.org 0x1B51
    LDI16 RP0,0xF214 ; dungeon_quest.c:1383      LDI16 RP0,0xF214
.org 0x1B55
    PUSH16 RP0 ; dungeon_quest.c:1384      PUSH16 RP0
.org 0x1B57
    LDI16 RP0,0x0000 ; dungeon_quest.c:1385      LDI16 RP0,0x0000
.org 0x1B5B
    LDI R1,0x00 ; dungeon_quest.c:1386      LDI R1,0
.org 0x1B5E
    POP16 RP1 ; dungeon_quest.c:1387      POP16 RP1
.org 0x1B60
    STX [RP1],R0 ; dungeon_quest.c:1388      STX [RP1],R0
.org 0x1B62
    LDI16 RP0,0xF215 ; dungeon_quest.c:1389      LDI16 RP0,0xF215
.org 0x1B66
    PUSH16 RP0 ; dungeon_quest.c:1390      PUSH16 RP0
.org 0x1B68
    LDXI R0,[RP3+1] ; dungeon_quest.c:1391      LDXI R0,[RP3+1]
.org 0x1B6B
    LDI R1,0x00 ; dungeon_quest.c:1392      LDI R1,0
.org 0x1B6E
    LDI R1,0x00 ; dungeon_quest.c:1393      LDI R1,0
.org 0x1B71
    POP16 RP1 ; dungeon_quest.c:1394      POP16 RP1
.org 0x1B73
    STX [RP1],R0 ; dungeon_quest.c:1395      STX [RP1],R0
.org 0x1B75
    LDI16 RP0,0xF216 ; dungeon_quest.c:1396      LDI16 RP0,0xF216
.org 0x1B79
    PUSH16 RP0 ; dungeon_quest.c:1397      PUSH16 RP0
.org 0x1B7B
    LDXI R0,[RP3+2] ; dungeon_quest.c:1398      LDXI R0,[RP3+2]
.org 0x1B7E
    LDI R1,0x00 ; dungeon_quest.c:1399      LDI R1,0
.org 0x1B81
    LDI R1,0x00 ; dungeon_quest.c:1400      LDI R1,0
.org 0x1B84
    POP16 RP1 ; dungeon_quest.c:1401      POP16 RP1
.org 0x1B86
    STX [RP1],R0 ; dungeon_quest.c:1402      STX [RP1],R0
.org 0x1B88
    LDI16 RP0,0xF217 ; dungeon_quest.c:1404      LDI16 RP0,0xF217
.org 0x1B8C
    PUSH16 RP0 ; dungeon_quest.c:1405      PUSH16 RP0
.org 0x1B8E
    LDXI R0,[RP3+3] ; dungeon_quest.c:1406      LDXI R0,[RP3+3]
.org 0x1B91
    LDI R1,0x00 ; dungeon_quest.c:1407      LDI R1,0
.org 0x1B94
    LDI R1,0x00 ; dungeon_quest.c:1408      LDI R1,0
.org 0x1B97
    POP16 RP1 ; dungeon_quest.c:1409      POP16 RP1
.org 0x1B99
    STX [RP1],R0 ; dungeon_quest.c:1410      STX [RP1],R0
.org 0x1B9B
    LDI16 RP0,0xF218 ; dungeon_quest.c:1411      LDI16 RP0,0xF218
.org 0x1B9F
    PUSH16 RP0 ; dungeon_quest.c:1412      PUSH16 RP0
.org 0x1BA1
    LDXI R0,[RP3+4] ; dungeon_quest.c:1413      LDXI R0,[RP3+4]
.org 0x1BA4
    LDI R1,0x00 ; dungeon_quest.c:1414      LDI R1,0
.org 0x1BA7
    LDI R1,0x00 ; dungeon_quest.c:1415      LDI R1,0
.org 0x1BAA
    POP16 RP1 ; dungeon_quest.c:1416      POP16 RP1
.org 0x1BAC
    STX [RP1],R0 ; dungeon_quest.c:1417      STX [RP1],R0
.org 0x1BAE
    LDI16 RP0,0xF219 ; dungeon_quest.c:1418      LDI16 RP0,0xF219
.org 0x1BB2
    PUSH16 RP0 ; dungeon_quest.c:1419      PUSH16 RP0
.org 0x1BB4
    LDI16 RP0,0x00A0 ; dungeon_quest.c:1420      LDI16 RP0,0x00A0
.org 0x1BB8
    LDI R1,0x00 ; dungeon_quest.c:1421      LDI R1,0
.org 0x1BBB
    POP16 RP1 ; dungeon_quest.c:1422      POP16 RP1
.org 0x1BBD
    STX [RP1],R0 ; dungeon_quest.c:1423      STX [RP1],R0
.org 0x1BBF
    LDI16 RP0,0xF21A ; dungeon_quest.c:1425      LDI16 RP0,0xF21A
.org 0x1BC3
    PUSH16 RP0 ; dungeon_quest.c:1426      PUSH16 RP0
.org 0x1BC5
    LDI16 RP0,0x0000 ; dungeon_quest.c:1427      LDI16 RP0,0x0000
.org 0x1BC9
    LDI R1,0x00 ; dungeon_quest.c:1428      LDI R1,0
.org 0x1BCC
    POP16 RP1 ; dungeon_quest.c:1429      POP16 RP1
.org 0x1BCE
    STX [RP1],R0 ; dungeon_quest.c:1430      STX [RP1],R0
.org 0x1BD0
    LDI16 RP0,0xF21B ; dungeon_quest.c:1431      LDI16 RP0,0xF21B
.org 0x1BD4
    PUSH16 RP0 ; dungeon_quest.c:1432      PUSH16 RP0
.org 0x1BD6
    LDI16 RP0,0x000C ; dungeon_quest.c:1433      LDI16 RP0,0x000C
.org 0x1BDA
    LDI R1,0x00 ; dungeon_quest.c:1434      LDI R1,0
.org 0x1BDD
    POP16 RP1 ; dungeon_quest.c:1435      POP16 RP1
.org 0x1BDF
    STX [RP1],R0 ; dungeon_quest.c:1436      STX [RP1],R0
.org 0x1BE1
    LDI16 RP0,0xF21C ; dungeon_quest.c:1437      LDI16 RP0,0xF21C
.org 0x1BE5
    PUSH16 RP0 ; dungeon_quest.c:1438      PUSH16 RP0
.org 0x1BE7
    LDI16 RP0,0x001E ; dungeon_quest.c:1439      LDI16 RP0,0x001E
.org 0x1BEB
    LDI R1,0x00 ; dungeon_quest.c:1440      LDI R1,0
.org 0x1BEE
    POP16 RP1 ; dungeon_quest.c:1441      POP16 RP1
.org 0x1BF0
    STX [RP1],R0 ; dungeon_quest.c:1442      STX [RP1],R0
.org 0x1BF2
    LDI16 RP0,0xF21D ; dungeon_quest.c:1443      LDI16 RP0,0xF21D
.org 0x1BF6
    PUSH16 RP0 ; dungeon_quest.c:1444      PUSH16 RP0
.org 0x1BF8
    LDI16 RP0,0x0004 ; dungeon_quest.c:1445      LDI16 RP0,0x0004
.org 0x1BFC
    LDI R1,0x00 ; dungeon_quest.c:1446      LDI R1,0
.org 0x1BFF
    POP16 RP1 ; dungeon_quest.c:1447      POP16 RP1
.org 0x1C01
    STX [RP1],R0 ; dungeon_quest.c:1448      STX [RP1],R0
.org 0x1C03
    LDI16 RP0,0xF21E ; dungeon_quest.c:1450      LDI16 RP0,0xF21E
.org 0x1C07
    PUSH16 RP0 ; dungeon_quest.c:1451      PUSH16 RP0
.org 0x1C09
    LDI16 RP0,0x00FF ; dungeon_quest.c:1452      LDI16 RP0,0x00FF
.org 0x1C0D
    LDI R1,0x00 ; dungeon_quest.c:1453      LDI R1,0
.org 0x1C10
    POP16 RP1 ; dungeon_quest.c:1454      POP16 RP1
.org 0x1C12
    STX [RP1],R0 ; dungeon_quest.c:1455      STX [RP1],R0
.org 0x1C14
    LDI16 RP0,0xF21F ; dungeon_quest.c:1456      LDI16 RP0,0xF21F
.org 0x1C18
    PUSH16 RP0 ; dungeon_quest.c:1457      PUSH16 RP0
.org 0x1C1A
    LDI16 RP0,0x0001 ; dungeon_quest.c:1458      LDI16 RP0,0x0001
.org 0x1C1E
    LDI R1,0x00 ; dungeon_quest.c:1459      LDI R1,0
.org 0x1C21
    POP16 RP1 ; dungeon_quest.c:1460      POP16 RP1
.org 0x1C23
    STX [RP1],R0 ; dungeon_quest.c:1461      STX [RP1],R0
.org 0x1C25
    LDI16 RP0,0xF220 ; dungeon_quest.c:1462      LDI16 RP0,0xF220
.org 0x1C29
    PUSH16 RP0 ; dungeon_quest.c:1463      PUSH16 RP0
.org 0x1C2B
    LDI16 RP0,0x0012 ; dungeon_quest.c:1464      LDI16 RP0,0x0012
.org 0x1C2F
    LDI R1,0x00 ; dungeon_quest.c:1465      LDI R1,0
.org 0x1C32
    POP16 RP1 ; dungeon_quest.c:1466      POP16 RP1
.org 0x1C34
    STX [RP1],R0 ; dungeon_quest.c:1467      STX [RP1],R0
.org 0x1C36
    LDI16 RP0,0xF221 ; dungeon_quest.c:1468      LDI16 RP0,0xF221
.org 0x1C3A
    PUSH16 RP0 ; dungeon_quest.c:1469      PUSH16 RP0
.org 0x1C3C
    LDI16 RP0,0x0078 ; dungeon_quest.c:1470      LDI16 RP0,0x0078
.org 0x1C40
    LDI R1,0x00 ; dungeon_quest.c:1471      LDI R1,0
.org 0x1C43
    POP16 RP1 ; dungeon_quest.c:1472      POP16 RP1
.org 0x1C45
    STX [RP1],R0 ; dungeon_quest.c:1473      STX [RP1],R0
.org 0x1C47
    LDI16 RP0,0xF222 ; dungeon_quest.c:1474      LDI16 RP0,0xF222
.org 0x1C4B
    PUSH16 RP0 ; dungeon_quest.c:1475      PUSH16 RP0
.org 0x1C4D
    LDI16 RP0,0x0005 ; dungeon_quest.c:1476      LDI16 RP0,0x0005
.org 0x1C51
    LDI R1,0x00 ; dungeon_quest.c:1477      LDI R1,0
.org 0x1C54
    POP16 RP1 ; dungeon_quest.c:1478      POP16 RP1
.org 0x1C56
    STX [RP1],R0 ; dungeon_quest.c:1479      STX [RP1],R0
.org 0x1C58
    LDI16 RP0,0x0000 ; dungeon_quest.c:1481      LDI16 RP0,0
.org 0x1C5C
    LDI16 RP1,0x0008 ; dungeon_quest.c:1483      LDI16 RP1,8
.org 0x1C60
    ADD16 RP3,RP1 ; dungeon_quest.c:1484      ADD16 RP3,RP1
.org 0x1C62
    RET ; dungeon_quest.c:1485      RET
.org 0x1C63
    LDI16 RP1,0x000A ; dungeon_quest.c:1489      LDI16 RP1,10
.org 0x1C67
    SUB16 RP3,RP1 ; dungeon_quest.c:1490      SUB16 RP3,RP1
.org 0x1C69
    LDI16 RP1,0xA000 ; dungeon_quest.c:1491      LDI16 RP1,0xA000
.org 0x1C6D
    CMP16 RP3,RP1 ; dungeon_quest.c:1492      CMP16 RP3,RP1
.org 0x1C6F
    BHS +3 ; dungeon_quest.c:1493      BHS +3
.org 0x1C71
    JMP 0x494E ; dungeon_quest.c:1494      JMP __frame_fault
.org 0x1C74
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1495      LDS16 RP0,[SP+4]
.org 0x1C77
    STXI [RP3+0],R0 ; dungeon_quest.c:1496      STXI [RP3+0],R0
.org 0x1C7A
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1497      LDS16 RP0,[SP+2]
.org 0x1C7D
    STXI [RP3+1],R0 ; dungeon_quest.c:1498      STXI [RP3+1],R0
.org 0x1C80
    LDXI R0,[RP3+1] ; dungeon_quest.c:1501      LDXI R0,[RP3+1]
.org 0x1C83
    LDI R1,0x00 ; dungeon_quest.c:1502      LDI R1,0
.org 0x1C86
    LDI16 RP1,0x0003 ; dungeon_quest.c:1503      LDI16 RP1,0x0003
.org 0x1C8A
    CALL 0x4951 ; dungeon_quest.c:1504      CALL __mul
.org 0x1C8D
    LDI R1,0x00 ; dungeon_quest.c:1505      LDI R1,0
.org 0x1C90
    LDI R1,0x00 ; dungeon_quest.c:1506      LDI R1,0
.org 0x1C93
    STXI [RP3+2],R0 ; dungeon_quest.c:1507      STXI [RP3+2],R0
.org 0x1C96
    LDI16 RP0,0xF202 ; dungeon_quest.c:1509      LDI16 RP0,0xF202
.org 0x1C9A
    PUSH16 RP0 ; dungeon_quest.c:1510      PUSH16 RP0
.org 0x1C9C
    LDXI R0,[RP3+0] ; dungeon_quest.c:1511      LDXI R0,[RP3+0]
.org 0x1C9F
    LDI R1,0x00 ; dungeon_quest.c:1512      LDI R1,0
.org 0x1CA2
    LDI R1,0x00 ; dungeon_quest.c:1513      LDI R1,0
.org 0x1CA5
    POP16 RP1 ; dungeon_quest.c:1514      POP16 RP1
.org 0x1CA7
    STX [RP1],R0 ; dungeon_quest.c:1515      STX [RP1],R0
.org 0x1CA9
    LDXI R0,[RP3+1] ; dungeon_quest.c:1517      LDXI R0,[RP3+1]
.org 0x1CAC
    LDI R1,0x00 ; dungeon_quest.c:1518      LDI R1,0
.org 0x1CAF
    OR R0,R1 ; dungeon_quest.c:1519      OR R0,R1
.org 0x1CB1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1520      LDI16 RP0,0
.org 0x1CB5
    BNE +2 ; dungeon_quest.c:1521      BNE +2
.org 0x1CB7
    INC16 RP0 ; dungeon_quest.c:1522      INC16 RP0
.org 0x1CB9
    OR R0,R1 ; dungeon_quest.c:1523      OR R0,R1
.org 0x1CBB
    BNE +3 ; dungeon_quest.c:1524      BNE +3
.org 0x1CBD
    JMP 0x1CD8 ; dungeon_quest.c:1525      JMP L_149
.org 0x1CC0
    LDI16 RP0,0xF213 ; dungeon_quest.c:1526      LDI16 RP0,0xF213
.org 0x1CC4
    PUSH16 RP0 ; dungeon_quest.c:1527      PUSH16 RP0
.org 0x1CC6
    LDI16 RP0,0x0004 ; dungeon_quest.c:1528      LDI16 RP0,0x0004
.org 0x1CCA
    LDI R1,0x00 ; dungeon_quest.c:1529      LDI R1,0
.org 0x1CCD
    POP16 RP1 ; dungeon_quest.c:1530      POP16 RP1
.org 0x1CCF
    STX [RP1],R0 ; dungeon_quest.c:1531      STX [RP1],R0
.org 0x1CD1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1532      LDI16 RP0,0
.org 0x1CD5
    JMP 0x1D59 ; dungeon_quest.c:1533      JMP L_145
.org 0x1CD8
    LDI16 RP0,0xF210 ; dungeon_quest.c:1537      LDI16 RP0,0xF210
.org 0x1CDC
    PUSH16 RP0 ; dungeon_quest.c:1538      PUSH16 RP0
.org 0x1CDE
    LDI16 RP0,0x822C ; dungeon_quest.c:1539      LDI16 RP0,c_6E6F746573
.org 0x1CE2
    LDXI R2,[RP3+2] ; dungeon_quest.c:1540      LDXI R2,[RP3+2]
.org 0x1CE5
    LDI R3,0x00 ; dungeon_quest.c:1541      LDI R3,0
.org 0x1CE8
    ADD16 RP0,RP1 ; dungeon_quest.c:1542      ADD16 RP0,RP1
.org 0x1CEA
    LDX R0,[RP0] ; dungeon_quest.c:1543      LDX R0,[RP0]
.org 0x1CEC
    LDI R1,0x00 ; dungeon_quest.c:1544      LDI R1,0
.org 0x1CEF
    LDI R1,0x00 ; dungeon_quest.c:1545      LDI R1,0
.org 0x1CF2
    POP16 RP1 ; dungeon_quest.c:1546      POP16 RP1
.org 0x1CF4
    STX [RP1],R0 ; dungeon_quest.c:1547      STX [RP1],R0
.org 0x1CF6
    LDI16 RP0,0xF211 ; dungeon_quest.c:1548      LDI16 RP0,0xF211
.org 0x1CFA
    PUSH16 RP0 ; dungeon_quest.c:1549      PUSH16 RP0
.org 0x1CFC
    LDI16 RP0,0x822C ; dungeon_quest.c:1550      LDI16 RP0,c_6E6F746573
.org 0x1D00
    PUSH16 RP0 ; dungeon_quest.c:1551      PUSH16 RP0
.org 0x1D02
    LDXI R0,[RP3+2] ; dungeon_quest.c:1552      LDXI R0,[RP3+2]
.org 0x1D05
    LDI R1,0x00 ; dungeon_quest.c:1553      LDI R1,0
.org 0x1D08
    INC16 RP0 ; dungeon_quest.c:1554      INC16 RP0
.org 0x1D0A
    MOV16 RP1,RP0 ; dungeon_quest.c:1555      MOV16 RP1,RP0
.org 0x1D0C
    POP16 RP0 ; dungeon_quest.c:1556      POP16 RP0
.org 0x1D0E
    ADD16 RP0,RP1 ; dungeon_quest.c:1557      ADD16 RP0,RP1
.org 0x1D10
    LDX R0,[RP0] ; dungeon_quest.c:1558      LDX R0,[RP0]
.org 0x1D12
    LDI R1,0x00 ; dungeon_quest.c:1559      LDI R1,0
.org 0x1D15
    LDI R1,0x00 ; dungeon_quest.c:1560      LDI R1,0
.org 0x1D18
    POP16 RP1 ; dungeon_quest.c:1561      POP16 RP1
.org 0x1D1A
    STX [RP1],R0 ; dungeon_quest.c:1562      STX [RP1],R0
.org 0x1D1C
    LDI16 RP0,0xF212 ; dungeon_quest.c:1563      LDI16 RP0,0xF212
.org 0x1D20
    PUSH16 RP0 ; dungeon_quest.c:1564      PUSH16 RP0
.org 0x1D22
    LDI16 RP0,0x822C ; dungeon_quest.c:1565      LDI16 RP0,c_6E6F746573
.org 0x1D26
    PUSH16 RP0 ; dungeon_quest.c:1566      PUSH16 RP0
.org 0x1D28
    LDXI R0,[RP3+2] ; dungeon_quest.c:1567      LDXI R0,[RP3+2]
.org 0x1D2B
    LDI R1,0x00 ; dungeon_quest.c:1568      LDI R1,0
.org 0x1D2E
    INC16 RP0 ; dungeon_quest.c:1569      INC16 RP0
.org 0x1D30
    INC16 RP0 ; dungeon_quest.c:1570      INC16 RP0
.org 0x1D32
    MOV16 RP1,RP0 ; dungeon_quest.c:1571      MOV16 RP1,RP0
.org 0x1D34
    POP16 RP0 ; dungeon_quest.c:1572      POP16 RP0
.org 0x1D36
    ADD16 RP0,RP1 ; dungeon_quest.c:1573      ADD16 RP0,RP1
.org 0x1D38
    LDX R0,[RP0] ; dungeon_quest.c:1574      LDX R0,[RP0]
.org 0x1D3A
    LDI R1,0x00 ; dungeon_quest.c:1575      LDI R1,0
.org 0x1D3D
    LDI R1,0x00 ; dungeon_quest.c:1576      LDI R1,0
.org 0x1D40
    POP16 RP1 ; dungeon_quest.c:1577      POP16 RP1
.org 0x1D42
    STX [RP1],R0 ; dungeon_quest.c:1578      STX [RP1],R0
.org 0x1D44
    LDI16 RP0,0xF213 ; dungeon_quest.c:1579      LDI16 RP0,0xF213
.org 0x1D48
    PUSH16 RP0 ; dungeon_quest.c:1580      PUSH16 RP0
.org 0x1D4A
    LDI16 RP0,0x0003 ; dungeon_quest.c:1581      LDI16 RP0,0x0003
.org 0x1D4E
    LDI R1,0x00 ; dungeon_quest.c:1582      LDI R1,0
.org 0x1D51
    POP16 RP1 ; dungeon_quest.c:1583      POP16 RP1
.org 0x1D53
    STX [RP1],R0 ; dungeon_quest.c:1584      STX [RP1],R0
.org 0x1D55
    LDI16 RP0,0x0000 ; dungeon_quest.c:1586      LDI16 RP0,0
.org 0x1D59
    LDI16 RP1,0x000A ; dungeon_quest.c:1588      LDI16 RP1,10
.org 0x1D5D
    ADD16 RP3,RP1 ; dungeon_quest.c:1589      ADD16 RP3,RP1
.org 0x1D5F
    RET ; dungeon_quest.c:1590      RET
.org 0x1D60
    LDI16 RP1,0x000A ; dungeon_quest.c:1594      LDI16 RP1,10
.org 0x1D64
    SUB16 RP3,RP1 ; dungeon_quest.c:1595      SUB16 RP3,RP1
.org 0x1D66
    LDI16 RP1,0xA000 ; dungeon_quest.c:1596      LDI16 RP1,0xA000
.org 0x1D6A
    CMP16 RP3,RP1 ; dungeon_quest.c:1597      CMP16 RP3,RP1
.org 0x1D6C
    BHS +3 ; dungeon_quest.c:1598      BHS +3
.org 0x1D6E
    JMP 0x494E ; dungeon_quest.c:1599      JMP __frame_fault
.org 0x1D71
    LD R0,[0x8F2A] ; dungeon_quest.c:1601      LD R0,[c_62656174]
.org 0x1D75
    LDI R1,0x00 ; dungeon_quest.c:1602      LDI R1,0
.org 0x1D78
    OR R0,R1 ; dungeon_quest.c:1603      OR R0,R1
.org 0x1D7A
    BNE +3 ; dungeon_quest.c:1604      BNE +3
.org 0x1D7C
    JMP 0x1D96 ; dungeon_quest.c:1605      JMP L_155
.org 0x1D7F
    LD R0,[0x8F2A] ; dungeon_quest.c:1606      LD R0,[c_62656174]
.org 0x1D83
    LDI R1,0x00 ; dungeon_quest.c:1607      LDI R1,0
.org 0x1D86
    DEC16 RP0 ; dungeon_quest.c:1608      DEC16 RP0
.org 0x1D88
    LDI R1,0x00 ; dungeon_quest.c:1609      LDI R1,0
.org 0x1D8B
    ST [0x8F2A],R0 ; dungeon_quest.c:1610      ST [c_62656174+0],R0
.org 0x1D8F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1611      LDI16 RP0,0
.org 0x1D93
    JMP 0x1E36 ; dungeon_quest.c:1612      JMP L_152
.org 0x1D96
    LDI16 RP0,0x000D ; dungeon_quest.c:1615      LDI16 RP0,0x000D
.org 0x1D9A
    LDI R1,0x00 ; dungeon_quest.c:1616      LDI R1,0
.org 0x1D9D
    ST [0x8F2A],R0 ; dungeon_quest.c:1617      ST [c_62656174+0],R0
.org 0x1DA1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1618      LDI16 RP0,0x0000
.org 0x1DA5
    LDI R1,0x00 ; dungeon_quest.c:1619      LDI R1,0
.org 0x1DA8
    PUSH16 RP0 ; dungeon_quest.c:1620      PUSH16 RP0
.org 0x1DAA
    LDI16 RP0,0x827C ; dungeon_quest.c:1621      LDI16 RP0,c_6D656C6F6479
.org 0x1DAE
    LD R2,[0x8F2B] ; dungeon_quest.c:1622      LD R2,[c_6D69]
.org 0x1DB2
    LDI R3,0x00 ; dungeon_quest.c:1623      LDI R3,0
.org 0x1DB5
    ADD16 RP0,RP1 ; dungeon_quest.c:1624      ADD16 RP0,RP1
.org 0x1DB7
    LDX R0,[RP0] ; dungeon_quest.c:1625      LDX R0,[RP0]
.org 0x1DB9
    LDI R1,0x00 ; dungeon_quest.c:1626      LDI R1,0
.org 0x1DBC
    LDI R1,0x00 ; dungeon_quest.c:1627      LDI R1,0
.org 0x1DBF
    PUSH16 RP0 ; dungeon_quest.c:1628      PUSH16 RP0
.org 0x1DC1
    CALL 0x1C63 ; dungeon_quest.c:1629      CALL c_736F756E64
.org 0x1DC4
    ADJSP +4 ; dungeon_quest.c:1630      ADJSP +4
.org 0x1DC6
    LD R0,[0x8F2B] ; dungeon_quest.c:1631      LD R0,[c_6D69]
.org 0x1DCA
    LDI R1,0x00 ; dungeon_quest.c:1632      LDI R1,0
.org 0x1DCD
    LDI16 RP1,0x0003 ; dungeon_quest.c:1633      LDI16 RP1,0x0003
.org 0x1DD1
    AND R0,R2 ; dungeon_quest.c:1634      AND R0,R2
.org 0x1DD3
    AND R1,R3 ; dungeon_quest.c:1635      AND R1,R3
.org 0x1DD5
    OR R0,R1 ; dungeon_quest.c:1636      OR R0,R1
.org 0x1DD7
    LDI16 RP0,0x0000 ; dungeon_quest.c:1637      LDI16 RP0,0
.org 0x1DDB
    BNE +2 ; dungeon_quest.c:1638      BNE +2
.org 0x1DDD
    INC16 RP0 ; dungeon_quest.c:1639      INC16 RP0
.org 0x1DDF
    OR R0,R1 ; dungeon_quest.c:1640      OR R0,R1
.org 0x1DE1
    BNE +3 ; dungeon_quest.c:1641      BNE +3
.org 0x1DE3
    JMP 0x1E17 ; dungeon_quest.c:1642      JMP L_158
.org 0x1DE6
    LDI16 RP0,0x0001 ; dungeon_quest.c:1643      LDI16 RP0,0x0001
.org 0x1DEA
    LDI R1,0x00 ; dungeon_quest.c:1644      LDI R1,0
.org 0x1DED
    PUSH16 RP0 ; dungeon_quest.c:1645      PUSH16 RP0
.org 0x1DEF
    LDI16 RP0,0x0001 ; dungeon_quest.c:1646      LDI16 RP0,0x0001
.org 0x1DF3
    PUSH16 RP0 ; dungeon_quest.c:1647      PUSH16 RP0
.org 0x1DF5
    LD R0,[0x8F2B] ; dungeon_quest.c:1648      LD R0,[c_6D69]
.org 0x1DF9
    LDI R1,0x00 ; dungeon_quest.c:1649      LDI R1,0
.org 0x1DFC
    SAR R1 ; dungeon_quest.c:1650      SAR R1
.org 0x1DFE
    RCR R0 ; dungeon_quest.c:1651      RCR R0
.org 0x1E00
    SAR R1 ; dungeon_quest.c:1652      SAR R1
.org 0x1E02
    RCR R0 ; dungeon_quest.c:1653      RCR R0
.org 0x1E04
    MOV16 RP1,RP0 ; dungeon_quest.c:1654      MOV16 RP1,RP0
.org 0x1E06
    POP16 RP0 ; dungeon_quest.c:1655      POP16 RP0
.org 0x1E08
    ADD16 RP0,RP1 ; dungeon_quest.c:1656      ADD16 RP0,RP1
.org 0x1E0A
    LDI R1,0x00 ; dungeon_quest.c:1657      LDI R1,0
.org 0x1E0D
    LDI R1,0x00 ; dungeon_quest.c:1658      LDI R1,0
.org 0x1E10
    PUSH16 RP0 ; dungeon_quest.c:1659      PUSH16 RP0
.org 0x1E12
    CALL 0x1C63 ; dungeon_quest.c:1660      CALL c_736F756E64
.org 0x1E15
    ADJSP +4 ; dungeon_quest.c:1661      ADJSP +4
.org 0x1E17
    LD R0,[0x8F2B] ; dungeon_quest.c:1663      LD R0,[c_6D69]
.org 0x1E1B
    LDI R1,0x00 ; dungeon_quest.c:1664      LDI R1,0
.org 0x1E1E
    INC16 RP0 ; dungeon_quest.c:1665      INC16 RP0
.org 0x1E20
    LDI16 RP1,0x000F ; dungeon_quest.c:1666      LDI16 RP1,0x000F
.org 0x1E24
    AND R0,R2 ; dungeon_quest.c:1667      AND R0,R2
.org 0x1E26
    AND R1,R3 ; dungeon_quest.c:1668      AND R1,R3
.org 0x1E28
    LDI R1,0x00 ; dungeon_quest.c:1669      LDI R1,0
.org 0x1E2B
    LDI R1,0x00 ; dungeon_quest.c:1670      LDI R1,0
.org 0x1E2E
    ST [0x8F2B],R0 ; dungeon_quest.c:1671      ST [c_6D69+0],R0
.org 0x1E32
    LDI16 RP0,0x0000 ; dungeon_quest.c:1673      LDI16 RP0,0
.org 0x1E36
    LDI16 RP1,0x000A ; dungeon_quest.c:1675      LDI16 RP1,10
.org 0x1E3A
    ADD16 RP3,RP1 ; dungeon_quest.c:1676      ADD16 RP3,RP1
.org 0x1E3C
    RET ; dungeon_quest.c:1677      RET
.org 0x1E3D
    LDI16 RP1,0x0008 ; dungeon_quest.c:1681      LDI16 RP1,8
.org 0x1E41
    SUB16 RP3,RP1 ; dungeon_quest.c:1682      SUB16 RP3,RP1
.org 0x1E43
    LDI16 RP1,0xA000 ; dungeon_quest.c:1683      LDI16 RP1,0xA000
.org 0x1E47
    CMP16 RP3,RP1 ; dungeon_quest.c:1684      CMP16 RP3,RP1
.org 0x1E49
    BHS +3 ; dungeon_quest.c:1685      BHS +3
.org 0x1E4B
    JMP 0x494E ; dungeon_quest.c:1686      JMP __frame_fault
.org 0x1E4E
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1687      LDS16 RP0,[SP+2]
.org 0x1E51
    STXI [RP3+0],R0 ; dungeon_quest.c:1688      STXI [RP3+0],R0
.org 0x1E54
    LDI16 RP0,0xF202 ; dungeon_quest.c:1690      LDI16 RP0,0xF202
.org 0x1E58
    PUSH16 RP0 ; dungeon_quest.c:1691      PUSH16 RP0
.org 0x1E5A
    LDXI R0,[RP3+0] ; dungeon_quest.c:1692      LDXI R0,[RP3+0]
.org 0x1E5D
    LDI R1,0x00 ; dungeon_quest.c:1693      LDI R1,0
.org 0x1E60
    LDI R1,0x00 ; dungeon_quest.c:1694      LDI R1,0
.org 0x1E63
    POP16 RP1 ; dungeon_quest.c:1695      POP16 RP1
.org 0x1E65
    STX [RP1],R0 ; dungeon_quest.c:1696      STX [RP1],R0
.org 0x1E67
    LDI16 RP0,0xF213 ; dungeon_quest.c:1697      LDI16 RP0,0xF213
.org 0x1E6B
    PUSH16 RP0 ; dungeon_quest.c:1698      PUSH16 RP0
.org 0x1E6D
    LDI16 RP0,0x0008 ; dungeon_quest.c:1699      LDI16 RP0,0x0008
.org 0x1E71
    LDI R1,0x00 ; dungeon_quest.c:1700      LDI R1,0
.org 0x1E74
    POP16 RP1 ; dungeon_quest.c:1701      POP16 RP1
.org 0x1E76
    STX [RP1],R0 ; dungeon_quest.c:1702      STX [RP1],R0
.org 0x1E78
    LDI16 RP0,0x0000 ; dungeon_quest.c:1704      LDI16 RP0,0
.org 0x1E7C
    LDI16 RP1,0x0008 ; dungeon_quest.c:1706      LDI16 RP1,8
.org 0x1E80
    ADD16 RP3,RP1 ; dungeon_quest.c:1707      ADD16 RP3,RP1
.org 0x1E82
    RET ; dungeon_quest.c:1708      RET
.org 0x1E83
    LDI16 RP1,0x000A ; dungeon_quest.c:1712      LDI16 RP1,10
.org 0x1E87
    SUB16 RP3,RP1 ; dungeon_quest.c:1713      SUB16 RP3,RP1
.org 0x1E89
    LDI16 RP1,0xA000 ; dungeon_quest.c:1714      LDI16 RP1,0xA000
.org 0x1E8D
    CMP16 RP3,RP1 ; dungeon_quest.c:1715      CMP16 RP3,RP1
.org 0x1E8F
    BHS +3 ; dungeon_quest.c:1716      BHS +3
.org 0x1E91
    JMP 0x494E ; dungeon_quest.c:1717      JMP __frame_fault
.org 0x1E94
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1718      LDS16 RP0,[SP+2]
.org 0x1E97
    STXI [RP3+0],R0 ; dungeon_quest.c:1719      STXI [RP3+0],R0
.org 0x1E9A
    LDI16 RP0,0x0002 ; dungeon_quest.c:1721      LDI16 RP0,0x0002
.org 0x1E9E
    LDI R1,0x00 ; dungeon_quest.c:1722      LDI R1,0
.org 0x1EA1
    PUSH16 RP0 ; dungeon_quest.c:1723      PUSH16 RP0
.org 0x1EA3
    CALL 0x1E3D ; dungeon_quest.c:1724      CALL c_6B696C6C5F766F696365
.org 0x1EA6
    ADJSP +2 ; dungeon_quest.c:1725      ADJSP +2
.org 0x1EA8
    LDI16 RP0,0x0002 ; dungeon_quest.c:1726      LDI16 RP0,0x0002
.org 0x1EAC
    LDI R1,0x00 ; dungeon_quest.c:1727      LDI R1,0
.org 0x1EAF
    PUSH16 RP0 ; dungeon_quest.c:1728      PUSH16 RP0
.org 0x1EB1
    LDXI R0,[RP3+0] ; dungeon_quest.c:1729      LDXI R0,[RP3+0]
.org 0x1EB4
    LDI R1,0x00 ; dungeon_quest.c:1730      LDI R1,0
.org 0x1EB7
    LDI R1,0x00 ; dungeon_quest.c:1731      LDI R1,0
.org 0x1EBA
    PUSH16 RP0 ; dungeon_quest.c:1732      PUSH16 RP0
.org 0x1EBC
    CALL 0x1C63 ; dungeon_quest.c:1733      CALL c_736F756E64
.org 0x1EBF
    ADJSP +4 ; dungeon_quest.c:1734      ADJSP +4
.org 0x1EC1
    LDI16 RP0,0x0006 ; dungeon_quest.c:1735      LDI16 RP0,0x0006
.org 0x1EC5
    LDI R1,0x00 ; dungeon_quest.c:1736      LDI R1,0
.org 0x1EC8
    ST [0x8F5A],R0 ; dungeon_quest.c:1737      ST [c_66785F6C656674+0],R0
.org 0x1ECC
    LDI16 RP0,0x0000 ; dungeon_quest.c:1739      LDI16 RP0,0
.org 0x1ED0
    LDI16 RP1,0x000A ; dungeon_quest.c:1741      LDI16 RP1,10
.org 0x1ED4
    ADD16 RP3,RP1 ; dungeon_quest.c:1742      ADD16 RP3,RP1
.org 0x1ED6
    RET ; dungeon_quest.c:1743      RET
.org 0x1ED7
    LDI16 RP1,0x000A ; dungeon_quest.c:1747      LDI16 RP1,10
.org 0x1EDB
    SUB16 RP3,RP1 ; dungeon_quest.c:1748      SUB16 RP3,RP1
.org 0x1EDD
    LDI16 RP1,0xA000 ; dungeon_quest.c:1749      LDI16 RP1,0xA000
.org 0x1EE1
    CMP16 RP3,RP1 ; dungeon_quest.c:1750      CMP16 RP3,RP1
.org 0x1EE3
    BHS +3 ; dungeon_quest.c:1751      BHS +3
.org 0x1EE5
    JMP 0x494E ; dungeon_quest.c:1752      JMP __frame_fault
.org 0x1EE8
    LD R0,[0x8F65] ; dungeon_quest.c:1756      LD R0,[c_73686F745F6C656674]
.org 0x1EEC
    LDI R1,0x00 ; dungeon_quest.c:1757      LDI R1,0
.org 0x1EEF
    OR R0,R1 ; dungeon_quest.c:1758      OR R0,R1
.org 0x1EF1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1759      LDI16 RP0,0
.org 0x1EF5
    BNE +2 ; dungeon_quest.c:1760      BNE +2
.org 0x1EF7
    INC16 RP0 ; dungeon_quest.c:1761      INC16 RP0
.org 0x1EF9
    OR R0,R1 ; dungeon_quest.c:1762      OR R0,R1
.org 0x1EFB
    BNE +3 ; dungeon_quest.c:1763      BNE +3
.org 0x1EFD
    JMP 0x1F07 ; dungeon_quest.c:1764      JMP L_170
.org 0x1F00
    LDI16 RP0,0x0000 ; dungeon_quest.c:1765      LDI16 RP0,0
.org 0x1F04
    JMP 0x2014 ; dungeon_quest.c:1766      JMP L_166
.org 0x1F07
    LDI16 RP0,0x0006 ; dungeon_quest.c:1769      LDI16 RP0,0x0006
.org 0x1F0B
    LD R2,[0x8F65] ; dungeon_quest.c:1770      LD R2,[c_73686F745F6C656674]
.org 0x1F0F
    LDI R3,0x00 ; dungeon_quest.c:1771      LDI R3,0
.org 0x1F12
    SUB16 RP0,RP1 ; dungeon_quest.c:1772      SUB16 RP0,RP1
.org 0x1F14
    LDI16 RP1,0x0003 ; dungeon_quest.c:1773      LDI16 RP1,0x0003
.org 0x1F18
    CALL 0x4951 ; dungeon_quest.c:1774      CALL __mul
.org 0x1F1B
    LDI R1,0x00 ; dungeon_quest.c:1775      LDI R1,0
.org 0x1F1E
    LDI R1,0x00 ; dungeon_quest.c:1776      LDI R1,0
.org 0x1F21
    STXI [RP3+0],R0 ; dungeon_quest.c:1777      STXI [RP3+0],R0
.org 0x1F24
    LDI16 RP0,0xF202 ; dungeon_quest.c:1779      LDI16 RP0,0xF202
.org 0x1F28
    PUSH16 RP0 ; dungeon_quest.c:1780      PUSH16 RP0
.org 0x1F2A
    LDI16 RP0,0x0006 ; dungeon_quest.c:1781      LDI16 RP0,0x0006
.org 0x1F2E
    LDI R1,0x00 ; dungeon_quest.c:1782      LDI R1,0
.org 0x1F31
    POP16 RP1 ; dungeon_quest.c:1783      POP16 RP1
.org 0x1F33
    STX [RP1],R0 ; dungeon_quest.c:1784      STX [RP1],R0
.org 0x1F35
    LDI16 RP0,0xF210 ; dungeon_quest.c:1786      LDI16 RP0,0xF210
.org 0x1F39
    PUSH16 RP0 ; dungeon_quest.c:1787      PUSH16 RP0
.org 0x1F3B
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1788      LDI16 RP0,c_73686F745F7069746368
.org 0x1F3F
    LDXI R2,[RP3+0] ; dungeon_quest.c:1789      LDXI R2,[RP3+0]
.org 0x1F42
    LDI R3,0x00 ; dungeon_quest.c:1790      LDI R3,0
.org 0x1F45
    ADD16 RP0,RP1 ; dungeon_quest.c:1791      ADD16 RP0,RP1
.org 0x1F47
    LDX R0,[RP0] ; dungeon_quest.c:1792      LDX R0,[RP0]
.org 0x1F49
    LDI R1,0x00 ; dungeon_quest.c:1793      LDI R1,0
.org 0x1F4C
    LDI R1,0x00 ; dungeon_quest.c:1794      LDI R1,0
.org 0x1F4F
    POP16 RP1 ; dungeon_quest.c:1795      POP16 RP1
.org 0x1F51
    STX [RP1],R0 ; dungeon_quest.c:1796      STX [RP1],R0
.org 0x1F53
    LDI16 RP0,0xF211 ; dungeon_quest.c:1798      LDI16 RP0,0xF211
.org 0x1F57
    PUSH16 RP0 ; dungeon_quest.c:1799      PUSH16 RP0
.org 0x1F59
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1800      LDI16 RP0,c_73686F745F7069746368
.org 0x1F5D
    PUSH16 RP0 ; dungeon_quest.c:1801      PUSH16 RP0
.org 0x1F5F
    LDXI R0,[RP3+0] ; dungeon_quest.c:1802      LDXI R0,[RP3+0]
.org 0x1F62
    LDI R1,0x00 ; dungeon_quest.c:1803      LDI R1,0
.org 0x1F65
    INC16 RP0 ; dungeon_quest.c:1804      INC16 RP0
.org 0x1F67
    MOV16 RP1,RP0 ; dungeon_quest.c:1805      MOV16 RP1,RP0
.org 0x1F69
    POP16 RP0 ; dungeon_quest.c:1806      POP16 RP0
.org 0x1F6B
    ADD16 RP0,RP1 ; dungeon_quest.c:1807      ADD16 RP0,RP1
.org 0x1F6D
    LDX R0,[RP0] ; dungeon_quest.c:1808      LDX R0,[RP0]
.org 0x1F6F
    LDI R1,0x00 ; dungeon_quest.c:1809      LDI R1,0
.org 0x1F72
    LDI R1,0x00 ; dungeon_quest.c:1810      LDI R1,0
.org 0x1F75
    POP16 RP1 ; dungeon_quest.c:1811      POP16 RP1
.org 0x1F77
    STX [RP1],R0 ; dungeon_quest.c:1812      STX [RP1],R0
.org 0x1F79
    LDI16 RP0,0xF212 ; dungeon_quest.c:1814      LDI16 RP0,0xF212
.org 0x1F7D
    PUSH16 RP0 ; dungeon_quest.c:1815      PUSH16 RP0
.org 0x1F7F
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1816      LDI16 RP0,c_73686F745F7069746368
.org 0x1F83
    PUSH16 RP0 ; dungeon_quest.c:1817      PUSH16 RP0
.org 0x1F85
    LDXI R0,[RP3+0] ; dungeon_quest.c:1818      LDXI R0,[RP3+0]
.org 0x1F88
    LDI R1,0x00 ; dungeon_quest.c:1819      LDI R1,0
.org 0x1F8B
    INC16 RP0 ; dungeon_quest.c:1820      INC16 RP0
.org 0x1F8D
    INC16 RP0 ; dungeon_quest.c:1821      INC16 RP0
.org 0x1F8F
    MOV16 RP1,RP0 ; dungeon_quest.c:1822      MOV16 RP1,RP0
.org 0x1F91
    POP16 RP0 ; dungeon_quest.c:1823      POP16 RP0
.org 0x1F93
    ADD16 RP0,RP1 ; dungeon_quest.c:1824      ADD16 RP0,RP1
.org 0x1F95
    LDX R0,[RP0] ; dungeon_quest.c:1825      LDX R0,[RP0]
.org 0x1F97
    LDI R1,0x00 ; dungeon_quest.c:1826      LDI R1,0
.org 0x1F9A
    LDI R1,0x00 ; dungeon_quest.c:1827      LDI R1,0
.org 0x1F9D
    POP16 RP1 ; dungeon_quest.c:1828      POP16 RP1
.org 0x1F9F
    STX [RP1],R0 ; dungeon_quest.c:1829      STX [RP1],R0
.org 0x1FA1
    LDI16 RP0,0xF215 ; dungeon_quest.c:1831      LDI16 RP0,0xF215
.org 0x1FA5
    PUSH16 RP0 ; dungeon_quest.c:1832      PUSH16 RP0
.org 0x1FA7
    LD R0,[0x8F65] ; dungeon_quest.c:1833      LD R0,[c_73686F745F6C656674]
.org 0x1FAB
    LDI R1,0x00 ; dungeon_quest.c:1834      LDI R1,0
.org 0x1FAE
    LDI16 RP1,0x0019 ; dungeon_quest.c:1835      LDI16 RP1,0x0019
.org 0x1FB2
    CALL 0x4951 ; dungeon_quest.c:1836      CALL __mul
.org 0x1FB5
    LDI R1,0x00 ; dungeon_quest.c:1837      LDI R1,0
.org 0x1FB8
    LDI R1,0x00 ; dungeon_quest.c:1838      LDI R1,0
.org 0x1FBB
    POP16 RP1 ; dungeon_quest.c:1839      POP16 RP1
.org 0x1FBD
    STX [RP1],R0 ; dungeon_quest.c:1840      STX [RP1],R0
.org 0x1FBF
    LDI16 RP0,0xF218 ; dungeon_quest.c:1842      LDI16 RP0,0xF218
.org 0x1FC3
    PUSH16 RP0 ; dungeon_quest.c:1843      PUSH16 RP0
.org 0x1FC5
    LD R0,[0x8F65] ; dungeon_quest.c:1844      LD R0,[c_73686F745F6C656674]
.org 0x1FC9
    LDI R1,0x00 ; dungeon_quest.c:1845      LDI R1,0
.org 0x1FCC
    LDI16 RP1,0x0018 ; dungeon_quest.c:1846      LDI16 RP1,0x0018
.org 0x1FD0
    CALL 0x4951 ; dungeon_quest.c:1847      CALL __mul
.org 0x1FD3
    LDI R1,0x00 ; dungeon_quest.c:1848      LDI R1,0
.org 0x1FD6
    LDI R1,0x00 ; dungeon_quest.c:1849      LDI R1,0
.org 0x1FD9
    POP16 RP1 ; dungeon_quest.c:1850      POP16 RP1
.org 0x1FDB
    STX [RP1],R0 ; dungeon_quest.c:1851      STX [RP1],R0
.org 0x1FDD
    LD R0,[0x8F65] ; dungeon_quest.c:1853      LD R0,[c_73686F745F6C656674]
.org 0x1FE1
    LDI R1,0x00 ; dungeon_quest.c:1854      LDI R1,0
.org 0x1FE4
    LDI16 RP1,0x0006 ; dungeon_quest.c:1855      LDI16 RP1,0x0006
.org 0x1FE8
    CMP16 RP0,RP1 ; dungeon_quest.c:1856      CMP16 RP0,RP1
.org 0x1FEA
    BEQ +3 ; dungeon_quest.c:1857      BEQ +3
.org 0x1FEC
    JMP 0x2000 ; dungeon_quest.c:1858      JMP L_172
.org 0x1FEF
    LDI16 RP0,0xF213 ; dungeon_quest.c:1859      LDI16 RP0,0xF213
.org 0x1FF3
    PUSH16 RP0 ; dungeon_quest.c:1860      PUSH16 RP0
.org 0x1FF5
    LDI16 RP0,0x0003 ; dungeon_quest.c:1861      LDI16 RP0,0x0003
.org 0x1FF9
    LDI R1,0x00 ; dungeon_quest.c:1862      LDI R1,0
.org 0x1FFC
    POP16 RP1 ; dungeon_quest.c:1863      POP16 RP1
.org 0x1FFE
    STX [RP1],R0 ; dungeon_quest.c:1864      STX [RP1],R0
.org 0x2000
    LD R0,[0x8F65] ; dungeon_quest.c:1867      LD R0,[c_73686F745F6C656674]
.org 0x2004
    LDI R1,0x00 ; dungeon_quest.c:1868      LDI R1,0
.org 0x2007
    DEC16 RP0 ; dungeon_quest.c:1869      DEC16 RP0
.org 0x2009
    LDI R1,0x00 ; dungeon_quest.c:1870      LDI R1,0
.org 0x200C
    ST [0x8F65],R0 ; dungeon_quest.c:1871      ST [c_73686F745F6C656674+0],R0
.org 0x2010
    LDI16 RP0,0x0000 ; dungeon_quest.c:1873      LDI16 RP0,0
.org 0x2014
    LDI16 RP1,0x000A ; dungeon_quest.c:1875      LDI16 RP1,10
.org 0x2018
    ADD16 RP3,RP1 ; dungeon_quest.c:1876      ADD16 RP3,RP1
.org 0x201A
    RET ; dungeon_quest.c:1877      RET
.org 0x201B
    LDI16 RP1,0x0008 ; dungeon_quest.c:1881      LDI16 RP1,8
.org 0x201F
    SUB16 RP3,RP1 ; dungeon_quest.c:1882      SUB16 RP3,RP1
.org 0x2021
    LDI16 RP1,0xA000 ; dungeon_quest.c:1883      LDI16 RP1,0xA000
.org 0x2025
    CMP16 RP3,RP1 ; dungeon_quest.c:1884      CMP16 RP3,RP1
.org 0x2027
    BHS +3 ; dungeon_quest.c:1885      BHS +3
.org 0x2029
    JMP 0x494E ; dungeon_quest.c:1886      JMP __frame_fault
.org 0x202C
    LDI16 RP0,0x0006 ; dungeon_quest.c:1888      LDI16 RP0,0x0006
.org 0x2030
    LDI R1,0x00 ; dungeon_quest.c:1889      LDI R1,0
.org 0x2033
    PUSH16 RP0 ; dungeon_quest.c:1890      PUSH16 RP0
.org 0x2035
    CALL 0x1E3D ; dungeon_quest.c:1891      CALL c_6B696C6C5F766F696365
.org 0x2038
    ADJSP +2 ; dungeon_quest.c:1892      ADJSP +2
.org 0x203A
    LDI16 RP0,0x0006 ; dungeon_quest.c:1893      LDI16 RP0,0x0006
.org 0x203E
    LDI R1,0x00 ; dungeon_quest.c:1894      LDI R1,0
.org 0x2041
    ST [0x8F65],R0 ; dungeon_quest.c:1895      ST [c_73686F745F6C656674+0],R0
.org 0x2045
    CALL 0x1ED7 ; dungeon_quest.c:1896      CALL c_73686F745F757064617465
.org 0x2048
    LDI16 RP0,0x0000 ; dungeon_quest.c:1898      LDI16 RP0,0
.org 0x204C
    LDI16 RP1,0x0008 ; dungeon_quest.c:1900      LDI16 RP1,8
.org 0x2050
    ADD16 RP3,RP1 ; dungeon_quest.c:1901      ADD16 RP3,RP1
.org 0x2052
    RET ; dungeon_quest.c:1902      RET
.org 0x2053
    LDI16 RP1,0x0008 ; dungeon_quest.c:1906      LDI16 RP1,8
.org 0x2057
    SUB16 RP3,RP1 ; dungeon_quest.c:1907      SUB16 RP3,RP1
.org 0x2059
    LDI16 RP1,0xA000 ; dungeon_quest.c:1908      LDI16 RP1,0xA000
.org 0x205D
    CMP16 RP3,RP1 ; dungeon_quest.c:1909      CMP16 RP3,RP1
.org 0x205F
    BHS +3 ; dungeon_quest.c:1910      BHS +3
.org 0x2061
    JMP 0x494E ; dungeon_quest.c:1911      JMP __frame_fault
.org 0x2064
    LDI16 RP0,0x0000 ; dungeon_quest.c:1914      LDI16 RP0,0x0000
.org 0x2068
    LDI R1,0x00 ; dungeon_quest.c:1915      LDI R1,0
.org 0x206B
    STXI [RP3+0],R0 ; dungeon_quest.c:1916      STXI [RP3+0],R0
.org 0x206E
    LDXI R0,[RP3+0] ; dungeon_quest.c:1918      LDXI R0,[RP3+0]
.org 0x2071
    LDI R1,0x00 ; dungeon_quest.c:1919      LDI R1,0
.org 0x2074
    LDI16 RP1,0x0008 ; dungeon_quest.c:1920      LDI16 RP1,0x0008
.org 0x2078
    CMP16 RP0,RP1 ; dungeon_quest.c:1921      CMP16 RP0,RP1
.org 0x207A
    BLT +3 ; dungeon_quest.c:1922      BLT +3
.org 0x207C
    JMP 0x20A0 ; dungeon_quest.c:1923      JMP L_184
.org 0x207F
    LDXI R0,[RP3+0] ; dungeon_quest.c:1924      LDXI R0,[RP3+0]
.org 0x2082
    LDI R1,0x00 ; dungeon_quest.c:1925      LDI R1,0
.org 0x2085
    LDI R1,0x00 ; dungeon_quest.c:1926      LDI R1,0
.org 0x2088
    PUSH16 RP0 ; dungeon_quest.c:1927      PUSH16 RP0
.org 0x208A
    CALL 0x1E3D ; dungeon_quest.c:1928      CALL c_6B696C6C5F766F696365
.org 0x208D
    ADJSP +2 ; dungeon_quest.c:1929      ADJSP +2
.org 0x208F
    LDXI R0,[RP3+0] ; dungeon_quest.c:1931      LDXI R0,[RP3+0]
.org 0x2092
    LDI R1,0x00 ; dungeon_quest.c:1932      LDI R1,0
.org 0x2095
    INC16 RP0 ; dungeon_quest.c:1933      INC16 RP0
.org 0x2097
    LDI R1,0x00 ; dungeon_quest.c:1934      LDI R1,0
.org 0x209A
    STXI [RP3+0],R0 ; dungeon_quest.c:1935      STXI [RP3+0],R0
.org 0x209D
    JMP 0x206E ; dungeon_quest.c:1936      JMP L_182
.org 0x20A0
    LDI16 RP0,0x0000 ; dungeon_quest.c:1939      LDI16 RP0,0x0000
.org 0x20A4
    LDI R1,0x00 ; dungeon_quest.c:1940      LDI R1,0
.org 0x20A7
    ST [0x8F5A],R0 ; dungeon_quest.c:1941      ST [c_66785F6C656674+0],R0
.org 0x20AB
    LDI16 RP0,0x0000 ; dungeon_quest.c:1942      LDI16 RP0,0x0000
.org 0x20AF
    LDI R1,0x00 ; dungeon_quest.c:1943      LDI R1,0
.org 0x20B2
    ST [0x8F65],R0 ; dungeon_quest.c:1944      ST [c_73686F745F6C656674+0],R0
.org 0x20B6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1945      LDI16 RP0,0x0000
.org 0x20BA
    LDI R1,0x00 ; dungeon_quest.c:1946      LDI R1,0
.org 0x20BD
    ST [0x8F66],R0 ; dungeon_quest.c:1947      ST [c_66616E666172655F73746570+0],R0
.org 0x20C1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1948      LDI16 RP0,0x0000
.org 0x20C5
    LDI R1,0x00 ; dungeon_quest.c:1949      LDI R1,0
.org 0x20C8
    ST [0x8F67],R0 ; dungeon_quest.c:1950      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x20CC
    LDI16 RP0,0x0000 ; dungeon_quest.c:1951      LDI16 RP0,0x0000
.org 0x20D0
    LDI R1,0x00 ; dungeon_quest.c:1952      LDI R1,0
.org 0x20D3
    ST [0x8F2A],R0 ; dungeon_quest.c:1953      ST [c_62656174+0],R0
.org 0x20D7
    LDI16 RP0,0x0000 ; dungeon_quest.c:1954      LDI16 RP0,0x0000
.org 0x20DB
    LDI R1,0x00 ; dungeon_quest.c:1955      LDI R1,0
.org 0x20DE
    ST [0x8F2B],R0 ; dungeon_quest.c:1956      ST [c_6D69+0],R0
.org 0x20E2
    LDI16 RP0,0x0000 ; dungeon_quest.c:1957      LDI16 RP0,0x0000
.org 0x20E6
    LDI R1,0x00 ; dungeon_quest.c:1958      LDI R1,0
.org 0x20E9
    ST [0x8F5B],R0 ; dungeon_quest.c:1959      ST [c_7468656D655F73746570+0],R0
.org 0x20ED
    LDI16 RP0,0x0000 ; dungeon_quest.c:1960      LDI16 RP0,0x0000
.org 0x20F1
    LDI R1,0x00 ; dungeon_quest.c:1961      LDI R1,0
.org 0x20F4
    ST [0x8F5C],R0 ; dungeon_quest.c:1962      ST [c_7468656D655F636C6F636B+0],R0
.org 0x20F8
    LDI16 RP0,0x0000 ; dungeon_quest.c:1964      LDI16 RP0,0
.org 0x20FC
    LDI16 RP1,0x0008 ; dungeon_quest.c:1966      LDI16 RP1,8
.org 0x2100
    ADD16 RP3,RP1 ; dungeon_quest.c:1967      ADD16 RP3,RP1
.org 0x2102
    RET ; dungeon_quest.c:1968      RET
.org 0x2103
    LDI16 RP1,0x000A ; dungeon_quest.c:1972      LDI16 RP1,10
.org 0x2107
    SUB16 RP3,RP1 ; dungeon_quest.c:1973      SUB16 RP3,RP1
.org 0x2109
    LDI16 RP1,0xA000 ; dungeon_quest.c:1974      LDI16 RP1,0xA000
.org 0x210D
    CMP16 RP3,RP1 ; dungeon_quest.c:1975      CMP16 RP3,RP1
.org 0x210F
    BHS +3 ; dungeon_quest.c:1976      BHS +3
.org 0x2111
    JMP 0x494E ; dungeon_quest.c:1977      JMP __frame_fault
.org 0x2114
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1978      LDS16 RP0,[SP+4]
.org 0x2117
    STXI [RP3+0],R0 ; dungeon_quest.c:1979      STXI [RP3+0],R0
.org 0x211A
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1980      LDS16 RP0,[SP+2]
.org 0x211D
    STXI [RP3+1],R0 ; dungeon_quest.c:1981      STXI [RP3+1],R0
.org 0x2120
    LDXI R0,[RP3+1] ; dungeon_quest.c:1984      LDXI R0,[RP3+1]
.org 0x2123
    LDI R1,0x00 ; dungeon_quest.c:1985      LDI R1,0
.org 0x2126
    OR R0,R1 ; dungeon_quest.c:1986      OR R0,R1
.org 0x2128
    LDI16 RP0,0x0000 ; dungeon_quest.c:1987      LDI16 RP0,0
.org 0x212C
    BNE +2 ; dungeon_quest.c:1988      BNE +2
.org 0x212E
    INC16 RP0 ; dungeon_quest.c:1989      INC16 RP0
.org 0x2130
    OR R0,R1 ; dungeon_quest.c:1990      OR R0,R1
.org 0x2132
    BNE +3 ; dungeon_quest.c:1991      BNE +3
.org 0x2134
    JMP 0x214E ; dungeon_quest.c:1992      JMP L_189
.org 0x2137
    LDXI R0,[RP3+0] ; dungeon_quest.c:1993      LDXI R0,[RP3+0]
.org 0x213A
    LDI R1,0x00 ; dungeon_quest.c:1994      LDI R1,0
.org 0x213D
    LDI R1,0x00 ; dungeon_quest.c:1995      LDI R1,0
.org 0x2140
    PUSH16 RP0 ; dungeon_quest.c:1996      PUSH16 RP0
.org 0x2142
    CALL 0x1E3D ; dungeon_quest.c:1997      CALL c_6B696C6C5F766F696365
.org 0x2145
    ADJSP +2 ; dungeon_quest.c:1998      ADJSP +2
.org 0x2147
    LDI16 RP0,0x0000 ; dungeon_quest.c:1999      LDI16 RP0,0
.org 0x214B
    JMP 0x21E9 ; dungeon_quest.c:2000      JMP L_185
.org 0x214E
    LDXI R0,[RP3+1] ; dungeon_quest.c:2003      LDXI R0,[RP3+1]
.org 0x2151
    LDI R1,0x00 ; dungeon_quest.c:2004      LDI R1,0
.org 0x2154
    LDI16 RP1,0x0003 ; dungeon_quest.c:2005      LDI16 RP1,0x0003
.org 0x2158
    CALL 0x4951 ; dungeon_quest.c:2006      CALL __mul
.org 0x215B
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2007      STXI16 [RP3+2],RP0
.org 0x215E
    LDI16 RP0,0xF202 ; dungeon_quest.c:2008      LDI16 RP0,0xF202
.org 0x2162
    PUSH16 RP0 ; dungeon_quest.c:2009      PUSH16 RP0
.org 0x2164
    LDXI R0,[RP3+0] ; dungeon_quest.c:2010      LDXI R0,[RP3+0]
.org 0x2167
    LDI R1,0x00 ; dungeon_quest.c:2011      LDI R1,0
.org 0x216A
    LDI R1,0x00 ; dungeon_quest.c:2012      LDI R1,0
.org 0x216D
    POP16 RP1 ; dungeon_quest.c:2013      POP16 RP1
.org 0x216F
    STX [RP1],R0 ; dungeon_quest.c:2014      STX [RP1],R0
.org 0x2171
    LDI16 RP0,0xF210 ; dungeon_quest.c:2015      LDI16 RP0,0xF210
.org 0x2175
    PUSH16 RP0 ; dungeon_quest.c:2016      PUSH16 RP0
.org 0x2177
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2017      LDI16 RP0,c_7468656D655F7069746368
.org 0x217B
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2018      LDXI16 RP1,[RP3+2]
.org 0x217E
    ADD16 RP0,RP1 ; dungeon_quest.c:2019      ADD16 RP0,RP1
.org 0x2180
    LDX R0,[RP0] ; dungeon_quest.c:2020      LDX R0,[RP0]
.org 0x2182
    LDI R1,0x00 ; dungeon_quest.c:2021      LDI R1,0
.org 0x2185
    LDI R1,0x00 ; dungeon_quest.c:2022      LDI R1,0
.org 0x2188
    POP16 RP1 ; dungeon_quest.c:2023      POP16 RP1
.org 0x218A
    STX [RP1],R0 ; dungeon_quest.c:2024      STX [RP1],R0
.org 0x218C
    LDI16 RP0,0xF211 ; dungeon_quest.c:2025      LDI16 RP0,0xF211
.org 0x2190
    PUSH16 RP0 ; dungeon_quest.c:2026      PUSH16 RP0
.org 0x2192
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2027      LDI16 RP0,c_7468656D655F7069746368
.org 0x2196
    PUSH16 RP0 ; dungeon_quest.c:2028      PUSH16 RP0
.org 0x2198
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2029      LDXI16 RP0,[RP3+2]
.org 0x219B
    INC16 RP0 ; dungeon_quest.c:2030      INC16 RP0
.org 0x219D
    MOV16 RP1,RP0 ; dungeon_quest.c:2031      MOV16 RP1,RP0
.org 0x219F
    POP16 RP0 ; dungeon_quest.c:2032      POP16 RP0
.org 0x21A1
    ADD16 RP0,RP1 ; dungeon_quest.c:2033      ADD16 RP0,RP1
.org 0x21A3
    LDX R0,[RP0] ; dungeon_quest.c:2034      LDX R0,[RP0]
.org 0x21A5
    LDI R1,0x00 ; dungeon_quest.c:2035      LDI R1,0
.org 0x21A8
    LDI R1,0x00 ; dungeon_quest.c:2036      LDI R1,0
.org 0x21AB
    POP16 RP1 ; dungeon_quest.c:2037      POP16 RP1
.org 0x21AD
    STX [RP1],R0 ; dungeon_quest.c:2038      STX [RP1],R0
.org 0x21AF
    LDI16 RP0,0xF212 ; dungeon_quest.c:2039      LDI16 RP0,0xF212
.org 0x21B3
    PUSH16 RP0 ; dungeon_quest.c:2040      PUSH16 RP0
.org 0x21B5
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2041      LDI16 RP0,c_7468656D655F7069746368
.org 0x21B9
    PUSH16 RP0 ; dungeon_quest.c:2042      PUSH16 RP0
.org 0x21BB
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2043      LDXI16 RP0,[RP3+2]
.org 0x21BE
    INC16 RP0 ; dungeon_quest.c:2044      INC16 RP0
.org 0x21C0
    INC16 RP0 ; dungeon_quest.c:2045      INC16 RP0
.org 0x21C2
    MOV16 RP1,RP0 ; dungeon_quest.c:2046      MOV16 RP1,RP0
.org 0x21C4
    POP16 RP0 ; dungeon_quest.c:2047      POP16 RP0
.org 0x21C6
    ADD16 RP0,RP1 ; dungeon_quest.c:2048      ADD16 RP0,RP1
.org 0x21C8
    LDX R0,[RP0] ; dungeon_quest.c:2049      LDX R0,[RP0]
.org 0x21CA
    LDI R1,0x00 ; dungeon_quest.c:2050      LDI R1,0
.org 0x21CD
    LDI R1,0x00 ; dungeon_quest.c:2051      LDI R1,0
.org 0x21D0
    POP16 RP1 ; dungeon_quest.c:2052      POP16 RP1
.org 0x21D2
    STX [RP1],R0 ; dungeon_quest.c:2053      STX [RP1],R0
.org 0x21D4
    LDI16 RP0,0xF213 ; dungeon_quest.c:2054      LDI16 RP0,0xF213
.org 0x21D8
    PUSH16 RP0 ; dungeon_quest.c:2055      PUSH16 RP0
.org 0x21DA
    LDI16 RP0,0x0003 ; dungeon_quest.c:2056      LDI16 RP0,0x0003
.org 0x21DE
    LDI R1,0x00 ; dungeon_quest.c:2057      LDI R1,0
.org 0x21E1
    POP16 RP1 ; dungeon_quest.c:2058      POP16 RP1
.org 0x21E3
    STX [RP1],R0 ; dungeon_quest.c:2059      STX [RP1],R0
.org 0x21E5
    LDI16 RP0,0x0000 ; dungeon_quest.c:2061      LDI16 RP0,0
.org 0x21E9
    LDI16 RP1,0x000A ; dungeon_quest.c:2063      LDI16 RP1,10
.org 0x21ED
    ADD16 RP3,RP1 ; dungeon_quest.c:2064      ADD16 RP3,RP1
.org 0x21EF
    RET ; dungeon_quest.c:2065      RET
.org 0x21F0
    LDI16 RP1,0x000A ; dungeon_quest.c:2069      LDI16 RP1,10
.org 0x21F4
    SUB16 RP3,RP1 ; dungeon_quest.c:2070      SUB16 RP3,RP1
.org 0x21F6
    LDI16 RP1,0xA000 ; dungeon_quest.c:2071      LDI16 RP1,0xA000
.org 0x21FA
    CMP16 RP3,RP1 ; dungeon_quest.c:2072      CMP16 RP3,RP1
.org 0x21FC
    BHS +3 ; dungeon_quest.c:2073      BHS +3
.org 0x21FE
    JMP 0x494E ; dungeon_quest.c:2074      JMP __frame_fault
.org 0x2201
    LD R0,[0x8F5C] ; dungeon_quest.c:2076      LD R0,[c_7468656D655F636C6F636B]
.org 0x2205
    LDI R1,0x00 ; dungeon_quest.c:2077      LDI R1,0
.org 0x2208
    OR R0,R1 ; dungeon_quest.c:2078      OR R0,R1
.org 0x220A
    BNE +3 ; dungeon_quest.c:2079      BNE +3
.org 0x220C
    JMP 0x2226 ; dungeon_quest.c:2080      JMP L_195
.org 0x220F
    LD R0,[0x8F5C] ; dungeon_quest.c:2081      LD R0,[c_7468656D655F636C6F636B]
.org 0x2213
    LDI R1,0x00 ; dungeon_quest.c:2082      LDI R1,0
.org 0x2216
    DEC16 RP0 ; dungeon_quest.c:2083      DEC16 RP0
.org 0x2218
    LDI R1,0x00 ; dungeon_quest.c:2084      LDI R1,0
.org 0x221B
    ST [0x8F5C],R0 ; dungeon_quest.c:2085      ST [c_7468656D655F636C6F636B+0],R0
.org 0x221F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2086      LDI16 RP0,0
.org 0x2223
    JMP 0x2359 ; dungeon_quest.c:2087      JMP L_192
.org 0x2226
    LDI16 RP0,0x000E ; dungeon_quest.c:2090      LDI16 RP0,0x000E
.org 0x222A
    LDI R1,0x00 ; dungeon_quest.c:2091      LDI R1,0
.org 0x222D
    ST [0x8F5C],R0 ; dungeon_quest.c:2092      ST [c_7468656D655F636C6F636B+0],R0
.org 0x2231
    LDI16 RP0,0x0000 ; dungeon_quest.c:2093      LDI16 RP0,0x0000
.org 0x2235
    LDI R1,0x00 ; dungeon_quest.c:2094      LDI R1,0
.org 0x2238
    PUSH16 RP0 ; dungeon_quest.c:2095      PUSH16 RP0
.org 0x223A
    LDI16 RP0,0x9010 ; dungeon_quest.c:2096      LDI16 RP0,c_7468656D655F73636F7265
.org 0x223E
    LD R2,[0x8F5B] ; dungeon_quest.c:2097      LD R2,[c_7468656D655F73746570]
.org 0x2242
    LDI R3,0x00 ; dungeon_quest.c:2098      LDI R3,0
.org 0x2245
    ADD16 RP0,RP1 ; dungeon_quest.c:2099      ADD16 RP0,RP1
.org 0x2247
    LDX R0,[RP0] ; dungeon_quest.c:2100      LDX R0,[RP0]
.org 0x2249
    LDI R1,0x00 ; dungeon_quest.c:2101      LDI R1,0
.org 0x224C
    LDI R1,0x00 ; dungeon_quest.c:2102      LDI R1,0
.org 0x224F
    PUSH16 RP0 ; dungeon_quest.c:2103      PUSH16 RP0
.org 0x2251
    CALL 0x2103 ; dungeon_quest.c:2104      CALL c_7468656D655F6E6F7465
.org 0x2254
    ADJSP +4 ; dungeon_quest.c:2105      ADJSP +4
.org 0x2256
    LDI16 RP0,0x0001 ; dungeon_quest.c:2106      LDI16 RP0,0x0001
.org 0x225A
    LDI R1,0x00 ; dungeon_quest.c:2107      LDI R1,0
.org 0x225D
    PUSH16 RP0 ; dungeon_quest.c:2108      PUSH16 RP0
.org 0x225F
    LDI16 RP0,0x9010 ; dungeon_quest.c:2109      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2263
    PUSH16 RP0 ; dungeon_quest.c:2110      PUSH16 RP0
.org 0x2265
    LDI16 RP0,0x0040 ; dungeon_quest.c:2111      LDI16 RP0,0x0040
.org 0x2269
    LD R2,[0x8F5B] ; dungeon_quest.c:2112      LD R2,[c_7468656D655F73746570]
.org 0x226D
    LDI R3,0x00 ; dungeon_quest.c:2113      LDI R3,0
.org 0x2270
    ADD16 RP0,RP1 ; dungeon_quest.c:2114      ADD16 RP0,RP1
.org 0x2272
    MOV16 RP1,RP0 ; dungeon_quest.c:2115      MOV16 RP1,RP0
.org 0x2274
    POP16 RP0 ; dungeon_quest.c:2116      POP16 RP0
.org 0x2276
    ADD16 RP0,RP1 ; dungeon_quest.c:2117      ADD16 RP0,RP1
.org 0x2278
    LDX R0,[RP0] ; dungeon_quest.c:2118      LDX R0,[RP0]
.org 0x227A
    LDI R1,0x00 ; dungeon_quest.c:2119      LDI R1,0
.org 0x227D
    LDI R1,0x00 ; dungeon_quest.c:2120      LDI R1,0
.org 0x2280
    PUSH16 RP0 ; dungeon_quest.c:2121      PUSH16 RP0
.org 0x2282
    CALL 0x2103 ; dungeon_quest.c:2122      CALL c_7468656D655F6E6F7465
.org 0x2285
    ADJSP +4 ; dungeon_quest.c:2123      ADJSP +4
.org 0x2287
    LDI16 RP0,0x0003 ; dungeon_quest.c:2124      LDI16 RP0,0x0003
.org 0x228B
    LDI R1,0x00 ; dungeon_quest.c:2125      LDI R1,0
.org 0x228E
    PUSH16 RP0 ; dungeon_quest.c:2126      PUSH16 RP0
.org 0x2290
    LDI16 RP0,0x9010 ; dungeon_quest.c:2127      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2294
    PUSH16 RP0 ; dungeon_quest.c:2128      PUSH16 RP0
.org 0x2296
    LDI16 RP0,0x0080 ; dungeon_quest.c:2129      LDI16 RP0,0x0080
.org 0x229A
    LD R2,[0x8F5B] ; dungeon_quest.c:2130      LD R2,[c_7468656D655F73746570]
.org 0x229E
    LDI R3,0x00 ; dungeon_quest.c:2131      LDI R3,0
.org 0x22A1
    ADD16 RP0,RP1 ; dungeon_quest.c:2132      ADD16 RP0,RP1
.org 0x22A3
    MOV16 RP1,RP0 ; dungeon_quest.c:2133      MOV16 RP1,RP0
.org 0x22A5
    POP16 RP0 ; dungeon_quest.c:2134      POP16 RP0
.org 0x22A7
    ADD16 RP0,RP1 ; dungeon_quest.c:2135      ADD16 RP0,RP1
.org 0x22A9
    LDX R0,[RP0] ; dungeon_quest.c:2136      LDX R0,[RP0]
.org 0x22AB
    LDI R1,0x00 ; dungeon_quest.c:2137      LDI R1,0
.org 0x22AE
    LDI R1,0x00 ; dungeon_quest.c:2138      LDI R1,0
.org 0x22B1
    PUSH16 RP0 ; dungeon_quest.c:2139      PUSH16 RP0
.org 0x22B3
    CALL 0x2103 ; dungeon_quest.c:2140      CALL c_7468656D655F6E6F7465
.org 0x22B6
    ADJSP +4 ; dungeon_quest.c:2141      ADJSP +4
.org 0x22B8
    LD R0,[0x8F5B] ; dungeon_quest.c:2142      LD R0,[c_7468656D655F73746570]
.org 0x22BC
    LDI R1,0x00 ; dungeon_quest.c:2143      LDI R1,0
.org 0x22BF
    LDI16 RP1,0x0003 ; dungeon_quest.c:2144      LDI16 RP1,0x0003
.org 0x22C3
    AND R0,R2 ; dungeon_quest.c:2145      AND R0,R2
.org 0x22C5
    AND R1,R3 ; dungeon_quest.c:2146      AND R1,R3
.org 0x22C7
    OR R0,R1 ; dungeon_quest.c:2147      OR R0,R1
.org 0x22C9
    LDI16 RP0,0x0000 ; dungeon_quest.c:2148      LDI16 RP0,0
.org 0x22CD
    BNE +2 ; dungeon_quest.c:2149      BNE +2
.org 0x22CF
    INC16 RP0 ; dungeon_quest.c:2150      INC16 RP0
.org 0x22D1
    OR R0,R1 ; dungeon_quest.c:2151      OR R0,R1
.org 0x22D3
    BNE +3 ; dungeon_quest.c:2152      BNE +3
.org 0x22D5
    JMP 0x233A ; dungeon_quest.c:2153      JMP L_198
.org 0x22D8
    LDI16 RP0,0x0004 ; dungeon_quest.c:2154      LDI16 RP0,0x0004
.org 0x22DC
    LDI R1,0x00 ; dungeon_quest.c:2155      LDI R1,0
.org 0x22DF
    PUSH16 RP0 ; dungeon_quest.c:2156      PUSH16 RP0
.org 0x22E1
    LDI16 RP0,0x9010 ; dungeon_quest.c:2157      LDI16 RP0,c_7468656D655F73636F7265
.org 0x22E5
    PUSH16 RP0 ; dungeon_quest.c:2158      PUSH16 RP0
.org 0x22E7
    LDI16 RP0,0x00C0 ; dungeon_quest.c:2159      LDI16 RP0,0x00C0
.org 0x22EB
    LD R2,[0x8F5B] ; dungeon_quest.c:2160      LD R2,[c_7468656D655F73746570]
.org 0x22EF
    LDI R3,0x00 ; dungeon_quest.c:2161      LDI R3,0
.org 0x22F2
    ADD16 RP0,RP1 ; dungeon_quest.c:2162      ADD16 RP0,RP1
.org 0x22F4
    MOV16 RP1,RP0 ; dungeon_quest.c:2163      MOV16 RP1,RP0
.org 0x22F6
    POP16 RP0 ; dungeon_quest.c:2164      POP16 RP0
.org 0x22F8
    ADD16 RP0,RP1 ; dungeon_quest.c:2165      ADD16 RP0,RP1
.org 0x22FA
    LDX R0,[RP0] ; dungeon_quest.c:2166      LDX R0,[RP0]
.org 0x22FC
    LDI R1,0x00 ; dungeon_quest.c:2167      LDI R1,0
.org 0x22FF
    LDI R1,0x00 ; dungeon_quest.c:2168      LDI R1,0
.org 0x2302
    PUSH16 RP0 ; dungeon_quest.c:2169      PUSH16 RP0
.org 0x2304
    CALL 0x2103 ; dungeon_quest.c:2170      CALL c_7468656D655F6E6F7465
.org 0x2307
    ADJSP +4 ; dungeon_quest.c:2171      ADJSP +4
.org 0x2309
    LDI16 RP0,0x0005 ; dungeon_quest.c:2172      LDI16 RP0,0x0005
.org 0x230D
    LDI R1,0x00 ; dungeon_quest.c:2173      LDI R1,0
.org 0x2310
    PUSH16 RP0 ; dungeon_quest.c:2174      PUSH16 RP0
.org 0x2312
    LDI16 RP0,0x9010 ; dungeon_quest.c:2175      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2316
    PUSH16 RP0 ; dungeon_quest.c:2176      PUSH16 RP0
.org 0x2318
    LDI16 RP0,0x0100 ; dungeon_quest.c:2177      LDI16 RP0,0x0100
.org 0x231C
    LD R2,[0x8F5B] ; dungeon_quest.c:2178      LD R2,[c_7468656D655F73746570]
.org 0x2320
    LDI R3,0x00 ; dungeon_quest.c:2179      LDI R3,0
.org 0x2323
    ADD16 RP0,RP1 ; dungeon_quest.c:2180      ADD16 RP0,RP1
.org 0x2325
    MOV16 RP1,RP0 ; dungeon_quest.c:2181      MOV16 RP1,RP0
.org 0x2327
    POP16 RP0 ; dungeon_quest.c:2182      POP16 RP0
.org 0x2329
    ADD16 RP0,RP1 ; dungeon_quest.c:2183      ADD16 RP0,RP1
.org 0x232B
    LDX R0,[RP0] ; dungeon_quest.c:2184      LDX R0,[RP0]
.org 0x232D
    LDI R1,0x00 ; dungeon_quest.c:2185      LDI R1,0
.org 0x2330
    LDI R1,0x00 ; dungeon_quest.c:2186      LDI R1,0
.org 0x2333
    PUSH16 RP0 ; dungeon_quest.c:2187      PUSH16 RP0
.org 0x2335
    CALL 0x2103 ; dungeon_quest.c:2188      CALL c_7468656D655F6E6F7465
.org 0x2338
    ADJSP +4 ; dungeon_quest.c:2189      ADJSP +4
.org 0x233A
    LD R0,[0x8F5B] ; dungeon_quest.c:2192      LD R0,[c_7468656D655F73746570]
.org 0x233E
    LDI R1,0x00 ; dungeon_quest.c:2193      LDI R1,0
.org 0x2341
    INC16 RP0 ; dungeon_quest.c:2194      INC16 RP0
.org 0x2343
    LDI16 RP1,0x003F ; dungeon_quest.c:2195      LDI16 RP1,0x003F
.org 0x2347
    AND R0,R2 ; dungeon_quest.c:2196      AND R0,R2
.org 0x2349
    AND R1,R3 ; dungeon_quest.c:2197      AND R1,R3
.org 0x234B
    LDI R1,0x00 ; dungeon_quest.c:2198      LDI R1,0
.org 0x234E
    LDI R1,0x00 ; dungeon_quest.c:2199      LDI R1,0
.org 0x2351
    ST [0x8F5B],R0 ; dungeon_quest.c:2200      ST [c_7468656D655F73746570+0],R0
.org 0x2355
    LDI16 RP0,0x0000 ; dungeon_quest.c:2202      LDI16 RP0,0
.org 0x2359
    LDI16 RP1,0x000A ; dungeon_quest.c:2204      LDI16 RP1,10
.org 0x235D
    ADD16 RP3,RP1 ; dungeon_quest.c:2205      ADD16 RP3,RP1
.org 0x235F
    RET ; dungeon_quest.c:2206      RET
.org 0x2360
    LDI16 RP1,0x000C ; dungeon_quest.c:2210      LDI16 RP1,12
.org 0x2364
    SUB16 RP3,RP1 ; dungeon_quest.c:2211      SUB16 RP3,RP1
.org 0x2366
    LDI16 RP1,0xA000 ; dungeon_quest.c:2212      LDI16 RP1,0xA000
.org 0x236A
    CMP16 RP3,RP1 ; dungeon_quest.c:2213      CMP16 RP3,RP1
.org 0x236C
    BHS +3 ; dungeon_quest.c:2214      BHS +3
.org 0x236E
    JMP 0x494E ; dungeon_quest.c:2215      JMP __frame_fault
.org 0x2371
    LDI16 RP0,0x828C ; dungeon_quest.c:2223      LDI16 RP0,c_666C6F6F7230
.org 0x2375
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2224      STXI16 [RP3+0],RP0
.org 0x2378
    LD R0,[0x8F23] ; dungeon_quest.c:2225      LD R0,[c_6C6576656C]
.org 0x237C
    LDI R1,0x00 ; dungeon_quest.c:2226      LDI R1,0
.org 0x237F
    LDI16 RP1,0x0001 ; dungeon_quest.c:2227      LDI16 RP1,0x0001
.org 0x2383
    CMP16 RP0,RP1 ; dungeon_quest.c:2228      CMP16 RP0,RP1
.org 0x2385
    BEQ +3 ; dungeon_quest.c:2229      BEQ +3
.org 0x2387
    JMP 0x2391 ; dungeon_quest.c:2230      JMP L_209
.org 0x238A
    LDI16 RP0,0x85B2 ; dungeon_quest.c:2231      LDI16 RP0,c_666C6F6F7231
.org 0x238E
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2232      STXI16 [RP3+0],RP0
.org 0x2391
    LD R0,[0x8F23] ; dungeon_quest.c:2234      LD R0,[c_6C6576656C]
.org 0x2395
    LDI R1,0x00 ; dungeon_quest.c:2235      LDI R1,0
.org 0x2398
    LDI16 RP1,0x0002 ; dungeon_quest.c:2236      LDI16 RP1,0x0002
.org 0x239C
    CMP16 RP0,RP1 ; dungeon_quest.c:2237      CMP16 RP0,RP1
.org 0x239E
    BEQ +3 ; dungeon_quest.c:2238      BEQ +3
.org 0x23A0
    JMP 0x23AA ; dungeon_quest.c:2239      JMP L_211
.org 0x23A3
    LDI16 RP0,0x88D8 ; dungeon_quest.c:2240      LDI16 RP0,c_666C6F6F7232
.org 0x23A7
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2241      STXI16 [RP3+0],RP0
.org 0x23AA
    LDI16 RP0,0x0000 ; dungeon_quest.c:2243      LDI16 RP0,0x0000
.org 0x23AE
    LDI R1,0x00 ; dungeon_quest.c:2244      LDI R1,0
.org 0x23B1
    STXI [RP3+6],R0 ; dungeon_quest.c:2245      STXI [RP3+6],R0
.org 0x23B4
    LDI16 RP0,0x0000 ; dungeon_quest.c:2246      LDI16 RP0,0x0000
.org 0x23B8
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2247      STXI16 [RP3+2],RP0
.org 0x23BB
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2249      LDXI16 RP0,[RP3+2]
.org 0x23BE
    LDI16 RP1,0x0325 ; dungeon_quest.c:2250      LDI16 RP1,0x0325
.org 0x23C2
    CMP16 RP0,RP1 ; dungeon_quest.c:2251      CMP16 RP0,RP1
.org 0x23C4
    BLO +3 ; dungeon_quest.c:2252      BLO +3
.org 0x23C6
    JMP 0x2492 ; dungeon_quest.c:2253      JMP L_216
.org 0x23C9
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2254      LDI16 RP0,c_776F726C64
.org 0x23CD
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2255      LDXI16 RP1,[RP3+2]
.org 0x23D0
    ADD16 RP0,RP1 ; dungeon_quest.c:2256      ADD16 RP0,RP1
.org 0x23D2
    PUSH16 RP0 ; dungeon_quest.c:2257      PUSH16 RP0
.org 0x23D4
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2258      LDXI16 RP0,[RP3+0]
.org 0x23D7
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2259      LDXI16 RP1,[RP3+2]
.org 0x23DA
    ADD16 RP0,RP1 ; dungeon_quest.c:2260      ADD16 RP0,RP1
.org 0x23DC
    LDX R0,[RP0] ; dungeon_quest.c:2261      LDX R0,[RP0]
.org 0x23DE
    LDI R1,0x00 ; dungeon_quest.c:2262      LDI R1,0
.org 0x23E1
    LDI R1,0x00 ; dungeon_quest.c:2263      LDI R1,0
.org 0x23E4
    LDI R1,0x00 ; dungeon_quest.c:2264      LDI R1,0
.org 0x23E7
    POP16 RP1 ; dungeon_quest.c:2265      POP16 RP1
.org 0x23E9
    STX [RP1],R0 ; dungeon_quest.c:2266      STX [RP1],R0
.org 0x23EB
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2267      LDI16 RP0,c_776F726C64
.org 0x23EF
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2268      LDXI16 RP1,[RP3+2]
.org 0x23F2
    ADD16 RP0,RP1 ; dungeon_quest.c:2269      ADD16 RP0,RP1
.org 0x23F4
    LDX R0,[RP0] ; dungeon_quest.c:2270      LDX R0,[RP0]
.org 0x23F6
    LDI R1,0x00 ; dungeon_quest.c:2271      LDI R1,0
.org 0x23F9
    LDI16 RP1,0x004D ; dungeon_quest.c:2272      LDI16 RP1,0x004D
.org 0x23FD
    CMP16 RP0,RP1 ; dungeon_quest.c:2273      CMP16 RP0,RP1
.org 0x23FF
    BEQ +3 ; dungeon_quest.c:2274      BEQ +3
.org 0x2401
    JMP 0x2487 ; dungeon_quest.c:2275      JMP L_218
.org 0x2404
    LDI16 RP0,0x8F2E ; dungeon_quest.c:2276      LDI16 RP0,c_6578
.org 0x2408
    LDXI R2,[RP3+6] ; dungeon_quest.c:2277      LDXI R2,[RP3+6]
.org 0x240B
    LDI R3,0x00 ; dungeon_quest.c:2278      LDI R3,0
.org 0x240E
    ADD16 RP0,RP1 ; dungeon_quest.c:2279      ADD16 RP0,RP1
.org 0x2410
    PUSH16 RP0 ; dungeon_quest.c:2280      PUSH16 RP0
.org 0x2412
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2281      LDXI16 RP0,[RP3+2]
.org 0x2415
    LDI16 RP1,0x0023 ; dungeon_quest.c:2282      LDI16 RP1,0x0023
.org 0x2419
    CALL 0x498B ; dungeon_quest.c:2283      CALL __udiv
.org 0x241C
    MOV16 RP0,RP2 ; dungeon_quest.c:2284      MOV16 RP0,RP2
.org 0x241E
    LDI R1,0x00 ; dungeon_quest.c:2285      LDI R1,0
.org 0x2421
    LDI R1,0x00 ; dungeon_quest.c:2286      LDI R1,0
.org 0x2424
    POP16 RP1 ; dungeon_quest.c:2287      POP16 RP1
.org 0x2426
    STX [RP1],R0 ; dungeon_quest.c:2288      STX [RP1],R0
.org 0x2428
    LDI16 RP0,0x8F35 ; dungeon_quest.c:2289      LDI16 RP0,c_6579
.org 0x242C
    LDXI R2,[RP3+6] ; dungeon_quest.c:2290      LDXI R2,[RP3+6]
.org 0x242F
    LDI R3,0x00 ; dungeon_quest.c:2291      LDI R3,0
.org 0x2432
    ADD16 RP0,RP1 ; dungeon_quest.c:2292      ADD16 RP0,RP1
.org 0x2434
    PUSH16 RP0 ; dungeon_quest.c:2293      PUSH16 RP0
.org 0x2436
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2294      LDXI16 RP0,[RP3+2]
.org 0x2439
    LDI16 RP1,0x0023 ; dungeon_quest.c:2295      LDI16 RP1,0x0023
.org 0x243D
    CALL 0x498B ; dungeon_quest.c:2296      CALL __udiv
.org 0x2440
    LDI R1,0x00 ; dungeon_quest.c:2297      LDI R1,0
.org 0x2443
    LDI R1,0x00 ; dungeon_quest.c:2298      LDI R1,0
.org 0x2446
    POP16 RP1 ; dungeon_quest.c:2299      POP16 RP1
.org 0x2448
    STX [RP1],R0 ; dungeon_quest.c:2300      STX [RP1],R0
.org 0x244A
    LDI16 RP0,0x8F3C ; dungeon_quest.c:2301      LDI16 RP0,c_6568
.org 0x244E
    LDXI R2,[RP3+6] ; dungeon_quest.c:2302      LDXI R2,[RP3+6]
.org 0x2451
    LDI R3,0x00 ; dungeon_quest.c:2303      LDI R3,0
.org 0x2454
    ADD16 RP0,RP1 ; dungeon_quest.c:2304      ADD16 RP0,RP1
.org 0x2456
    PUSH16 RP0 ; dungeon_quest.c:2305      PUSH16 RP0
.org 0x2458
    LDI16 RP0,0x0002 ; dungeon_quest.c:2306      LDI16 RP0,0x0002
.org 0x245C
    LDI R1,0x00 ; dungeon_quest.c:2307      LDI R1,0
.org 0x245F
    POP16 RP1 ; dungeon_quest.c:2308      POP16 RP1
.org 0x2461
    STX [RP1],R0 ; dungeon_quest.c:2309      STX [RP1],R0
.org 0x2463
    LDXI R0,[RP3+6] ; dungeon_quest.c:2310      LDXI R0,[RP3+6]
.org 0x2466
    LDI R1,0x00 ; dungeon_quest.c:2311      LDI R1,0
.org 0x2469
    INC16 RP0 ; dungeon_quest.c:2312      INC16 RP0
.org 0x246B
    LDI R1,0x00 ; dungeon_quest.c:2313      LDI R1,0
.org 0x246E
    STXI [RP3+6],R0 ; dungeon_quest.c:2314      STXI [RP3+6],R0
.org 0x2471
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2315      LDI16 RP0,c_776F726C64
.org 0x2475
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2316      LDXI16 RP1,[RP3+2]
.org 0x2478
    ADD16 RP0,RP1 ; dungeon_quest.c:2317      ADD16 RP0,RP1
.org 0x247A
    PUSH16 RP0 ; dungeon_quest.c:2318      PUSH16 RP0
.org 0x247C
    LDI16 RP0,0x002E ; dungeon_quest.c:2319      LDI16 RP0,0x002E
.org 0x2480
    LDI R1,0x00 ; dungeon_quest.c:2320      LDI R1,0
.org 0x2483
    POP16 RP1 ; dungeon_quest.c:2321      POP16 RP1
.org 0x2485
    STX [RP1],R0 ; dungeon_quest.c:2322      STX [RP1],R0
.org 0x2487
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2327      LDXI16 RP0,[RP3+2]
.org 0x248A
    INC16 RP0 ; dungeon_quest.c:2328      INC16 RP0
.org 0x248C
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2329      STXI16 [RP3+2],RP0
.org 0x248F
    JMP 0x23BB ; dungeon_quest.c:2330      JMP L_214
.org 0x2492
    LDI16 RP0,0x0001 ; dungeon_quest.c:2333      LDI16 RP0,0x0001
.org 0x2496
    LDI R1,0x00 ; dungeon_quest.c:2334      LDI R1,0
.org 0x2499
    ST [0x8F28],R0 ; dungeon_quest.c:2335      ST [c_7078+0],R0
.org 0x249D
    LDI16 RP0,0x0001 ; dungeon_quest.c:2336      LDI16 RP0,0x0001
.org 0x24A1
    LDI R1,0x00 ; dungeon_quest.c:2337      LDI R1,0
.org 0x24A4
    ST [0x8F29],R0 ; dungeon_quest.c:2338      ST [c_7079+0],R0
.org 0x24A8
    LDI16 RP0,0x0000 ; dungeon_quest.c:2339      LDI16 RP0,0x0000
.org 0x24AC
    LDI R1,0x00 ; dungeon_quest.c:2340      LDI R1,0
.org 0x24AF
    ST [0x8F26],R0 ; dungeon_quest.c:2341      ST [c_6B6579+0],R0
.org 0x24B3
    LDI16 RP0,0x0000 ; dungeon_quest.c:2342      LDI16 RP0,0x0000
.org 0x24B7
    LDI R1,0x00 ; dungeon_quest.c:2343      LDI R1,0
.org 0x24BA
    ST [0x8F43],R0 ; dungeon_quest.c:2344      ST [c_7475726E73+0],R0
.org 0x24BE
    LDI16 RP0,0x0080 ; dungeon_quest.c:2345      LDI16 RP0,0x0080
.org 0x24C2
    LDI R1,0x00 ; dungeon_quest.c:2346      LDI R1,0
.org 0x24C5
    ST [0x8F54],R0 ; dungeon_quest.c:2347      ST [c_666163696E67+0],R0
.org 0x24C9
    LDI16 RP0,0x0000 ; dungeon_quest.c:2348      LDI16 RP0,0x0000
.org 0x24CD
    LDI R1,0x00 ; dungeon_quest.c:2349      LDI R1,0
.org 0x24D0
    ST [0x8F55],R0 ; dungeon_quest.c:2350      ST [c_666972655F64656C6179+0],R0
.org 0x24D4
    LDI16 RP0,0x0000 ; dungeon_quest.c:2351      LDI16 RP0,0x0000
.org 0x24D8
    LDI R1,0x00 ; dungeon_quest.c:2352      LDI R1,0
.org 0x24DB
    ST [0x8F56],R0 ; dungeon_quest.c:2353      ST [c_656E656D795F636C6F636B+0],R0
.org 0x24DF
    LDI16 RP0,0x0000 ; dungeon_quest.c:2354      LDI16 RP0,0x0000
.org 0x24E3
    LDI R1,0x00 ; dungeon_quest.c:2355      LDI R1,0
.org 0x24E6
    ST [0x8F57],R0 ; dungeon_quest.c:2356      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x24EA
    LDI16 RP0,0x0000 ; dungeon_quest.c:2357      LDI16 RP0,0x0000
.org 0x24EE
    LDI R1,0x00 ; dungeon_quest.c:2358      LDI R1,0
.org 0x24F1
    ST [0x8F58],R0 ; dungeon_quest.c:2359      ST [c_696E76756C+0],R0
.org 0x24F5
    LDI16 RP0,0x0000 ; dungeon_quest.c:2360      LDI16 RP0,0x0000
.org 0x24F9
    LDI R1,0x00 ; dungeon_quest.c:2361      LDI R1,0
.org 0x24FC
    ST [0x8F2D],R0 ; dungeon_quest.c:2362      ST [c_64656C6179+0],R0
.org 0x2500
    LDI16 RP0,0x0000 ; dungeon_quest.c:2363      LDI16 RP0,0x0000
.org 0x2504
    LDI R1,0x00 ; dungeon_quest.c:2364      LDI R1,0
.org 0x2507
    STXI [RP3+6],R0 ; dungeon_quest.c:2365      STXI [RP3+6],R0
.org 0x250A
    LDXI R0,[RP3+6] ; dungeon_quest.c:2367      LDXI R0,[RP3+6]
.org 0x250D
    LDI R1,0x00 ; dungeon_quest.c:2368      LDI R1,0
.org 0x2510
    LDI16 RP1,0x0004 ; dungeon_quest.c:2369      LDI16 RP1,0x0004
.org 0x2514
    CMP16 RP0,RP1 ; dungeon_quest.c:2370      CMP16 RP0,RP1
.org 0x2516
    BLT +3 ; dungeon_quest.c:2371      BLT +3
.org 0x2518
    JMP 0x2545 ; dungeon_quest.c:2372      JMP L_224
.org 0x251B
    LDI16 RP0,0x8F50 ; dungeon_quest.c:2373      LDI16 RP0,c_616374697665
.org 0x251F
    LDXI R2,[RP3+6] ; dungeon_quest.c:2374      LDXI R2,[RP3+6]
.org 0x2522
    LDI R3,0x00 ; dungeon_quest.c:2375      LDI R3,0
.org 0x2525
    ADD16 RP0,RP1 ; dungeon_quest.c:2376      ADD16 RP0,RP1
.org 0x2527
    PUSH16 RP0 ; dungeon_quest.c:2377      PUSH16 RP0
.org 0x2529
    LDI16 RP0,0x0000 ; dungeon_quest.c:2378      LDI16 RP0,0x0000
.org 0x252D
    LDI R1,0x00 ; dungeon_quest.c:2379      LDI R1,0
.org 0x2530
    POP16 RP1 ; dungeon_quest.c:2380      POP16 RP1
.org 0x2532
    STX [RP1],R0 ; dungeon_quest.c:2381      STX [RP1],R0
.org 0x2534
    LDXI R0,[RP3+6] ; dungeon_quest.c:2383      LDXI R0,[RP3+6]
.org 0x2537
    LDI R1,0x00 ; dungeon_quest.c:2384      LDI R1,0
.org 0x253A
    INC16 RP0 ; dungeon_quest.c:2385      INC16 RP0
.org 0x253C
    LDI R1,0x00 ; dungeon_quest.c:2386      LDI R1,0
.org 0x253F
    STXI [RP3+6],R0 ; dungeon_quest.c:2387      STXI [RP3+6],R0
.org 0x2542
    JMP 0x250A ; dungeon_quest.c:2388      JMP L_222
.org 0x2545
    CALL 0x18DD ; dungeon_quest.c:2391      CALL c_626C616E6B
.org 0x2548
    LDI16 RP0,0x0000 ; dungeon_quest.c:2392      LDI16 RP0,0x0000
.org 0x254C
    LDI R1,0x00 ; dungeon_quest.c:2393      LDI R1,0
.org 0x254F
    STXI [RP3+5],R0 ; dungeon_quest.c:2394      STXI [RP3+5],R0
.org 0x2552
    LDXI R0,[RP3+5] ; dungeon_quest.c:2396      LDXI R0,[RP3+5]
.org 0x2555
    LDI R1,0x00 ; dungeon_quest.c:2397      LDI R1,0
.org 0x2558
    LDI16 RP1,0x0017 ; dungeon_quest.c:2398      LDI16 RP1,0x0017
.org 0x255C
    CMP16 RP0,RP1 ; dungeon_quest.c:2399      CMP16 RP0,RP1
.org 0x255E
    BLT +3 ; dungeon_quest.c:2400      BLT +3
.org 0x2560
    JMP 0x25BB ; dungeon_quest.c:2401      JMP L_228
.org 0x2563
    LDI16 RP0,0x0000 ; dungeon_quest.c:2402      LDI16 RP0,0x0000
.org 0x2567
    LDI R1,0x00 ; dungeon_quest.c:2403      LDI R1,0
.org 0x256A
    STXI [RP3+4],R0 ; dungeon_quest.c:2404      STXI [RP3+4],R0
.org 0x256D
    LDXI R0,[RP3+4] ; dungeon_quest.c:2406      LDXI R0,[RP3+4]
.org 0x2570
    LDI R1,0x00 ; dungeon_quest.c:2407      LDI R1,0
.org 0x2573
    LDI16 RP1,0x0023 ; dungeon_quest.c:2408      LDI16 RP1,0x0023
.org 0x2577
    CMP16 RP0,RP1 ; dungeon_quest.c:2409      CMP16 RP0,RP1
.org 0x2579
    BLT +3 ; dungeon_quest.c:2410      BLT +3
.org 0x257B
    JMP 0x25AA ; dungeon_quest.c:2411      JMP L_232
.org 0x257E
    LDXI R0,[RP3+4] ; dungeon_quest.c:2412      LDXI R0,[RP3+4]
.org 0x2581
    LDI R1,0x00 ; dungeon_quest.c:2413      LDI R1,0
.org 0x2584
    LDI R1,0x00 ; dungeon_quest.c:2414      LDI R1,0
.org 0x2587
    PUSH16 RP0 ; dungeon_quest.c:2415      PUSH16 RP0
.org 0x2589
    LDXI R0,[RP3+5] ; dungeon_quest.c:2416      LDXI R0,[RP3+5]
.org 0x258C
    LDI R1,0x00 ; dungeon_quest.c:2417      LDI R1,0
.org 0x258F
    LDI R1,0x00 ; dungeon_quest.c:2418      LDI R1,0
.org 0x2592
    PUSH16 RP0 ; dungeon_quest.c:2419      PUSH16 RP0
.org 0x2594
    CALL 0x1640 ; dungeon_quest.c:2420      CALL c_63656C6C
.org 0x2597
    ADJSP +4 ; dungeon_quest.c:2421      ADJSP +4
.org 0x2599
    LDXI R0,[RP3+4] ; dungeon_quest.c:2423      LDXI R0,[RP3+4]
.org 0x259C
    LDI R1,0x00 ; dungeon_quest.c:2424      LDI R1,0
.org 0x259F
    INC16 RP0 ; dungeon_quest.c:2425      INC16 RP0
.org 0x25A1
    LDI R1,0x00 ; dungeon_quest.c:2426      LDI R1,0
.org 0x25A4
    STXI [RP3+4],R0 ; dungeon_quest.c:2427      STXI [RP3+4],R0
.org 0x25A7
    JMP 0x256D ; dungeon_quest.c:2428      JMP L_230
.org 0x25AA
    LDXI R0,[RP3+5] ; dungeon_quest.c:2432      LDXI R0,[RP3+5]
.org 0x25AD
    LDI R1,0x00 ; dungeon_quest.c:2433      LDI R1,0
.org 0x25B0
    INC16 RP0 ; dungeon_quest.c:2434      INC16 RP0
.org 0x25B2
    LDI R1,0x00 ; dungeon_quest.c:2435      LDI R1,0
.org 0x25B5
    STXI [RP3+5],R0 ; dungeon_quest.c:2436      STXI [RP3+5],R0
.org 0x25B8
    JMP 0x2552 ; dungeon_quest.c:2437      JMP L_226
.org 0x25BB
    CALL 0x2A7C ; dungeon_quest.c:2440      CALL c_687564
.org 0x25BE
    LDI16 RP0,0x0002 ; dungeon_quest.c:2441      LDI16 RP0,0x0002
.org 0x25C2
    LDI R1,0x00 ; dungeon_quest.c:2442      LDI R1,0
.org 0x25C5
    PUSH16 RP0 ; dungeon_quest.c:2443      PUSH16 RP0
.org 0x25C7
    LDI16 RP0,0x001C ; dungeon_quest.c:2444      LDI16 RP0,0x001C
.org 0x25CB
    LDI R1,0x00 ; dungeon_quest.c:2445      LDI R1,0
.org 0x25CE
    PUSH16 RP0 ; dungeon_quest.c:2446      PUSH16 RP0
.org 0x25D0
    LDI16 RP0,0x49D9 ; dungeon_quest.c:2447      LDI16 RP0,str_4
.org 0x25D4
    PUSH16 RP0 ; dungeon_quest.c:2448      PUSH16 RP0
.org 0x25D6
    CALL 0x1336 ; dungeon_quest.c:2449      CALL c_746578745F6174
.org 0x25D9
    ADJSP +6 ; dungeon_quest.c:2450      ADJSP +6
.org 0x25DB
    LDI16 RP0,0xF100 ; dungeon_quest.c:2451      LDI16 RP0,0xF100
.org 0x25DF
    PUSH16 RP0 ; dungeon_quest.c:2452      PUSH16 RP0
.org 0x25E1
    LDI16 RP0,0x0005 ; dungeon_quest.c:2453      LDI16 RP0,0x0005
.org 0x25E5
    LDI R1,0x00 ; dungeon_quest.c:2454      LDI R1,0
.org 0x25E8
    POP16 RP1 ; dungeon_quest.c:2455      POP16 RP1
.org 0x25EA
    STX [RP1],R0 ; dungeon_quest.c:2456      STX [RP1],R0
.org 0x25EC
    LDI16 RP0,0x0000 ; dungeon_quest.c:2458      LDI16 RP0,0
.org 0x25F0
    LDI16 RP1,0x000C ; dungeon_quest.c:2460      LDI16 RP1,12
.org 0x25F4
    ADD16 RP3,RP1 ; dungeon_quest.c:2461      ADD16 RP3,RP1
.org 0x25F6
    RET ; dungeon_quest.c:2462      RET
.org 0x25F7
    LDI16 RP1,0x000A ; dungeon_quest.c:2466      LDI16 RP1,10
.org 0x25FB
    SUB16 RP3,RP1 ; dungeon_quest.c:2467      SUB16 RP3,RP1
.org 0x25FD
    LDI16 RP1,0xA000 ; dungeon_quest.c:2468      LDI16 RP1,0xA000
.org 0x2601
    CMP16 RP3,RP1 ; dungeon_quest.c:2469      CMP16 RP3,RP1
.org 0x2603
    BHS +3 ; dungeon_quest.c:2470      BHS +3
.org 0x2605
    JMP 0x494E ; dungeon_quest.c:2471      JMP __frame_fault
.org 0x2608
    LD R0,[0x8F67] ; dungeon_quest.c:2474      LD R0,[c_66616E666172655F636C6F636B]
.org 0x260C
    LDI R1,0x00 ; dungeon_quest.c:2475      LDI R1,0
.org 0x260F
    OR R0,R1 ; dungeon_quest.c:2476      OR R0,R1
.org 0x2611
    BNE +3 ; dungeon_quest.c:2477      BNE +3
.org 0x2613
    JMP 0x262D ; dungeon_quest.c:2478      JMP L_236
.org 0x2616
    LD R0,[0x8F67] ; dungeon_quest.c:2479      LD R0,[c_66616E666172655F636C6F636B]
.org 0x261A
    LDI R1,0x00 ; dungeon_quest.c:2480      LDI R1,0
.org 0x261D
    DEC16 RP0 ; dungeon_quest.c:2481      DEC16 RP0
.org 0x261F
    LDI R1,0x00 ; dungeon_quest.c:2482      LDI R1,0
.org 0x2622
    ST [0x8F67],R0 ; dungeon_quest.c:2483      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x2626
    LDI16 RP0,0x0000 ; dungeon_quest.c:2484      LDI16 RP0,0
.org 0x262A
    JMP 0x272E ; dungeon_quest.c:2485      JMP L_233
.org 0x262D
    LD R0,[0x8F66] ; dungeon_quest.c:2489      LD R0,[c_66616E666172655F73746570]
.org 0x2631
    LDI R1,0x00 ; dungeon_quest.c:2490      LDI R1,0
.org 0x2634
    LDI16 RP1,0x000C ; dungeon_quest.c:2491      LDI16 RP1,0x000C
.org 0x2638
    CMP16 RP0,RP1 ; dungeon_quest.c:2492      CMP16 RP0,RP1
.org 0x263A
    BEQ +3 ; dungeon_quest.c:2493      BEQ +3
.org 0x263C
    JMP 0x2657 ; dungeon_quest.c:2494      JMP L_239
.org 0x263F
    CALL 0x2053 ; dungeon_quest.c:2495      CALL c_73696C656E6365
.org 0x2642
    CALL 0x2360 ; dungeon_quest.c:2496      CALL c_7365747570
.org 0x2645
    LDI16 RP0,0x0001 ; dungeon_quest.c:2497      LDI16 RP0,0x0001
.org 0x2649
    LDI R1,0x00 ; dungeon_quest.c:2498      LDI R1,0
.org 0x264C
    ST [0x8F27],R0 ; dungeon_quest.c:2499      ST [c_7374617465+0],R0
.org 0x2650
    LDI16 RP0,0x0000 ; dungeon_quest.c:2500      LDI16 RP0,0
.org 0x2654
    JMP 0x272E ; dungeon_quest.c:2501      JMP L_233
.org 0x2657
    LDI16 RP0,0x0000 ; dungeon_quest.c:2505      LDI16 RP0,0x0000
.org 0x265B
    LDI R1,0x00 ; dungeon_quest.c:2506      LDI R1,0
.org 0x265E
    PUSH16 RP0 ; dungeon_quest.c:2507      PUSH16 RP0
.org 0x2660
    LDI16 RP0,0x9150 ; dungeon_quest.c:2508      LDI16 RP0,c_66616E66617265
.org 0x2664
    LD R2,[0x8F66] ; dungeon_quest.c:2509      LD R2,[c_66616E666172655F73746570]
.org 0x2668
    LDI R3,0x00 ; dungeon_quest.c:2510      LDI R3,0
.org 0x266B
    ADD16 RP0,RP1 ; dungeon_quest.c:2511      ADD16 RP0,RP1
.org 0x266D
    LDX R0,[RP0] ; dungeon_quest.c:2512      LDX R0,[RP0]
.org 0x266F
    LDI R1,0x00 ; dungeon_quest.c:2513      LDI R1,0
.org 0x2672
    LDI R1,0x00 ; dungeon_quest.c:2514      LDI R1,0
.org 0x2675
    PUSH16 RP0 ; dungeon_quest.c:2515      PUSH16 RP0
.org 0x2677
    CALL 0x2103 ; dungeon_quest.c:2516      CALL c_7468656D655F6E6F7465
.org 0x267A
    ADJSP +4 ; dungeon_quest.c:2517      ADJSP +4
.org 0x267C
    LDI16 RP0,0x0001 ; dungeon_quest.c:2519      LDI16 RP0,0x0001
.org 0x2680
    LDI R1,0x00 ; dungeon_quest.c:2520      LDI R1,0
.org 0x2683
    PUSH16 RP0 ; dungeon_quest.c:2521      PUSH16 RP0
.org 0x2685
    LDI16 RP0,0x9150 ; dungeon_quest.c:2522      LDI16 RP0,c_66616E66617265
.org 0x2689
    PUSH16 RP0 ; dungeon_quest.c:2523      PUSH16 RP0
.org 0x268B
    LDI16 RP0,0x000C ; dungeon_quest.c:2524      LDI16 RP0,0x000C
.org 0x268F
    LD R2,[0x8F66] ; dungeon_quest.c:2525      LD R2,[c_66616E666172655F73746570]
.org 0x2693
    LDI R3,0x00 ; dungeon_quest.c:2526      LDI R3,0
.org 0x2696
    ADD16 RP0,RP1 ; dungeon_quest.c:2527      ADD16 RP0,RP1
.org 0x2698
    MOV16 RP1,RP0 ; dungeon_quest.c:2528      MOV16 RP1,RP0
.org 0x269A
    POP16 RP0 ; dungeon_quest.c:2529      POP16 RP0
.org 0x269C
    ADD16 RP0,RP1 ; dungeon_quest.c:2530      ADD16 RP0,RP1
.org 0x269E
    LDX R0,[RP0] ; dungeon_quest.c:2531      LDX R0,[RP0]
.org 0x26A0
    LDI R1,0x00 ; dungeon_quest.c:2532      LDI R1,0
.org 0x26A3
    LDI R1,0x00 ; dungeon_quest.c:2533      LDI R1,0
.org 0x26A6
    PUSH16 RP0 ; dungeon_quest.c:2534      PUSH16 RP0
.org 0x26A8
    CALL 0x2103 ; dungeon_quest.c:2535      CALL c_7468656D655F6E6F7465
.org 0x26AB
    ADJSP +4 ; dungeon_quest.c:2536      ADJSP +4
.org 0x26AD
    LDI16 RP0,0x0003 ; dungeon_quest.c:2538      LDI16 RP0,0x0003
.org 0x26B1
    LDI R1,0x00 ; dungeon_quest.c:2539      LDI R1,0
.org 0x26B4
    PUSH16 RP0 ; dungeon_quest.c:2540      PUSH16 RP0
.org 0x26B6
    LDI16 RP0,0x9150 ; dungeon_quest.c:2541      LDI16 RP0,c_66616E66617265
.org 0x26BA
    PUSH16 RP0 ; dungeon_quest.c:2542      PUSH16 RP0
.org 0x26BC
    LDI16 RP0,0x0018 ; dungeon_quest.c:2543      LDI16 RP0,0x0018
.org 0x26C0
    LD R2,[0x8F66] ; dungeon_quest.c:2544      LD R2,[c_66616E666172655F73746570]
.org 0x26C4
    LDI R3,0x00 ; dungeon_quest.c:2545      LDI R3,0
.org 0x26C7
    ADD16 RP0,RP1 ; dungeon_quest.c:2546      ADD16 RP0,RP1
.org 0x26C9
    MOV16 RP1,RP0 ; dungeon_quest.c:2547      MOV16 RP1,RP0
.org 0x26CB
    POP16 RP0 ; dungeon_quest.c:2548      POP16 RP0
.org 0x26CD
    ADD16 RP0,RP1 ; dungeon_quest.c:2549      ADD16 RP0,RP1
.org 0x26CF
    LDX R0,[RP0] ; dungeon_quest.c:2550      LDX R0,[RP0]
.org 0x26D1
    LDI R1,0x00 ; dungeon_quest.c:2551      LDI R1,0
.org 0x26D4
    LDI R1,0x00 ; dungeon_quest.c:2552      LDI R1,0
.org 0x26D7
    PUSH16 RP0 ; dungeon_quest.c:2553      PUSH16 RP0
.org 0x26D9
    CALL 0x2103 ; dungeon_quest.c:2554      CALL c_7468656D655F6E6F7465
.org 0x26DC
    ADJSP +4 ; dungeon_quest.c:2555      ADJSP +4
.org 0x26DE
    LDI16 RP0,0x0004 ; dungeon_quest.c:2557      LDI16 RP0,0x0004
.org 0x26E2
    LDI R1,0x00 ; dungeon_quest.c:2558      LDI R1,0
.org 0x26E5
    PUSH16 RP0 ; dungeon_quest.c:2559      PUSH16 RP0
.org 0x26E7
    LDI16 RP0,0x9150 ; dungeon_quest.c:2560      LDI16 RP0,c_66616E66617265
.org 0x26EB
    PUSH16 RP0 ; dungeon_quest.c:2561      PUSH16 RP0
.org 0x26ED
    LDI16 RP0,0x0024 ; dungeon_quest.c:2562      LDI16 RP0,0x0024
.org 0x26F1
    LD R2,[0x8F66] ; dungeon_quest.c:2563      LD R2,[c_66616E666172655F73746570]
.org 0x26F5
    LDI R3,0x00 ; dungeon_quest.c:2564      LDI R3,0
.org 0x26F8
    ADD16 RP0,RP1 ; dungeon_quest.c:2565      ADD16 RP0,RP1
.org 0x26FA
    MOV16 RP1,RP0 ; dungeon_quest.c:2566      MOV16 RP1,RP0
.org 0x26FC
    POP16 RP0 ; dungeon_quest.c:2567      POP16 RP0
.org 0x26FE
    ADD16 RP0,RP1 ; dungeon_quest.c:2568      ADD16 RP0,RP1
.org 0x2700
    LDX R0,[RP0] ; dungeon_quest.c:2569      LDX R0,[RP0]
.org 0x2702
    LDI R1,0x00 ; dungeon_quest.c:2570      LDI R1,0
.org 0x2705
    LDI R1,0x00 ; dungeon_quest.c:2571      LDI R1,0
.org 0x2708
    PUSH16 RP0 ; dungeon_quest.c:2572      PUSH16 RP0
.org 0x270A
    CALL 0x2103 ; dungeon_quest.c:2573      CALL c_7468656D655F6E6F7465
.org 0x270D
    ADJSP +4 ; dungeon_quest.c:2574      ADJSP +4
.org 0x270F
    LD R0,[0x8F66] ; dungeon_quest.c:2576      LD R0,[c_66616E666172655F73746570]
.org 0x2713
    LDI R1,0x00 ; dungeon_quest.c:2577      LDI R1,0
.org 0x2716
    INC16 RP0 ; dungeon_quest.c:2578      INC16 RP0
.org 0x2718
    LDI R1,0x00 ; dungeon_quest.c:2579      LDI R1,0
.org 0x271B
    ST [0x8F66],R0 ; dungeon_quest.c:2580      ST [c_66616E666172655F73746570+0],R0
.org 0x271F
    LDI16 RP0,0x0008 ; dungeon_quest.c:2581      LDI16 RP0,0x0008
.org 0x2723
    LDI R1,0x00 ; dungeon_quest.c:2582      LDI R1,0
.org 0x2726
    ST [0x8F67],R0 ; dungeon_quest.c:2583      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x272A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2585      LDI16 RP0,0
.org 0x272E
    LDI16 RP1,0x000A ; dungeon_quest.c:2587      LDI16 RP1,10
.org 0x2732
    ADD16 RP3,RP1 ; dungeon_quest.c:2588      ADD16 RP3,RP1
.org 0x2734
    RET ; dungeon_quest.c:2589      RET
.org 0x2735
    LDI16 RP1,0x0008 ; dungeon_quest.c:2593      LDI16 RP1,8
.org 0x2739
    SUB16 RP3,RP1 ; dungeon_quest.c:2594      SUB16 RP3,RP1
.org 0x273B
    LDI16 RP1,0xA000 ; dungeon_quest.c:2595      LDI16 RP1,0xA000
.org 0x273F
    CMP16 RP3,RP1 ; dungeon_quest.c:2596      CMP16 RP3,RP1
.org 0x2741
    BHS +3 ; dungeon_quest.c:2597      BHS +3
.org 0x2743
    JMP 0x494E ; dungeon_quest.c:2598      JMP __frame_fault
.org 0x2746
    LD R0,[0x8F65] ; dungeon_quest.c:2600      LD R0,[c_73686F745F6C656674]
.org 0x274A
    LDI R1,0x00 ; dungeon_quest.c:2601      LDI R1,0
.org 0x274D
    OR R0,R1 ; dungeon_quest.c:2602      OR R0,R1
.org 0x274F
    BNE +3 ; dungeon_quest.c:2603      BNE +3
.org 0x2751
    JMP 0x275A ; dungeon_quest.c:2604      JMP L_245
.org 0x2754
    CALL 0x1ED7 ; dungeon_quest.c:2605      CALL c_73686F745F757064617465
.org 0x2757
    JMP 0x2768 ; dungeon_quest.c:2606      JMP L_246
.org 0x275A
    LDI16 RP0,0x0006 ; dungeon_quest.c:2608      LDI16 RP0,0x0006
.org 0x275E
    LDI R1,0x00 ; dungeon_quest.c:2609      LDI R1,0
.org 0x2761
    PUSH16 RP0 ; dungeon_quest.c:2610      PUSH16 RP0
.org 0x2763
    CALL 0x1E3D ; dungeon_quest.c:2611      CALL c_6B696C6C5F766F696365
.org 0x2766
    ADJSP +2 ; dungeon_quest.c:2612      ADJSP +2
.org 0x2768
    LD R0,[0x8F5A] ; dungeon_quest.c:2614      LD R0,[c_66785F6C656674]
.org 0x276C
    LDI R1,0x00 ; dungeon_quest.c:2615      LDI R1,0
.org 0x276F
    OR R0,R1 ; dungeon_quest.c:2616      OR R0,R1
.org 0x2771
    BNE +3 ; dungeon_quest.c:2617      BNE +3
.org 0x2773
    JMP 0x27AC ; dungeon_quest.c:2618      JMP L_247
.org 0x2776
    LD R0,[0x8F5A] ; dungeon_quest.c:2619      LD R0,[c_66785F6C656674]
.org 0x277A
    LDI R1,0x00 ; dungeon_quest.c:2620      LDI R1,0
.org 0x277D
    DEC16 RP0 ; dungeon_quest.c:2621      DEC16 RP0
.org 0x277F
    LDI R1,0x00 ; dungeon_quest.c:2622      LDI R1,0
.org 0x2782
    ST [0x8F5A],R0 ; dungeon_quest.c:2623      ST [c_66785F6C656674+0],R0
.org 0x2786
    LD R0,[0x8F5A] ; dungeon_quest.c:2624      LD R0,[c_66785F6C656674]
.org 0x278A
    LDI R1,0x00 ; dungeon_quest.c:2625      LDI R1,0
.org 0x278D
    OR R0,R1 ; dungeon_quest.c:2626      OR R0,R1
.org 0x278F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2627      LDI16 RP0,0
.org 0x2793
    BNE +2 ; dungeon_quest.c:2628      BNE +2
.org 0x2795
    INC16 RP0 ; dungeon_quest.c:2629      INC16 RP0
.org 0x2797
    OR R0,R1 ; dungeon_quest.c:2630      OR R0,R1
.org 0x2799
    BNE +3 ; dungeon_quest.c:2631      BNE +3
.org 0x279B
    JMP 0x27AC ; dungeon_quest.c:2632      JMP L_250
.org 0x279E
    LDI16 RP0,0x0002 ; dungeon_quest.c:2633      LDI16 RP0,0x0002
.org 0x27A2
    LDI R1,0x00 ; dungeon_quest.c:2634      LDI R1,0
.org 0x27A5
    PUSH16 RP0 ; dungeon_quest.c:2635      PUSH16 RP0
.org 0x27A7
    CALL 0x1E3D ; dungeon_quest.c:2636      CALL c_6B696C6C5F766F696365
.org 0x27AA
    ADJSP +2 ; dungeon_quest.c:2637      ADJSP +2
.org 0x27AC
    LD R0,[0x8F27] ; dungeon_quest.c:2641      LD R0,[c_7374617465]
.org 0x27B0
    LDI R1,0x00 ; dungeon_quest.c:2642      LDI R1,0
.org 0x27B3
    LDI16 RP1,0x0000 ; dungeon_quest.c:2643      LDI16 RP1,0x0000
.org 0x27B7
    CMP16 RP0,RP1 ; dungeon_quest.c:2644      CMP16 RP0,RP1
.org 0x27B9
    BEQ +3 ; dungeon_quest.c:2645      BEQ +3
.org 0x27BB
    JMP 0x27C4 ; dungeon_quest.c:2646      JMP L_252
.org 0x27BE
    CALL 0x21F0 ; dungeon_quest.c:2647      CALL c_7468656D655F6D75736963
.org 0x27C1
    JMP 0x27F1 ; dungeon_quest.c:2648      JMP L_253
.org 0x27C4
    LD R0,[0x8F27] ; dungeon_quest.c:2650      LD R0,[c_7374617465]
.org 0x27C8
    LDI R1,0x00 ; dungeon_quest.c:2651      LDI R1,0
.org 0x27CB
    LDI16 RP1,0x0001 ; dungeon_quest.c:2652      LDI16 RP1,0x0001
.org 0x27CF
    CMP16 RP0,RP1 ; dungeon_quest.c:2653      CMP16 RP0,RP1
.org 0x27D1
    BEQ +3 ; dungeon_quest.c:2654      BEQ +3
.org 0x27D3
    JMP 0x27DC ; dungeon_quest.c:2655      JMP L_254
.org 0x27D6
    CALL 0x1D60 ; dungeon_quest.c:2656      CALL c_67616D65706C61795F6D75736963
.org 0x27D9
    JMP 0x27F1 ; dungeon_quest.c:2657      JMP L_255
.org 0x27DC
    LD R0,[0x8F27] ; dungeon_quest.c:2659      LD R0,[c_7374617465]
.org 0x27E0
    LDI R1,0x00 ; dungeon_quest.c:2660      LDI R1,0
.org 0x27E3
    LDI16 RP1,0x0004 ; dungeon_quest.c:2661      LDI16 RP1,0x0004
.org 0x27E7
    CMP16 RP0,RP1 ; dungeon_quest.c:2662      CMP16 RP0,RP1
.org 0x27E9
    BEQ +3 ; dungeon_quest.c:2663      BEQ +3
.org 0x27EB
    JMP 0x27F1 ; dungeon_quest.c:2664      JMP L_256
.org 0x27EE
    CALL 0x25F7 ; dungeon_quest.c:2665      CALL c_66616E666172655F6D75736963
.org 0x27F1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2670      LDI16 RP0,0
.org 0x27F5
    LDI16 RP1,0x0008 ; dungeon_quest.c:2672      LDI16 RP1,8
.org 0x27F9
    ADD16 RP3,RP1 ; dungeon_quest.c:2673      ADD16 RP3,RP1
.org 0x27FB
    RET ; dungeon_quest.c:2674      RET
.org 0x27FC
    LDI16 RP1,0x0008 ; dungeon_quest.c:2678      LDI16 RP1,8
.org 0x2800
    SUB16 RP3,RP1 ; dungeon_quest.c:2679      SUB16 RP3,RP1
.org 0x2802
    LDI16 RP1,0xA000 ; dungeon_quest.c:2680      LDI16 RP1,0xA000
.org 0x2806
    CMP16 RP3,RP1 ; dungeon_quest.c:2681      CMP16 RP3,RP1
.org 0x2808
    BHS +3 ; dungeon_quest.c:2682      BHS +3
.org 0x280A
    JMP 0x494E ; dungeon_quest.c:2683      JMP __frame_fault
.org 0x280D
    LDI16 RP0,0x0000 ; dungeon_quest.c:2687      LDI16 RP0,0x0000
.org 0x2811
    LDI R1,0x00 ; dungeon_quest.c:2688      LDI R1,0
.org 0x2814
    STXI [RP3+2],R0 ; dungeon_quest.c:2689      STXI [RP3+2],R0
.org 0x2817
    LDXI R0,[RP3+2] ; dungeon_quest.c:2691      LDXI R0,[RP3+2]
.org 0x281A
    LDI R1,0x00 ; dungeon_quest.c:2692      LDI R1,0
.org 0x281D
    LDI16 RP1,0x0008 ; dungeon_quest.c:2693      LDI16 RP1,0x0008
.org 0x2821
    CMP16 RP0,RP1 ; dungeon_quest.c:2694      CMP16 RP0,RP1
.org 0x2823
    BLT +3 ; dungeon_quest.c:2695      BLT +3
.org 0x2825
    JMP 0x28F4 ; dungeon_quest.c:2696      JMP L_266
.org 0x2828
    CALL 0x0F9A ; dungeon_quest.c:2697      CALL c_61686E385F6B6579
.org 0x282B
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2698      STXI16 [RP3+0],RP0
.org 0x282E
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2699      LDXI16 RP0,[RP3+0]
.org 0x2831
    LDI16 RP1,0xFFFF ; dungeon_quest.c:2700      LDI16 RP1,0xFFFF
.org 0x2835
    CMP16 RP0,RP1 ; dungeon_quest.c:2701      CMP16 RP0,RP1
.org 0x2837
    BEQ +3 ; dungeon_quest.c:2702      BEQ +3
.org 0x2839
    JMP 0x2843 ; dungeon_quest.c:2703      JMP L_268
.org 0x283C
    LDI16 RP0,0x0000 ; dungeon_quest.c:2704      LDI16 RP0,0
.org 0x2840
    JMP 0x28F8 ; dungeon_quest.c:2705      JMP L_258
.org 0x2843
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2707      LDXI16 RP0,[RP3+0]
.org 0x2846
    LDI16 RP1,0x00F0 ; dungeon_quest.c:2708      LDI16 RP1,0x00F0
.org 0x284A
    CMP16 RP0,RP1 ; dungeon_quest.c:2709      CMP16 RP0,RP1
.org 0x284C
    BEQ +3 ; dungeon_quest.c:2710      BEQ +3
.org 0x284E
    JMP 0x285F ; dungeon_quest.c:2711      JMP L_270
.org 0x2851
    LDI16 RP0,0x0001 ; dungeon_quest.c:2712      LDI16 RP0,0x0001
.org 0x2855
    LDI R1,0x00 ; dungeon_quest.c:2713      LDI R1,0
.org 0x2858
    ST [0x8F5F],R0 ; dungeon_quest.c:2714      ST [c_6B65795F627265616B+0],R0
.org 0x285C
    JMP 0x28E3 ; dungeon_quest.c:2715      JMP L_271
.org 0x285F
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2717      LDXI16 RP0,[RP3+0]
.org 0x2862
    LDI16 RP1,0x00E0 ; dungeon_quest.c:2718      LDI16 RP1,0x00E0
.org 0x2866
    CMP16 RP0,RP1 ; dungeon_quest.c:2719      CMP16 RP0,RP1
.org 0x2868
    BEQ +3 ; dungeon_quest.c:2720      BEQ +3
.org 0x286A
    JMP 0x287B ; dungeon_quest.c:2721      JMP L_272
.org 0x286D
    LDI16 RP0,0x0001 ; dungeon_quest.c:2722      LDI16 RP0,0x0001
.org 0x2871
    LDI R1,0x00 ; dungeon_quest.c:2723      LDI R1,0
.org 0x2874
    ST [0x8F60],R0 ; dungeon_quest.c:2724      ST [c_6B65795F657874+0],R0
.org 0x2878
    JMP 0x28E3 ; dungeon_quest.c:2725      JMP L_273
.org 0x287B
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2727      LDXI16 RP0,[RP3+0]
.org 0x287E
    LDI16 RP1,0x0029 ; dungeon_quest.c:2728      LDI16 RP1,0x0029
.org 0x2882
    CMP16 RP0,RP1 ; dungeon_quest.c:2729      CMP16 RP0,RP1
.org 0x2884
    BEQ +3 ; dungeon_quest.c:2730      BEQ +3
.org 0x2886
    JMP 0x28A7 ; dungeon_quest.c:2731      JMP L_277
.org 0x2889
    LD R0,[0x8F60] ; dungeon_quest.c:2732      LD R0,[c_6B65795F657874]
.org 0x288D
    LDI R1,0x00 ; dungeon_quest.c:2733      LDI R1,0
.org 0x2890
    OR R0,R1 ; dungeon_quest.c:2734      OR R0,R1
.org 0x2892
    LDI16 RP0,0x0000 ; dungeon_quest.c:2735      LDI16 RP0,0
.org 0x2896
    BNE +2 ; dungeon_quest.c:2736      BNE +2
.org 0x2898
    INC16 RP0 ; dungeon_quest.c:2737      INC16 RP0
.org 0x289A
    OR R0,R1 ; dungeon_quest.c:2738      OR R0,R1
.org 0x289C
    LDI16 RP0,0x0000 ; dungeon_quest.c:2739      LDI16 RP0,0
.org 0x28A0
    BEQ +2 ; dungeon_quest.c:2740      BEQ +2
.org 0x28A2
    INC16 RP0 ; dungeon_quest.c:2741      INC16 RP0
.org 0x28A4
    JMP 0x28AB ; dungeon_quest.c:2742      JMP L_278
.org 0x28A7
    LDI16 RP0,0x0000 ; dungeon_quest.c:2744      LDI16 RP0,0
.org 0x28AB
    OR R0,R1 ; dungeon_quest.c:2746      OR R0,R1
.org 0x28AD
    BNE +3 ; dungeon_quest.c:2747      BNE +3
.org 0x28AF
    JMP 0x28CD ; dungeon_quest.c:2748      JMP L_275
.org 0x28B2
    LD R0,[0x8F5F] ; dungeon_quest.c:2749      LD R0,[c_6B65795F627265616B]
.org 0x28B6
    LDI R1,0x00 ; dungeon_quest.c:2750      LDI R1,0
.org 0x28B9
    OR R0,R1 ; dungeon_quest.c:2751      OR R0,R1
.org 0x28BB
    LDI16 RP0,0x0000 ; dungeon_quest.c:2752      LDI16 RP0,0
.org 0x28BF
    BNE +2 ; dungeon_quest.c:2753      BNE +2
.org 0x28C1
    INC16 RP0 ; dungeon_quest.c:2754      INC16 RP0
.org 0x28C3
    LDI R1,0x00 ; dungeon_quest.c:2755      LDI R1,0
.org 0x28C6
    LDI R1,0x00 ; dungeon_quest.c:2756      LDI R1,0
.org 0x28C9
    ST [0x8F5E],R0 ; dungeon_quest.c:2757      ST [c_73706163655F646F776E+0],R0
.org 0x28CD
    LDI16 RP0,0x0000 ; dungeon_quest.c:2759      LDI16 RP0,0x0000
.org 0x28D1
    LDI R1,0x00 ; dungeon_quest.c:2760      LDI R1,0
.org 0x28D4
    ST [0x8F5F],R0 ; dungeon_quest.c:2761      ST [c_6B65795F627265616B+0],R0
.org 0x28D8
    LDI16 RP0,0x0000 ; dungeon_quest.c:2762      LDI16 RP0,0x0000
.org 0x28DC
    LDI R1,0x00 ; dungeon_quest.c:2763      LDI R1,0
.org 0x28DF
    ST [0x8F60],R0 ; dungeon_quest.c:2764      ST [c_6B65795F657874+0],R0
.org 0x28E3
    LDXI R0,[RP3+2] ; dungeon_quest.c:2770      LDXI R0,[RP3+2]
.org 0x28E6
    LDI R1,0x00 ; dungeon_quest.c:2771      LDI R1,0
.org 0x28E9
    INC16 RP0 ; dungeon_quest.c:2772      INC16 RP0
.org 0x28EB
    LDI R1,0x00 ; dungeon_quest.c:2773      LDI R1,0
.org 0x28EE
    STXI [RP3+2],R0 ; dungeon_quest.c:2774      STXI [RP3+2],R0
.org 0x28F1
    JMP 0x2817 ; dungeon_quest.c:2775      JMP L_264
.org 0x28F4
    LDI16 RP0,0x0000 ; dungeon_quest.c:2779      LDI16 RP0,0
.org 0x28F8
    LDI16 RP1,0x0008 ; dungeon_quest.c:2781      LDI16 RP1,8
.org 0x28FC
    ADD16 RP3,RP1 ; dungeon_quest.c:2782      ADD16 RP3,RP1
.org 0x28FE
    RET ; dungeon_quest.c:2783      RET
.org 0x28FF
    LDI16 RP1,0x000C ; dungeon_quest.c:2787      LDI16 RP1,12
.org 0x2903
    SUB16 RP3,RP1 ; dungeon_quest.c:2788      SUB16 RP3,RP1
.org 0x2905
    LDI16 RP1,0xA000 ; dungeon_quest.c:2789      LDI16 RP1,0xA000
.org 0x2909
    CMP16 RP3,RP1 ; dungeon_quest.c:2790      CMP16 RP3,RP1
.org 0x290B
    BHS +3 ; dungeon_quest.c:2791      BHS +3
.org 0x290D
    JMP 0x494E ; dungeon_quest.c:2792      JMP __frame_fault
.org 0x2910
    LD R0,[0x8F5D] ; dungeon_quest.c:2795      LD R0,[c_696E74726F5F7469636B]
.org 0x2914
    LDI R1,0x00 ; dungeon_quest.c:2796      LDI R1,0
.org 0x2917
    INC16 RP0 ; dungeon_quest.c:2797      INC16 RP0
.org 0x2919
    LDI R1,0x00 ; dungeon_quest.c:2798      LDI R1,0
.org 0x291C
    ST [0x8F5D],R0 ; dungeon_quest.c:2799      ST [c_696E74726F5F7469636B+0],R0
.org 0x2920
    LD R0,[0x8F5D] ; dungeon_quest.c:2800      LD R0,[c_696E74726F5F7469636B]
.org 0x2924
    LDI R1,0x00 ; dungeon_quest.c:2801      LDI R1,0
.org 0x2927
    LDI16 RP1,0x0007 ; dungeon_quest.c:2802      LDI16 RP1,0x0007
.org 0x292B
    AND R0,R2 ; dungeon_quest.c:2803      AND R0,R2
.org 0x292D
    AND R1,R3 ; dungeon_quest.c:2804      AND R1,R3
.org 0x292F
    OR R0,R1 ; dungeon_quest.c:2805      OR R0,R1
.org 0x2931
    BNE +3 ; dungeon_quest.c:2806      BNE +3
.org 0x2933
    JMP 0x293D ; dungeon_quest.c:2807      JMP L_283
.org 0x2936
    LDI16 RP0,0x0000 ; dungeon_quest.c:2808      LDI16 RP0,0
.org 0x293A
    JMP 0x2A75 ; dungeon_quest.c:2809      JMP L_279
.org 0x293D
    LD R0,[0x8F5D] ; dungeon_quest.c:2811      LD R0,[c_696E74726F5F7469636B]
.org 0x2941
    LDI R1,0x00 ; dungeon_quest.c:2812      LDI R1,0
.org 0x2944
    SAR R1 ; dungeon_quest.c:2813      SAR R1
.org 0x2946
    RCR R0 ; dungeon_quest.c:2814      RCR R0
.org 0x2948
    SAR R1 ; dungeon_quest.c:2815      SAR R1
.org 0x294A
    RCR R0 ; dungeon_quest.c:2816      RCR R0
.org 0x294C
    SAR R1 ; dungeon_quest.c:2817      SAR R1
.org 0x294E
    RCR R0 ; dungeon_quest.c:2818      RCR R0
.org 0x2950
    LDI16 RP1,0x000F ; dungeon_quest.c:2819      LDI16 RP1,0x000F
.org 0x2954
    AND R0,R2 ; dungeon_quest.c:2820      AND R0,R2
.org 0x2956
    AND R1,R3 ; dungeon_quest.c:2821      AND R1,R3
.org 0x2958
    LDI R1,0x00 ; dungeon_quest.c:2822      LDI R1,0
.org 0x295B
    LDI R1,0x00 ; dungeon_quest.c:2823      LDI R1,0
.org 0x295E
    STXI [RP3+0],R0 ; dungeon_quest.c:2824      STXI [RP3+0],R0
.org 0x2961
    LDI16 RP0,0xD780 ; dungeon_quest.c:2825      LDI16 RP0,0xD780
.org 0x2965
    PUSH16 RP0 ; dungeon_quest.c:2826      PUSH16 RP0
.org 0x2967
    LDI16 RP0,0x0002 ; dungeon_quest.c:2827      LDI16 RP0,0x0002
.org 0x296B
    PUSH16 RP0 ; dungeon_quest.c:2828      PUSH16 RP0
.org 0x296D
    LDI16 RP0,0x000C ; dungeon_quest.c:2829      LDI16 RP0,0x000C
.org 0x2971
    LDXI R2,[RP3+0] ; dungeon_quest.c:2830      LDXI R2,[RP3+0]
.org 0x2974
    LDI R3,0x00 ; dungeon_quest.c:2831      LDI R3,0
.org 0x2977
    ADD16 RP0,RP1 ; dungeon_quest.c:2832      ADD16 RP0,RP1
.org 0x2979
    MOV16 RP1,RP0 ; dungeon_quest.c:2833      MOV16 RP1,RP0
.org 0x297B
    POP16 RP0 ; dungeon_quest.c:2834      POP16 RP0
.org 0x297D
    CALL 0x4951 ; dungeon_quest.c:2835      CALL __mul
.org 0x2980
    MOV16 RP1,RP0 ; dungeon_quest.c:2836      MOV16 RP1,RP0
.org 0x2982
    POP16 RP0 ; dungeon_quest.c:2837      POP16 RP0
.org 0x2984
    ADD16 RP0,RP1 ; dungeon_quest.c:2838      ADD16 RP0,RP1
.org 0x2986
    PUSH16 RP0 ; dungeon_quest.c:2839      PUSH16 RP0
.org 0x2988
    CALL 0x11B7 ; dungeon_quest.c:2840      CALL c_61646472657373
.org 0x298B
    ADJSP +2 ; dungeon_quest.c:2841      ADJSP +2
.org 0x298D
    LDI16 RP0,0x0003 ; dungeon_quest.c:2842      LDI16 RP0,0x0003
.org 0x2991
    LDI R1,0x00 ; dungeon_quest.c:2843      LDI R1,0
.org 0x2994
    PUSH16 RP0 ; dungeon_quest.c:2844      PUSH16 RP0
.org 0x2996
    CALL 0x1210 ; dungeon_quest.c:2845      CALL c_74696C65
.org 0x2999
    ADJSP +2 ; dungeon_quest.c:2846      ADJSP +2
.org 0x299B
    LDI16 RP0,0xD780 ; dungeon_quest.c:2847      LDI16 RP0,0xD780
.org 0x299F
    PUSH16 RP0 ; dungeon_quest.c:2848      PUSH16 RP0
.org 0x29A1
    LDI16 RP0,0x0002 ; dungeon_quest.c:2849      LDI16 RP0,0x0002
.org 0x29A5
    PUSH16 RP0 ; dungeon_quest.c:2850      PUSH16 RP0
.org 0x29A7
    LDI16 RP0,0x000C ; dungeon_quest.c:2851      LDI16 RP0,0x000C
.org 0x29AB
    PUSH16 RP0 ; dungeon_quest.c:2852      PUSH16 RP0
.org 0x29AD
    LDXI R0,[RP3+0] ; dungeon_quest.c:2853      LDXI R0,[RP3+0]
.org 0x29B0
    LDI R1,0x00 ; dungeon_quest.c:2854      LDI R1,0
.org 0x29B3
    LDI16 RP1,0x000F ; dungeon_quest.c:2855      LDI16 RP1,0x000F
.org 0x29B7
    ADD16 RP0,RP1 ; dungeon_quest.c:2856      ADD16 RP0,RP1
.org 0x29B9
    LDI16 RP1,0x000F ; dungeon_quest.c:2857      LDI16 RP1,0x000F
.org 0x29BD
    AND R0,R2 ; dungeon_quest.c:2858      AND R0,R2
.org 0x29BF
    AND R1,R3 ; dungeon_quest.c:2859      AND R1,R3
.org 0x29C1
    MOV16 RP1,RP0 ; dungeon_quest.c:2860      MOV16 RP1,RP0
.org 0x29C3
    POP16 RP0 ; dungeon_quest.c:2861      POP16 RP0
.org 0x29C5
    ADD16 RP0,RP1 ; dungeon_quest.c:2862      ADD16 RP0,RP1
.org 0x29C7
    MOV16 RP1,RP0 ; dungeon_quest.c:2863      MOV16 RP1,RP0
.org 0x29C9
    POP16 RP0 ; dungeon_quest.c:2864      POP16 RP0
.org 0x29CB
    CALL 0x4951 ; dungeon_quest.c:2865      CALL __mul
.org 0x29CE
    MOV16 RP1,RP0 ; dungeon_quest.c:2866      MOV16 RP1,RP0
.org 0x29D0
    POP16 RP0 ; dungeon_quest.c:2867      POP16 RP0
.org 0x29D2
    ADD16 RP0,RP1 ; dungeon_quest.c:2868      ADD16 RP0,RP1
.org 0x29D4
    PUSH16 RP0 ; dungeon_quest.c:2869      PUSH16 RP0
.org 0x29D6
    CALL 0x11B7 ; dungeon_quest.c:2870      CALL c_61646472657373
.org 0x29D9
    ADJSP +2 ; dungeon_quest.c:2871      ADJSP +2
.org 0x29DB
    LDI16 RP0,0x0000 ; dungeon_quest.c:2872      LDI16 RP0,0x0000
.org 0x29DF
    LDI R1,0x00 ; dungeon_quest.c:2873      LDI R1,0
.org 0x29E2
    PUSH16 RP0 ; dungeon_quest.c:2874      PUSH16 RP0
.org 0x29E4
    CALL 0x1210 ; dungeon_quest.c:2875      CALL c_74696C65
.org 0x29E7
    ADJSP +2 ; dungeon_quest.c:2876      ADJSP +2
.org 0x29E9
    LDI16 RP0,0xE100 ; dungeon_quest.c:2877      LDI16 RP0,0xE100
.org 0x29ED
    PUSH16 RP0 ; dungeon_quest.c:2878      PUSH16 RP0
.org 0x29EF
    LDI16 RP0,0x0002 ; dungeon_quest.c:2879      LDI16 RP0,0x0002
.org 0x29F3
    PUSH16 RP0 ; dungeon_quest.c:2880      PUSH16 RP0
.org 0x29F5
    LDI16 RP0,0x001B ; dungeon_quest.c:2881      LDI16 RP0,0x001B
.org 0x29F9
    LDXI R2,[RP3+0] ; dungeon_quest.c:2882      LDXI R2,[RP3+0]
.org 0x29FC
    LDI R3,0x00 ; dungeon_quest.c:2883      LDI R3,0
.org 0x29FF
    SUB16 RP0,RP1 ; dungeon_quest.c:2884      SUB16 RP0,RP1
.org 0x2A01
    MOV16 RP1,RP0 ; dungeon_quest.c:2885      MOV16 RP1,RP0
.org 0x2A03
    POP16 RP0 ; dungeon_quest.c:2886      POP16 RP0
.org 0x2A05
    CALL 0x4951 ; dungeon_quest.c:2887      CALL __mul
.org 0x2A08
    MOV16 RP1,RP0 ; dungeon_quest.c:2888      MOV16 RP1,RP0
.org 0x2A0A
    POP16 RP0 ; dungeon_quest.c:2889      POP16 RP0
.org 0x2A0C
    ADD16 RP0,RP1 ; dungeon_quest.c:2890      ADD16 RP0,RP1
.org 0x2A0E
    PUSH16 RP0 ; dungeon_quest.c:2891      PUSH16 RP0
.org 0x2A10
    CALL 0x11B7 ; dungeon_quest.c:2892      CALL c_61646472657373
.org 0x2A13
    ADJSP +2 ; dungeon_quest.c:2893      ADJSP +2
.org 0x2A15
    LDI16 RP0,0x0007 ; dungeon_quest.c:2894      LDI16 RP0,0x0007
.org 0x2A19
    LDI R1,0x00 ; dungeon_quest.c:2895      LDI R1,0
.org 0x2A1C
    PUSH16 RP0 ; dungeon_quest.c:2896      PUSH16 RP0
.org 0x2A1E
    CALL 0x1210 ; dungeon_quest.c:2897      CALL c_74696C65
.org 0x2A21
    ADJSP +2 ; dungeon_quest.c:2898      ADJSP +2
.org 0x2A23
    LDI16 RP0,0xE100 ; dungeon_quest.c:2899      LDI16 RP0,0xE100
.org 0x2A27
    PUSH16 RP0 ; dungeon_quest.c:2900      PUSH16 RP0
.org 0x2A29
    LDI16 RP0,0x0002 ; dungeon_quest.c:2901      LDI16 RP0,0x0002
.org 0x2A2D
    PUSH16 RP0 ; dungeon_quest.c:2902      PUSH16 RP0
.org 0x2A2F
    LDI16 RP0,0x001B ; dungeon_quest.c:2903      LDI16 RP0,0x001B
.org 0x2A33
    PUSH16 RP0 ; dungeon_quest.c:2904      PUSH16 RP0
.org 0x2A35
    LDXI R0,[RP3+0] ; dungeon_quest.c:2905      LDXI R0,[RP3+0]
.org 0x2A38
    LDI R1,0x00 ; dungeon_quest.c:2906      LDI R1,0
.org 0x2A3B
    LDI16 RP1,0x000F ; dungeon_quest.c:2907      LDI16 RP1,0x000F
.org 0x2A3F
    ADD16 RP0,RP1 ; dungeon_quest.c:2908      ADD16 RP0,RP1
.org 0x2A41
    LDI16 RP1,0x000F ; dungeon_quest.c:2909      LDI16 RP1,0x000F
.org 0x2A45
    AND R0,R2 ; dungeon_quest.c:2910      AND R0,R2
.org 0x2A47
    AND R1,R3 ; dungeon_quest.c:2911      AND R1,R3
.org 0x2A49
    MOV16 RP1,RP0 ; dungeon_quest.c:2912      MOV16 RP1,RP0
.org 0x2A4B
    POP16 RP0 ; dungeon_quest.c:2913      POP16 RP0
.org 0x2A4D
    SUB16 RP0,RP1 ; dungeon_quest.c:2914      SUB16 RP0,RP1
.org 0x2A4F
    MOV16 RP1,RP0 ; dungeon_quest.c:2915      MOV16 RP1,RP0
.org 0x2A51
    POP16 RP0 ; dungeon_quest.c:2916      POP16 RP0
.org 0x2A53
    CALL 0x4951 ; dungeon_quest.c:2917      CALL __mul
.org 0x2A56
    MOV16 RP1,RP0 ; dungeon_quest.c:2918      MOV16 RP1,RP0
.org 0x2A58
    POP16 RP0 ; dungeon_quest.c:2919      POP16 RP0
.org 0x2A5A
    ADD16 RP0,RP1 ; dungeon_quest.c:2920      ADD16 RP0,RP1
.org 0x2A5C
    PUSH16 RP0 ; dungeon_quest.c:2921      PUSH16 RP0
.org 0x2A5E
    CALL 0x11B7 ; dungeon_quest.c:2922      CALL c_61646472657373
.org 0x2A61
    ADJSP +2 ; dungeon_quest.c:2923      ADJSP +2
.org 0x2A63
    LDI16 RP0,0x0000 ; dungeon_quest.c:2924      LDI16 RP0,0x0000
.org 0x2A67
    LDI R1,0x00 ; dungeon_quest.c:2925      LDI R1,0
.org 0x2A6A
    PUSH16 RP0 ; dungeon_quest.c:2926      PUSH16 RP0
.org 0x2A6C
    CALL 0x1210 ; dungeon_quest.c:2927      CALL c_74696C65
.org 0x2A6F
    ADJSP +2 ; dungeon_quest.c:2928      ADJSP +2
.org 0x2A71
    LDI16 RP0,0x0000 ; dungeon_quest.c:2930      LDI16 RP0,0
.org 0x2A75
    LDI16 RP1,0x000C ; dungeon_quest.c:2932      LDI16 RP1,12
.org 0x2A79
    ADD16 RP3,RP1 ; dungeon_quest.c:2933      ADD16 RP3,RP1
.org 0x2A7B
    RET ; dungeon_quest.c:2934      RET
.org 0x2A7C
    LDI16 RP1,0x000C ; dungeon_quest.c:2938      LDI16 RP1,12
.org 0x2A80
    SUB16 RP3,RP1 ; dungeon_quest.c:2939      SUB16 RP3,RP1
.org 0x2A82
    LDI16 RP1,0xA000 ; dungeon_quest.c:2940      LDI16 RP1,0xA000
.org 0x2A86
    CMP16 RP3,RP1 ; dungeon_quest.c:2941      CMP16 RP3,RP1
.org 0x2A88
    BHS +3 ; dungeon_quest.c:2942      BHS +3
.org 0x2A8A
    JMP 0x494E ; dungeon_quest.c:2943      JMP __frame_fault
.org 0x2A8D
    LDI16 RP0,0x0002 ; dungeon_quest.c:2945      LDI16 RP0,0x0002
.org 0x2A91
    LDI R1,0x00 ; dungeon_quest.c:2946      LDI R1,0
.org 0x2A94
    PUSH16 RP0 ; dungeon_quest.c:2947      PUSH16 RP0
.org 0x2A96
    LDI16 RP0,0x0001 ; dungeon_quest.c:2948      LDI16 RP0,0x0001
.org 0x2A9A
    LDI R1,0x00 ; dungeon_quest.c:2949      LDI R1,0
.org 0x2A9D
    PUSH16 RP0 ; dungeon_quest.c:2950      PUSH16 RP0
.org 0x2A9F
    LDI16 RP0,0x49C7 ; dungeon_quest.c:2951      LDI16 RP0,str_0
.org 0x2AA3
    PUSH16 RP0 ; dungeon_quest.c:2952      PUSH16 RP0
.org 0x2AA5
    CALL 0x1336 ; dungeon_quest.c:2953      CALL c_746578745F6174
.org 0x2AA8
    ADJSP +6 ; dungeon_quest.c:2954      ADJSP +6
.org 0x2AAA
    LDI16 RP0,0x0008 ; dungeon_quest.c:2955      LDI16 RP0,0x0008
.org 0x2AAE
    LDI R1,0x00 ; dungeon_quest.c:2956      LDI R1,0
.org 0x2AB1
    PUSH16 RP0 ; dungeon_quest.c:2957      PUSH16 RP0
.org 0x2AB3
    LDI16 RP0,0x0001 ; dungeon_quest.c:2958      LDI16 RP0,0x0001
.org 0x2AB7
    LDI R1,0x00 ; dungeon_quest.c:2959      LDI R1,0
.org 0x2ABA
    PUSH16 RP0 ; dungeon_quest.c:2960      PUSH16 RP0
.org 0x2ABC
    LD R0,[0x8F23] ; dungeon_quest.c:2961      LD R0,[c_6C6576656C]
.org 0x2AC0
    LDI R1,0x00 ; dungeon_quest.c:2962      LDI R1,0
.org 0x2AC3
    INC16 RP0 ; dungeon_quest.c:2963      INC16 RP0
.org 0x2AC5
    LDI R1,0x00 ; dungeon_quest.c:2964      LDI R1,0
.org 0x2AC8
    LDI R1,0x00 ; dungeon_quest.c:2965      LDI R1,0
.org 0x2ACB
    PUSH16 RP0 ; dungeon_quest.c:2966      PUSH16 RP0
.org 0x2ACD
    CALL 0x13D9 ; dungeon_quest.c:2967      CALL c_6E756D626572
.org 0x2AD0
    ADJSP +6 ; dungeon_quest.c:2968      ADJSP +6
.org 0x2AD2
    LDI16 RP0,0x000C ; dungeon_quest.c:2969      LDI16 RP0,0x000C
.org 0x2AD6
    LDI R1,0x00 ; dungeon_quest.c:2970      LDI R1,0
.org 0x2AD9
    PUSH16 RP0 ; dungeon_quest.c:2971      PUSH16 RP0
.org 0x2ADB
    LDI16 RP0,0x0001 ; dungeon_quest.c:2972      LDI16 RP0,0x0001
.org 0x2ADF
    LDI R1,0x00 ; dungeon_quest.c:2973      LDI R1,0
.org 0x2AE2
    PUSH16 RP0 ; dungeon_quest.c:2974      PUSH16 RP0
.org 0x2AE4
    LDI16 RP0,0x49CD ; dungeon_quest.c:2975      LDI16 RP0,str_1
.org 0x2AE8
    PUSH16 RP0 ; dungeon_quest.c:2976      PUSH16 RP0
.org 0x2AEA
    CALL 0x1336 ; dungeon_quest.c:2977      CALL c_746578745F6174
.org 0x2AED
    ADJSP +6 ; dungeon_quest.c:2978      ADJSP +6
.org 0x2AEF
    LDI16 RP0,0x000F ; dungeon_quest.c:2979      LDI16 RP0,0x000F
.org 0x2AF3
    LDI R1,0x00 ; dungeon_quest.c:2980      LDI R1,0
.org 0x2AF6
    PUSH16 RP0 ; dungeon_quest.c:2981      PUSH16 RP0
.org 0x2AF8
    LDI16 RP0,0x0001 ; dungeon_quest.c:2982      LDI16 RP0,0x0001
.org 0x2AFC
    LDI R1,0x00 ; dungeon_quest.c:2983      LDI R1,0
.org 0x2AFF
    PUSH16 RP0 ; dungeon_quest.c:2984      PUSH16 RP0
.org 0x2B01
    LD R0,[0x8F24] ; dungeon_quest.c:2985      LD R0,[c_6870]
.org 0x2B05
    LDI R1,0x00 ; dungeon_quest.c:2986      LDI R1,0
.org 0x2B08
    LDI R1,0x00 ; dungeon_quest.c:2987      LDI R1,0
.org 0x2B0B
    PUSH16 RP0 ; dungeon_quest.c:2988      PUSH16 RP0
.org 0x2B0D
    CALL 0x13D9 ; dungeon_quest.c:2989      CALL c_6E756D626572
.org 0x2B10
    ADJSP +6 ; dungeon_quest.c:2990      ADJSP +6
.org 0x2B12
    LDI16 RP0,0x0014 ; dungeon_quest.c:2991      LDI16 RP0,0x0014
.org 0x2B16
    LDI R1,0x00 ; dungeon_quest.c:2992      LDI R1,0
.org 0x2B19
    PUSH16 RP0 ; dungeon_quest.c:2993      PUSH16 RP0
.org 0x2B1B
    LDI16 RP0,0x0001 ; dungeon_quest.c:2994      LDI16 RP0,0x0001
.org 0x2B1F
    LDI R1,0x00 ; dungeon_quest.c:2995      LDI R1,0
.org 0x2B22
    PUSH16 RP0 ; dungeon_quest.c:2996      PUSH16 RP0
.org 0x2B24
    LDI16 RP0,0x49D0 ; dungeon_quest.c:2997      LDI16 RP0,str_2
.org 0x2B28
    PUSH16 RP0 ; dungeon_quest.c:2998      PUSH16 RP0
.org 0x2B2A
    CALL 0x1336 ; dungeon_quest.c:2999      CALL c_746578745F6174
.org 0x2B2D
    ADJSP +6 ; dungeon_quest.c:3000      ADJSP +6
.org 0x2B2F
    LDI16 RP0,0x0019 ; dungeon_quest.c:3001      LDI16 RP0,0x0019
.org 0x2B33
    LDI R1,0x00 ; dungeon_quest.c:3002      LDI R1,0
.org 0x2B36
    PUSH16 RP0 ; dungeon_quest.c:3003      PUSH16 RP0
.org 0x2B38
    LDI16 RP0,0x0001 ; dungeon_quest.c:3004      LDI16 RP0,0x0001
.org 0x2B3C
    LDI R1,0x00 ; dungeon_quest.c:3005      LDI R1,0
.org 0x2B3F
    PUSH16 RP0 ; dungeon_quest.c:3006      PUSH16 RP0
.org 0x2B41
    LD R0,[0x8F25] ; dungeon_quest.c:3007      LD R0,[c_67656D73]
.org 0x2B45
    LDI R1,0x00 ; dungeon_quest.c:3008      LDI R1,0
.org 0x2B48
    LDI R1,0x00 ; dungeon_quest.c:3009      LDI R1,0
.org 0x2B4B
    PUSH16 RP0 ; dungeon_quest.c:3010      PUSH16 RP0
.org 0x2B4D
    CALL 0x13D9 ; dungeon_quest.c:3011      CALL c_6E756D626572
.org 0x2B50
    ADJSP +6 ; dungeon_quest.c:3012      ADJSP +6
.org 0x2B52
    LDI16 RP0,0x001E ; dungeon_quest.c:3013      LDI16 RP0,0x001E
.org 0x2B56
    LDI R1,0x00 ; dungeon_quest.c:3014      LDI R1,0
.org 0x2B59
    PUSH16 RP0 ; dungeon_quest.c:3015      PUSH16 RP0
.org 0x2B5B
    LDI16 RP0,0x0001 ; dungeon_quest.c:3016      LDI16 RP0,0x0001
.org 0x2B5F
    LDI R1,0x00 ; dungeon_quest.c:3017      LDI R1,0
.org 0x2B62
    PUSH16 RP0 ; dungeon_quest.c:3018      PUSH16 RP0
.org 0x2B64
    LDI16 RP0,0x49D5 ; dungeon_quest.c:3019      LDI16 RP0,str_3
.org 0x2B68
    PUSH16 RP0 ; dungeon_quest.c:3020      PUSH16 RP0
.org 0x2B6A
    CALL 0x1336 ; dungeon_quest.c:3021      CALL c_746578745F6174
.org 0x2B6D
    ADJSP +6 ; dungeon_quest.c:3022      ADJSP +6
.org 0x2B6F
    LDI16 RP0,0x0022 ; dungeon_quest.c:3023      LDI16 RP0,0x0022
.org 0x2B73
    LDI R1,0x00 ; dungeon_quest.c:3024      LDI R1,0
.org 0x2B76
    PUSH16 RP0 ; dungeon_quest.c:3025      PUSH16 RP0
.org 0x2B78
    LDI16 RP0,0x0001 ; dungeon_quest.c:3026      LDI16 RP0,0x0001
.org 0x2B7C
    LDI R1,0x00 ; dungeon_quest.c:3027      LDI R1,0
.org 0x2B7F
    PUSH16 RP0 ; dungeon_quest.c:3028      PUSH16 RP0
.org 0x2B81
    LD R0,[0x8F26] ; dungeon_quest.c:3029      LD R0,[c_6B6579]
.org 0x2B85
    LDI R1,0x00 ; dungeon_quest.c:3030      LDI R1,0
.org 0x2B88
    LDI R1,0x00 ; dungeon_quest.c:3031      LDI R1,0
.org 0x2B8B
    PUSH16 RP0 ; dungeon_quest.c:3032      PUSH16 RP0
.org 0x2B8D
    CALL 0x13D9 ; dungeon_quest.c:3033      CALL c_6E756D626572
.org 0x2B90
    ADJSP +6 ; dungeon_quest.c:3034      ADJSP +6
.org 0x2B92
    LDI16 RP0,0x0000 ; dungeon_quest.c:3036      LDI16 RP0,0
.org 0x2B96
    LDI16 RP1,0x000C ; dungeon_quest.c:3038      LDI16 RP1,12
.org 0x2B9A
    ADD16 RP3,RP1 ; dungeon_quest.c:3039      ADD16 RP3,RP1
.org 0x2B9C
    RET ; dungeon_quest.c:3040      RET
.org 0x2B9D
    LDI16 RP1,0x000C ; dungeon_quest.c:3044      LDI16 RP1,12
.org 0x2BA1
    SUB16 RP3,RP1 ; dungeon_quest.c:3045      SUB16 RP3,RP1
.org 0x2BA3
    LDI16 RP1,0xA000 ; dungeon_quest.c:3046      LDI16 RP1,0xA000
.org 0x2BA7
    CMP16 RP3,RP1 ; dungeon_quest.c:3047      CMP16 RP3,RP1
.org 0x2BA9
    BHS +3 ; dungeon_quest.c:3048      BHS +3
.org 0x2BAB
    JMP 0x494E ; dungeon_quest.c:3049      JMP __frame_fault
.org 0x2BAE
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3050      LDS16 RP0,[SP+2]
.org 0x2BB1
    STXI [RP3+0],R0 ; dungeon_quest.c:3051      STXI [RP3+0],R0
.org 0x2BB4
    LDXI R0,[RP3+0] ; dungeon_quest.c:3053      LDXI R0,[RP3+0]
.org 0x2BB7
    LDI R1,0x00 ; dungeon_quest.c:3054      LDI R1,0
.org 0x2BBA
    LDI R1,0x00 ; dungeon_quest.c:3055      LDI R1,0
.org 0x2BBD
    ST [0x8F27],R0 ; dungeon_quest.c:3056      ST [c_7374617465+0],R0
.org 0x2BC1
    CALL 0x2053 ; dungeon_quest.c:3057      CALL c_73696C656E6365
.org 0x2BC4
    LDI16 RP0,0x0000 ; dungeon_quest.c:3058      LDI16 RP0,0x0000
.org 0x2BC8
    LDI R1,0x00 ; dungeon_quest.c:3059      LDI R1,0
.org 0x2BCB
    ST [0x8F5D],R0 ; dungeon_quest.c:3060      ST [c_696E74726F5F7469636B+0],R0
.org 0x2BCF
    CALL 0x18DD ; dungeon_quest.c:3061      CALL c_626C616E6B
.org 0x2BD2
    LDXI R0,[RP3+0] ; dungeon_quest.c:3062      LDXI R0,[RP3+0]
.org 0x2BD5
    LDI R1,0x00 ; dungeon_quest.c:3063      LDI R1,0
.org 0x2BD8
    LDI16 RP1,0x0000 ; dungeon_quest.c:3064      LDI16 RP1,0x0000
.org 0x2BDC
    CMP16 RP0,RP1 ; dungeon_quest.c:3065      CMP16 RP0,RP1
.org 0x2BDE
    BEQ +3 ; dungeon_quest.c:3066      BEQ +3
.org 0x2BE0
    JMP 0x2C94 ; dungeon_quest.c:3067      JMP L_291
.org 0x2BE3
    LDI16 RP0,0x000D ; dungeon_quest.c:3068      LDI16 RP0,0x000D
.org 0x2BE7
    LDI R1,0x00 ; dungeon_quest.c:3069      LDI R1,0
.org 0x2BEA
    PUSH16 RP0 ; dungeon_quest.c:3070      PUSH16 RP0
.org 0x2BEC
    LDI16 RP0,0x0005 ; dungeon_quest.c:3071      LDI16 RP0,0x0005
.org 0x2BF0
    LDI R1,0x00 ; dungeon_quest.c:3072      LDI R1,0
.org 0x2BF3
    PUSH16 RP0 ; dungeon_quest.c:3073      PUSH16 RP0
.org 0x2BF5
    LDI16 RP0,0x49F1 ; dungeon_quest.c:3074      LDI16 RP0,str_5
.org 0x2BF9
    PUSH16 RP0 ; dungeon_quest.c:3075      PUSH16 RP0
.org 0x2BFB
    CALL 0x1336 ; dungeon_quest.c:3076      CALL c_746578745F6174
.org 0x2BFE
    ADJSP +6 ; dungeon_quest.c:3077      ADJSP +6
.org 0x2C00
    LDI16 RP0,0x0007 ; dungeon_quest.c:3078      LDI16 RP0,0x0007
.org 0x2C04
    LDI R1,0x00 ; dungeon_quest.c:3079      LDI R1,0
.org 0x2C07
    PUSH16 RP0 ; dungeon_quest.c:3080      PUSH16 RP0
.org 0x2C09
    LDI16 RP0,0x0009 ; dungeon_quest.c:3081      LDI16 RP0,0x0009
.org 0x2C0D
    LDI R1,0x00 ; dungeon_quest.c:3082      LDI R1,0
.org 0x2C10
    PUSH16 RP0 ; dungeon_quest.c:3083      PUSH16 RP0
.org 0x2C12
    LDI16 RP0,0x49FF ; dungeon_quest.c:3084      LDI16 RP0,str_6
.org 0x2C16
    PUSH16 RP0 ; dungeon_quest.c:3085      PUSH16 RP0
.org 0x2C18
    CALL 0x1336 ; dungeon_quest.c:3086      CALL c_746578745F6174
.org 0x2C1B
    ADJSP +6 ; dungeon_quest.c:3087      ADJSP +6
.org 0x2C1D
    LDI16 RP0,0x0005 ; dungeon_quest.c:3088      LDI16 RP0,0x0005
.org 0x2C21
    LDI R1,0x00 ; dungeon_quest.c:3089      LDI R1,0
.org 0x2C24
    PUSH16 RP0 ; dungeon_quest.c:3090      PUSH16 RP0
.org 0x2C26
    LDI16 RP0,0x000C ; dungeon_quest.c:3091      LDI16 RP0,0x000C
.org 0x2C2A
    LDI R1,0x00 ; dungeon_quest.c:3092      LDI R1,0
.org 0x2C2D
    PUSH16 RP0 ; dungeon_quest.c:3093      PUSH16 RP0
.org 0x2C2F
    LDI16 RP0,0x4A17 ; dungeon_quest.c:3094      LDI16 RP0,str_7
.org 0x2C33
    PUSH16 RP0 ; dungeon_quest.c:3095      PUSH16 RP0
.org 0x2C35
    CALL 0x1336 ; dungeon_quest.c:3096      CALL c_746578745F6174
.org 0x2C38
    ADJSP +6 ; dungeon_quest.c:3097      ADJSP +6
.org 0x2C3A
    LDI16 RP0,0x0005 ; dungeon_quest.c:3098      LDI16 RP0,0x0005
.org 0x2C3E
    LDI R1,0x00 ; dungeon_quest.c:3099      LDI R1,0
.org 0x2C41
    PUSH16 RP0 ; dungeon_quest.c:3100      PUSH16 RP0
.org 0x2C43
    LDI16 RP0,0x000E ; dungeon_quest.c:3101      LDI16 RP0,0x000E
.org 0x2C47
    LDI R1,0x00 ; dungeon_quest.c:3102      LDI R1,0
.org 0x2C4A
    PUSH16 RP0 ; dungeon_quest.c:3103      PUSH16 RP0
.org 0x2C4C
    LDI16 RP0,0x4A32 ; dungeon_quest.c:3104      LDI16 RP0,str_8
.org 0x2C50
    PUSH16 RP0 ; dungeon_quest.c:3105      PUSH16 RP0
.org 0x2C52
    CALL 0x1336 ; dungeon_quest.c:3106      CALL c_746578745F6174
.org 0x2C55
    ADJSP +6 ; dungeon_quest.c:3107      ADJSP +6
.org 0x2C57
    LDI16 RP0,0x0005 ; dungeon_quest.c:3108      LDI16 RP0,0x0005
.org 0x2C5B
    LDI R1,0x00 ; dungeon_quest.c:3109      LDI R1,0
.org 0x2C5E
    PUSH16 RP0 ; dungeon_quest.c:3110      PUSH16 RP0
.org 0x2C60
    LDI16 RP0,0x0010 ; dungeon_quest.c:3111      LDI16 RP0,0x0010
.org 0x2C64
    LDI R1,0x00 ; dungeon_quest.c:3112      LDI R1,0
.org 0x2C67
    PUSH16 RP0 ; dungeon_quest.c:3113      PUSH16 RP0
.org 0x2C69
    LDI16 RP0,0x4A4D ; dungeon_quest.c:3114      LDI16 RP0,str_9
.org 0x2C6D
    PUSH16 RP0 ; dungeon_quest.c:3115      PUSH16 RP0
.org 0x2C6F
    CALL 0x1336 ; dungeon_quest.c:3116      CALL c_746578745F6174
.org 0x2C72
    ADJSP +6 ; dungeon_quest.c:3117      ADJSP +6
.org 0x2C74
    LDI16 RP0,0x0009 ; dungeon_quest.c:3118      LDI16 RP0,0x0009
.org 0x2C78
    LDI R1,0x00 ; dungeon_quest.c:3119      LDI R1,0
.org 0x2C7B
    PUSH16 RP0 ; dungeon_quest.c:3120      PUSH16 RP0
.org 0x2C7D
    LDI16 RP0,0x0014 ; dungeon_quest.c:3121      LDI16 RP0,0x0014
.org 0x2C81
    LDI R1,0x00 ; dungeon_quest.c:3122      LDI R1,0
.org 0x2C84
    PUSH16 RP0 ; dungeon_quest.c:3123      PUSH16 RP0
.org 0x2C86
    LDI16 RP0,0x4A66 ; dungeon_quest.c:3124      LDI16 RP0,str_10
.org 0x2C8A
    PUSH16 RP0 ; dungeon_quest.c:3125      PUSH16 RP0
.org 0x2C8C
    CALL 0x1336 ; dungeon_quest.c:3126      CALL c_746578745F6174
.org 0x2C8F
    ADJSP +6 ; dungeon_quest.c:3127      ADJSP +6
.org 0x2C91
    JMP 0x2D3F ; dungeon_quest.c:3129      JMP L_292
.org 0x2C94
    LDXI R0,[RP3+0] ; dungeon_quest.c:3131      LDXI R0,[RP3+0]
.org 0x2C97
    LDI R1,0x00 ; dungeon_quest.c:3132      LDI R1,0
.org 0x2C9A
    LDI16 RP1,0x0002 ; dungeon_quest.c:3133      LDI16 RP1,0x0002
.org 0x2C9E
    CMP16 RP0,RP1 ; dungeon_quest.c:3134      CMP16 RP0,RP1
.org 0x2CA0
    BEQ +3 ; dungeon_quest.c:3135      BEQ +3
.org 0x2CA2
    JMP 0x2CC5 ; dungeon_quest.c:3136      JMP L_295
.org 0x2CA5
    LDI16 RP0,0x0009 ; dungeon_quest.c:3137      LDI16 RP0,0x0009
.org 0x2CA9
    LDI R1,0x00 ; dungeon_quest.c:3138      LDI R1,0
.org 0x2CAC
    PUSH16 RP0 ; dungeon_quest.c:3139      PUSH16 RP0
.org 0x2CAE
    LDI16 RP0,0x0008 ; dungeon_quest.c:3140      LDI16 RP0,0x0008
.org 0x2CB2
    LDI R1,0x00 ; dungeon_quest.c:3141      LDI R1,0
.org 0x2CB5
    PUSH16 RP0 ; dungeon_quest.c:3142      PUSH16 RP0
.org 0x2CB7
    LDI16 RP0,0x4A7B ; dungeon_quest.c:3143      LDI16 RP0,str_11
.org 0x2CBB
    PUSH16 RP0 ; dungeon_quest.c:3144      PUSH16 RP0
.org 0x2CBD
    CALL 0x1336 ; dungeon_quest.c:3145      CALL c_746578745F6174
.org 0x2CC0
    ADJSP +6 ; dungeon_quest.c:3146      ADJSP +6
.org 0x2CC2
    JMP 0x2CE2 ; dungeon_quest.c:3147      JMP L_296
.org 0x2CC5
    LDI16 RP0,0x000C ; dungeon_quest.c:3149      LDI16 RP0,0x000C
.org 0x2CC9
    LDI R1,0x00 ; dungeon_quest.c:3150      LDI R1,0
.org 0x2CCC
    PUSH16 RP0 ; dungeon_quest.c:3151      PUSH16 RP0
.org 0x2CCE
    LDI16 RP0,0x0008 ; dungeon_quest.c:3152      LDI16 RP0,0x0008
.org 0x2CD2
    LDI R1,0x00 ; dungeon_quest.c:3153      LDI R1,0
.org 0x2CD5
    PUSH16 RP0 ; dungeon_quest.c:3154      PUSH16 RP0
.org 0x2CD7
    LDI16 RP0,0x4A94 ; dungeon_quest.c:3155      LDI16 RP0,str_12
.org 0x2CDB
    PUSH16 RP0 ; dungeon_quest.c:3156      PUSH16 RP0
.org 0x2CDD
    CALL 0x1336 ; dungeon_quest.c:3157      CALL c_746578745F6174
.org 0x2CE0
    ADJSP +6 ; dungeon_quest.c:3158      ADJSP +6
.org 0x2CE2
    LDI16 RP0,0x000C ; dungeon_quest.c:3160      LDI16 RP0,0x000C
.org 0x2CE6
    LDI R1,0x00 ; dungeon_quest.c:3161      LDI R1,0
.org 0x2CE9
    PUSH16 RP0 ; dungeon_quest.c:3162      PUSH16 RP0
.org 0x2CEB
    LDI16 RP0,0x000C ; dungeon_quest.c:3163      LDI16 RP0,0x000C
.org 0x2CEF
    LDI R1,0x00 ; dungeon_quest.c:3164      LDI R1,0
.org 0x2CF2
    PUSH16 RP0 ; dungeon_quest.c:3165      PUSH16 RP0
.org 0x2CF4
    LDI16 RP0,0x4AA5 ; dungeon_quest.c:3166      LDI16 RP0,str_13
.org 0x2CF8
    PUSH16 RP0 ; dungeon_quest.c:3167      PUSH16 RP0
.org 0x2CFA
    CALL 0x1336 ; dungeon_quest.c:3168      CALL c_746578745F6174
.org 0x2CFD
    ADJSP +6 ; dungeon_quest.c:3169      ADJSP +6
.org 0x2CFF
    LDI16 RP0,0x0018 ; dungeon_quest.c:3170      LDI16 RP0,0x0018
.org 0x2D03
    LDI R1,0x00 ; dungeon_quest.c:3171      LDI R1,0
.org 0x2D06
    PUSH16 RP0 ; dungeon_quest.c:3172      PUSH16 RP0
.org 0x2D08
    LDI16 RP0,0x000C ; dungeon_quest.c:3173      LDI16 RP0,0x000C
.org 0x2D0C
    LDI R1,0x00 ; dungeon_quest.c:3174      LDI R1,0
.org 0x2D0F
    PUSH16 RP0 ; dungeon_quest.c:3175      PUSH16 RP0
.org 0x2D11
    LD R0,[0x8F25] ; dungeon_quest.c:3176      LD R0,[c_67656D73]
.org 0x2D15
    LDI R1,0x00 ; dungeon_quest.c:3177      LDI R1,0
.org 0x2D18
    LDI R1,0x00 ; dungeon_quest.c:3178      LDI R1,0
.org 0x2D1B
    PUSH16 RP0 ; dungeon_quest.c:3179      PUSH16 RP0
.org 0x2D1D
    CALL 0x13D9 ; dungeon_quest.c:3180      CALL c_6E756D626572
.org 0x2D20
    ADJSP +6 ; dungeon_quest.c:3181      ADJSP +6
.org 0x2D22
    LDI16 RP0,0x0009 ; dungeon_quest.c:3182      LDI16 RP0,0x0009
.org 0x2D26
    LDI R1,0x00 ; dungeon_quest.c:3183      LDI R1,0
.org 0x2D29
    PUSH16 RP0 ; dungeon_quest.c:3184      PUSH16 RP0
.org 0x2D2B
    LDI16 RP0,0x0012 ; dungeon_quest.c:3185      LDI16 RP0,0x0012
.org 0x2D2F
    LDI R1,0x00 ; dungeon_quest.c:3186      LDI R1,0
.org 0x2D32
    PUSH16 RP0 ; dungeon_quest.c:3187      PUSH16 RP0
.org 0x2D34
    LDI16 RP0,0x4AB0 ; dungeon_quest.c:3188      LDI16 RP0,str_14
.org 0x2D38
    PUSH16 RP0 ; dungeon_quest.c:3189      PUSH16 RP0
.org 0x2D3A
    CALL 0x1336 ; dungeon_quest.c:3190      CALL c_746578745F6174
.org 0x2D3D
    ADJSP +6 ; dungeon_quest.c:3191      ADJSP +6
.org 0x2D3F
    LDI16 RP0,0xF100 ; dungeon_quest.c:3194      LDI16 RP0,0xF100
.org 0x2D43
    PUSH16 RP0 ; dungeon_quest.c:3195      PUSH16 RP0
.org 0x2D45
    LDI16 RP0,0x0005 ; dungeon_quest.c:3196      LDI16 RP0,0x0005
.org 0x2D49
    LDI R1,0x00 ; dungeon_quest.c:3197      LDI R1,0
.org 0x2D4C
    POP16 RP1 ; dungeon_quest.c:3198      POP16 RP1
.org 0x2D4E
    STX [RP1],R0 ; dungeon_quest.c:3199      STX [RP1],R0
.org 0x2D50
    LDI16 RP0,0x0000 ; dungeon_quest.c:3201      LDI16 RP0,0
.org 0x2D54
    LDI16 RP1,0x000C ; dungeon_quest.c:3203      LDI16 RP1,12
.org 0x2D58
    ADD16 RP3,RP1 ; dungeon_quest.c:3204      ADD16 RP3,RP1
.org 0x2D5A
    RET ; dungeon_quest.c:3205      RET
.org 0x2D5B
    LDI16 RP1,0x0008 ; dungeon_quest.c:3209      LDI16 RP1,8
.org 0x2D5F
    SUB16 RP3,RP1 ; dungeon_quest.c:3210      SUB16 RP3,RP1
.org 0x2D61
    LDI16 RP1,0xA000 ; dungeon_quest.c:3211      LDI16 RP1,0xA000
.org 0x2D65
    CMP16 RP3,RP1 ; dungeon_quest.c:3212      CMP16 RP3,RP1
.org 0x2D67
    BHS +3 ; dungeon_quest.c:3213      BHS +3
.org 0x2D69
    JMP 0x494E ; dungeon_quest.c:3214      JMP __frame_fault
.org 0x2D6C
    LDS16 RP0,[SP+4] ; dungeon_quest.c:3215      LDS16 RP0,[SP+4]
.org 0x2D6F
    STXI [RP3+0],R0 ; dungeon_quest.c:3216      STXI [RP3+0],R0
.org 0x2D72
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3217      LDS16 RP0,[SP+2]
.org 0x2D75
    STXI [RP3+1],R0 ; dungeon_quest.c:3218      STXI [RP3+1],R0
.org 0x2D78
    LDI16 RP0,0x0000 ; dungeon_quest.c:3221      LDI16 RP0,0x0000
.org 0x2D7C
    LDI R1,0x00 ; dungeon_quest.c:3222      LDI R1,0
.org 0x2D7F
    STXI [RP3+2],R0 ; dungeon_quest.c:3223      STXI [RP3+2],R0
.org 0x2D82
    LDXI R0,[RP3+2] ; dungeon_quest.c:3225      LDXI R0,[RP3+2]
.org 0x2D85
    LDI R1,0x00 ; dungeon_quest.c:3226      LDI R1,0
.org 0x2D88
    LDI16 RP1,0x0007 ; dungeon_quest.c:3227      LDI16 RP1,0x0007
.org 0x2D8C
    CMP16 RP0,RP1 ; dungeon_quest.c:3228      CMP16 RP0,RP1
.org 0x2D8E
    BLT +3 ; dungeon_quest.c:3229      BLT +3
.org 0x2D90
    JMP 0x2E3E ; dungeon_quest.c:3230      JMP L_304
.org 0x2D93
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3231      LDI16 RP0,c_6568
.org 0x2D97
    LDXI R2,[RP3+2] ; dungeon_quest.c:3232      LDXI R2,[RP3+2]
.org 0x2D9A
    LDI R3,0x00 ; dungeon_quest.c:3233      LDI R3,0
.org 0x2D9D
    ADD16 RP0,RP1 ; dungeon_quest.c:3234      ADD16 RP0,RP1
.org 0x2D9F
    LDX R0,[RP0] ; dungeon_quest.c:3235      LDX R0,[RP0]
.org 0x2DA1
    LDI R1,0x00 ; dungeon_quest.c:3236      LDI R1,0
.org 0x2DA4
    OR R0,R1 ; dungeon_quest.c:3237      OR R0,R1
.org 0x2DA6
    BNE +3 ; dungeon_quest.c:3238      BNE +3
.org 0x2DA8
    JMP 0x2DDB ; dungeon_quest.c:3239      JMP L_309
.org 0x2DAB
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3240      LDI16 RP0,c_6578
.org 0x2DAF
    LDXI R2,[RP3+2] ; dungeon_quest.c:3241      LDXI R2,[RP3+2]
.org 0x2DB2
    LDI R3,0x00 ; dungeon_quest.c:3242      LDI R3,0
.org 0x2DB5
    ADD16 RP0,RP1 ; dungeon_quest.c:3243      ADD16 RP0,RP1
.org 0x2DB7
    LDX R0,[RP0] ; dungeon_quest.c:3244      LDX R0,[RP0]
.org 0x2DB9
    LDI R1,0x00 ; dungeon_quest.c:3245      LDI R1,0
.org 0x2DBC
    LDXI R2,[RP3+0] ; dungeon_quest.c:3246      LDXI R2,[RP3+0]
.org 0x2DBF
    LDI R3,0x00 ; dungeon_quest.c:3247      LDI R3,0
.org 0x2DC2
    CMP16 RP0,RP1 ; dungeon_quest.c:3248      CMP16 RP0,RP1
.org 0x2DC4
    LDI16 RP0,0x0001 ; dungeon_quest.c:3249      LDI16 RP0,1
.org 0x2DC8
    BEQ +4 ; dungeon_quest.c:3250      BEQ +4
.org 0x2DCA
    LDI16 RP0,0x0000 ; dungeon_quest.c:3251      LDI16 RP0,0
.org 0x2DCE
    OR R0,R1 ; dungeon_quest.c:3252      OR R0,R1
.org 0x2DD0
    LDI16 RP0,0x0000 ; dungeon_quest.c:3253      LDI16 RP0,0
.org 0x2DD4
    BEQ +2 ; dungeon_quest.c:3254      BEQ +2
.org 0x2DD6
    INC16 RP0 ; dungeon_quest.c:3255      INC16 RP0
.org 0x2DD8
    JMP 0x2DDF ; dungeon_quest.c:3256      JMP L_310
.org 0x2DDB
    LDI16 RP0,0x0000 ; dungeon_quest.c:3258      LDI16 RP0,0
.org 0x2DDF
    OR R0,R1 ; dungeon_quest.c:3260      OR R0,R1
.org 0x2DE1
    BNE +3 ; dungeon_quest.c:3261      BNE +3
.org 0x2DE3
    JMP 0x2E16 ; dungeon_quest.c:3262      JMP L_307
.org 0x2DE6
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3263      LDI16 RP0,c_6579
.org 0x2DEA
    LDXI R2,[RP3+2] ; dungeon_quest.c:3264      LDXI R2,[RP3+2]
.org 0x2DED
    LDI R3,0x00 ; dungeon_quest.c:3265      LDI R3,0
.org 0x2DF0
    ADD16 RP0,RP1 ; dungeon_quest.c:3266      ADD16 RP0,RP1
.org 0x2DF2
    LDX R0,[RP0] ; dungeon_quest.c:3267      LDX R0,[RP0]
.org 0x2DF4
    LDI R1,0x00 ; dungeon_quest.c:3268      LDI R1,0
.org 0x2DF7
    LDXI R2,[RP3+1] ; dungeon_quest.c:3269      LDXI R2,[RP3+1]
.org 0x2DFA
    LDI R3,0x00 ; dungeon_quest.c:3270      LDI R3,0
.org 0x2DFD
    CMP16 RP0,RP1 ; dungeon_quest.c:3271      CMP16 RP0,RP1
.org 0x2DFF
    LDI16 RP0,0x0001 ; dungeon_quest.c:3272      LDI16 RP0,1
.org 0x2E03
    BEQ +4 ; dungeon_quest.c:3273      BEQ +4
.org 0x2E05
    LDI16 RP0,0x0000 ; dungeon_quest.c:3274      LDI16 RP0,0
.org 0x2E09
    OR R0,R1 ; dungeon_quest.c:3275      OR R0,R1
.org 0x2E0B
    LDI16 RP0,0x0000 ; dungeon_quest.c:3276      LDI16 RP0,0
.org 0x2E0F
    BEQ +2 ; dungeon_quest.c:3277      BEQ +2
.org 0x2E11
    INC16 RP0 ; dungeon_quest.c:3278      INC16 RP0
.org 0x2E13
    JMP 0x2E1A ; dungeon_quest.c:3279      JMP L_308
.org 0x2E16
    LDI16 RP0,0x0000 ; dungeon_quest.c:3281      LDI16 RP0,0
.org 0x2E1A
    OR R0,R1 ; dungeon_quest.c:3283      OR R0,R1
.org 0x2E1C
    BNE +3 ; dungeon_quest.c:3284      BNE +3
.org 0x2E1E
    JMP 0x2E2D ; dungeon_quest.c:3285      JMP L_305
.org 0x2E21
    LDXI R0,[RP3+2] ; dungeon_quest.c:3286      LDXI R0,[RP3+2]
.org 0x2E24
    LDI R1,0x00 ; dungeon_quest.c:3287      LDI R1,0
.org 0x2E27
    LDI R1,0x00 ; dungeon_quest.c:3288      LDI R1,0
.org 0x2E2A
    JMP 0x2E4C ; dungeon_quest.c:3289      JMP L_297
.org 0x2E2D
    LDXI R0,[RP3+2] ; dungeon_quest.c:3292      LDXI R0,[RP3+2]
.org 0x2E30
    LDI R1,0x00 ; dungeon_quest.c:3293      LDI R1,0
.org 0x2E33
    INC16 RP0 ; dungeon_quest.c:3294      INC16 RP0
.org 0x2E35
    LDI R1,0x00 ; dungeon_quest.c:3295      LDI R1,0
.org 0x2E38
    STXI [RP3+2],R0 ; dungeon_quest.c:3296      STXI [RP3+2],R0
.org 0x2E3B
    JMP 0x2D82 ; dungeon_quest.c:3297      JMP L_302
.org 0x2E3E
    LDI16 RP0,0x00FF ; dungeon_quest.c:3300      LDI16 RP0,0x00FF
.org 0x2E42
    LDI R1,0x00 ; dungeon_quest.c:3301      LDI R1,0
.org 0x2E45
    JMP 0x2E4C ; dungeon_quest.c:3302      JMP L_297
.org 0x2E48
    LDI16 RP0,0x0000 ; dungeon_quest.c:3304      LDI16 RP0,0
.org 0x2E4C
    LDI16 RP1,0x0008 ; dungeon_quest.c:3306      LDI16 RP1,8
.org 0x2E50
    ADD16 RP3,RP1 ; dungeon_quest.c:3307      ADD16 RP3,RP1
.org 0x2E52
    RET ; dungeon_quest.c:3308      RET
.org 0x2E53
    LDI16 RP1,0x0008 ; dungeon_quest.c:3312      LDI16 RP1,8
.org 0x2E57
    SUB16 RP3,RP1 ; dungeon_quest.c:3313      SUB16 RP3,RP1
.org 0x2E59
    LDI16 RP1,0xA000 ; dungeon_quest.c:3314      LDI16 RP1,0xA000
.org 0x2E5D
    CMP16 RP3,RP1 ; dungeon_quest.c:3315      CMP16 RP3,RP1
.org 0x2E5F
    BHS +3 ; dungeon_quest.c:3316      BHS +3
.org 0x2E61
    JMP 0x494E ; dungeon_quest.c:3317      JMP __frame_fault
.org 0x2E64
    LD R0,[0x8F58] ; dungeon_quest.c:3319      LD R0,[c_696E76756C]
.org 0x2E68
    LDI R1,0x00 ; dungeon_quest.c:3320      LDI R1,0
.org 0x2E6B
    OR R0,R1 ; dungeon_quest.c:3321      OR R0,R1
.org 0x2E6D
    BNE +3 ; dungeon_quest.c:3322      BNE +3
.org 0x2E6F
    JMP 0x2E79 ; dungeon_quest.c:3323      JMP L_314
.org 0x2E72
    LDI16 RP0,0x0000 ; dungeon_quest.c:3324      LDI16 RP0,0
.org 0x2E76
    JMP 0x2EE0 ; dungeon_quest.c:3325      JMP L_311
.org 0x2E79
    LDI16 RP0,0x002D ; dungeon_quest.c:3327      LDI16 RP0,0x002D
.org 0x2E7D
    LDI R1,0x00 ; dungeon_quest.c:3328      LDI R1,0
.org 0x2E80
    ST [0x8F58],R0 ; dungeon_quest.c:3329      ST [c_696E76756C+0],R0
.org 0x2E84
    LD R0,[0x8F24] ; dungeon_quest.c:3330      LD R0,[c_6870]
.org 0x2E88
    LDI R1,0x00 ; dungeon_quest.c:3331      LDI R1,0
.org 0x2E8B
    OR R0,R1 ; dungeon_quest.c:3332      OR R0,R1
.org 0x2E8D
    BNE +3 ; dungeon_quest.c:3333      BNE +3
.org 0x2E8F
    JMP 0x2EA2 ; dungeon_quest.c:3334      JMP L_316
.org 0x2E92
    LD R0,[0x8F24] ; dungeon_quest.c:3335      LD R0,[c_6870]
.org 0x2E96
    LDI R1,0x00 ; dungeon_quest.c:3336      LDI R1,0
.org 0x2E99
    DEC16 RP0 ; dungeon_quest.c:3337      DEC16 RP0
.org 0x2E9B
    LDI R1,0x00 ; dungeon_quest.c:3338      LDI R1,0
.org 0x2E9E
    ST [0x8F24],R0 ; dungeon_quest.c:3339      ST [c_6870+0],R0
.org 0x2EA2
    LDI16 RP0,0x0001 ; dungeon_quest.c:3341      LDI16 RP0,0x0001
.org 0x2EA6
    LDI R1,0x00 ; dungeon_quest.c:3342      LDI R1,0
.org 0x2EA9
    PUSH16 RP0 ; dungeon_quest.c:3343      PUSH16 RP0
.org 0x2EAB
    CALL 0x1E83 ; dungeon_quest.c:3344      CALL c_656666656374
.org 0x2EAE
    ADJSP +2 ; dungeon_quest.c:3345      ADJSP +2
.org 0x2EB0
    LD R0,[0x8F24] ; dungeon_quest.c:3346      LD R0,[c_6870]
.org 0x2EB4
    LDI R1,0x00 ; dungeon_quest.c:3347      LDI R1,0
.org 0x2EB7
    OR R0,R1 ; dungeon_quest.c:3348      OR R0,R1
.org 0x2EB9
    LDI16 RP0,0x0000 ; dungeon_quest.c:3349      LDI16 RP0,0
.org 0x2EBD
    BNE +2 ; dungeon_quest.c:3350      BNE +2
.org 0x2EBF
    INC16 RP0 ; dungeon_quest.c:3351      INC16 RP0
.org 0x2EC1
    OR R0,R1 ; dungeon_quest.c:3352      OR R0,R1
.org 0x2EC3
    BNE +3 ; dungeon_quest.c:3353      BNE +3
.org 0x2EC5
    JMP 0x2ED9 ; dungeon_quest.c:3354      JMP L_318
.org 0x2EC8
    LDI16 RP0,0x0003 ; dungeon_quest.c:3355      LDI16 RP0,0x0003
.org 0x2ECC
    LDI R1,0x00 ; dungeon_quest.c:3356      LDI R1,0
.org 0x2ECF
    PUSH16 RP0 ; dungeon_quest.c:3357      PUSH16 RP0
.org 0x2ED1
    CALL 0x2B9D ; dungeon_quest.c:3358      CALL c_73637265656E
.org 0x2ED4
    ADJSP +2 ; dungeon_quest.c:3359      ADJSP +2
.org 0x2ED6
    JMP 0x2EDC ; dungeon_quest.c:3360      JMP L_319
.org 0x2ED9
    CALL 0x2A7C ; dungeon_quest.c:3362      CALL c_687564
.org 0x2EDC
    LDI16 RP0,0x0000 ; dungeon_quest.c:3365      LDI16 RP0,0
.org 0x2EE0
    LDI16 RP1,0x0008 ; dungeon_quest.c:3367      LDI16 RP1,8
.org 0x2EE4
    ADD16 RP3,RP1 ; dungeon_quest.c:3368      ADD16 RP3,RP1
.org 0x2EE6
    RET ; dungeon_quest.c:3369      RET
.org 0x2EE7
    LDI16 RP1,0x000C ; dungeon_quest.c:3373      LDI16 RP1,12
.org 0x2EEB
    SUB16 RP3,RP1 ; dungeon_quest.c:3374      SUB16 RP3,RP1
.org 0x2EED
    LDI16 RP1,0xA000 ; dungeon_quest.c:3375      LDI16 RP1,0xA000
.org 0x2EF1
    CMP16 RP3,RP1 ; dungeon_quest.c:3376      CMP16 RP3,RP1
.org 0x2EF3
    BHS +3 ; dungeon_quest.c:3377      BHS +3
.org 0x2EF5
    JMP 0x494E ; dungeon_quest.c:3378      JMP __frame_fault
.org 0x2EF8
    LDS16 RP0,[SP+4] ; dungeon_quest.c:3379      LDS16 RP0,[SP+4]
.org 0x2EFB
    STXI [RP3+0],R0 ; dungeon_quest.c:3380      STXI [RP3+0],R0
.org 0x2EFE
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3381      LDS16 RP0,[SP+2]
.org 0x2F01
    STXI [RP3+1],R0 ; dungeon_quest.c:3382      STXI [RP3+1],R0
.org 0x2F04
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3389      LDI16 RP0,c_6578
.org 0x2F08
    LDXI R2,[RP3+0] ; dungeon_quest.c:3390      LDXI R2,[RP3+0]
.org 0x2F0B
    LDI R3,0x00 ; dungeon_quest.c:3391      LDI R3,0
.org 0x2F0E
    ADD16 RP0,RP1 ; dungeon_quest.c:3392      ADD16 RP0,RP1
.org 0x2F10
    LDX R0,[RP0] ; dungeon_quest.c:3393      LDX R0,[RP0]
.org 0x2F12
    LDI R1,0x00 ; dungeon_quest.c:3394      LDI R1,0
.org 0x2F15
    LDI R1,0x00 ; dungeon_quest.c:3395      LDI R1,0
.org 0x2F18
    STXI [RP3+4],R0 ; dungeon_quest.c:3396      STXI [RP3+4],R0
.org 0x2F1B
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3397      LDI16 RP0,c_6579
.org 0x2F1F
    LDXI R2,[RP3+0] ; dungeon_quest.c:3398      LDXI R2,[RP3+0]
.org 0x2F22
    LDI R3,0x00 ; dungeon_quest.c:3399      LDI R3,0
.org 0x2F25
    ADD16 RP0,RP1 ; dungeon_quest.c:3400      ADD16 RP0,RP1
.org 0x2F27
    LDX R0,[RP0] ; dungeon_quest.c:3401      LDX R0,[RP0]
.org 0x2F29
    LDI R1,0x00 ; dungeon_quest.c:3402      LDI R1,0
.org 0x2F2C
    LDI R1,0x00 ; dungeon_quest.c:3403      LDI R1,0
.org 0x2F2F
    STXI [RP3+5],R0 ; dungeon_quest.c:3404      STXI [RP3+5],R0
.org 0x2F32
    LDXI R0,[RP3+4] ; dungeon_quest.c:3405      LDXI R0,[RP3+4]
.org 0x2F35
    LDI R1,0x00 ; dungeon_quest.c:3406      LDI R1,0
.org 0x2F38
    LDI R1,0x00 ; dungeon_quest.c:3407      LDI R1,0
.org 0x2F3B
    STXI [RP3+2],R0 ; dungeon_quest.c:3408      STXI [RP3+2],R0
.org 0x2F3E
    LDXI R0,[RP3+5] ; dungeon_quest.c:3409      LDXI R0,[RP3+5]
.org 0x2F41
    LDI R1,0x00 ; dungeon_quest.c:3410      LDI R1,0
.org 0x2F44
    LDI R1,0x00 ; dungeon_quest.c:3411      LDI R1,0
.org 0x2F47
    STXI [RP3+3],R0 ; dungeon_quest.c:3412      STXI [RP3+3],R0
.org 0x2F4A
    LDXI R0,[RP3+1] ; dungeon_quest.c:3414      LDXI R0,[RP3+1]
.org 0x2F4D
    LDI R1,0x00 ; dungeon_quest.c:3415      LDI R1,0
.org 0x2F50
    LDI16 RP1,0x0010 ; dungeon_quest.c:3416      LDI16 RP1,0x0010
.org 0x2F54
    CMP16 RP0,RP1 ; dungeon_quest.c:3417      CMP16 RP0,RP1
.org 0x2F56
    BEQ +3 ; dungeon_quest.c:3418      BEQ +3
.org 0x2F58
    JMP 0x2F6C ; dungeon_quest.c:3419      JMP L_327
.org 0x2F5B
    LDXI R0,[RP3+3] ; dungeon_quest.c:3420      LDXI R0,[RP3+3]
.org 0x2F5E
    LDI R1,0x00 ; dungeon_quest.c:3421      LDI R1,0
.org 0x2F61
    DEC16 RP0 ; dungeon_quest.c:3422      DEC16 RP0
.org 0x2F63
    LDI R1,0x00 ; dungeon_quest.c:3423      LDI R1,0
.org 0x2F66
    STXI [RP3+3],R0 ; dungeon_quest.c:3424      STXI [RP3+3],R0
.org 0x2F69
    JMP 0x2FBE ; dungeon_quest.c:3425      JMP L_328
.org 0x2F6C
    LDXI R0,[RP3+1] ; dungeon_quest.c:3427      LDXI R0,[RP3+1]
.org 0x2F6F
    LDI R1,0x00 ; dungeon_quest.c:3428      LDI R1,0
.org 0x2F72
    LDI16 RP1,0x0020 ; dungeon_quest.c:3429      LDI16 RP1,0x0020
.org 0x2F76
    CMP16 RP0,RP1 ; dungeon_quest.c:3430      CMP16 RP0,RP1
.org 0x2F78
    BEQ +3 ; dungeon_quest.c:3431      BEQ +3
.org 0x2F7A
    JMP 0x2F8E ; dungeon_quest.c:3432      JMP L_329
.org 0x2F7D
    LDXI R0,[RP3+3] ; dungeon_quest.c:3433      LDXI R0,[RP3+3]
.org 0x2F80
    LDI R1,0x00 ; dungeon_quest.c:3434      LDI R1,0
.org 0x2F83
    INC16 RP0 ; dungeon_quest.c:3435      INC16 RP0
.org 0x2F85
    LDI R1,0x00 ; dungeon_quest.c:3436      LDI R1,0
.org 0x2F88
    STXI [RP3+3],R0 ; dungeon_quest.c:3437      STXI [RP3+3],R0
.org 0x2F8B
    JMP 0x2FBE ; dungeon_quest.c:3438      JMP L_330
.org 0x2F8E
    LDXI R0,[RP3+1] ; dungeon_quest.c:3440      LDXI R0,[RP3+1]
.org 0x2F91
    LDI R1,0x00 ; dungeon_quest.c:3441      LDI R1,0
.org 0x2F94
    LDI16 RP1,0x0040 ; dungeon_quest.c:3442      LDI16 RP1,0x0040
.org 0x2F98
    CMP16 RP0,RP1 ; dungeon_quest.c:3443      CMP16 RP0,RP1
.org 0x2F9A
    BEQ +3 ; dungeon_quest.c:3444      BEQ +3
.org 0x2F9C
    JMP 0x2FB0 ; dungeon_quest.c:3445      JMP L_331
.org 0x2F9F
    LDXI R0,[RP3+2] ; dungeon_quest.c:3446      LDXI R0,[RP3+2]
.org 0x2FA2
    LDI R1,0x00 ; dungeon_quest.c:3447      LDI R1,0
.org 0x2FA5
    DEC16 RP0 ; dungeon_quest.c:3448      DEC16 RP0
.org 0x2FA7
    LDI R1,0x00 ; dungeon_quest.c:3449      LDI R1,0
.org 0x2FAA
    STXI [RP3+2],R0 ; dungeon_quest.c:3450      STXI [RP3+2],R0
.org 0x2FAD
    JMP 0x2FBE ; dungeon_quest.c:3451      JMP L_332
.org 0x2FB0
    LDXI R0,[RP3+2] ; dungeon_quest.c:3453      LDXI R0,[RP3+2]
.org 0x2FB3
    LDI R1,0x00 ; dungeon_quest.c:3454      LDI R1,0
.org 0x2FB6
    INC16 RP0 ; dungeon_quest.c:3455      INC16 RP0
.org 0x2FB8
    LDI R1,0x00 ; dungeon_quest.c:3456      LDI R1,0
.org 0x2FBB
    STXI [RP3+2],R0 ; dungeon_quest.c:3457      STXI [RP3+2],R0
.org 0x2FBE
    LDXI R0,[RP3+2] ; dungeon_quest.c:3462      LDXI R0,[RP3+2]
.org 0x2FC1
    LDI R1,0x00 ; dungeon_quest.c:3463      LDI R1,0
.org 0x2FC4
    LD R2,[0x8F28] ; dungeon_quest.c:3464      LD R2,[c_7078]
.org 0x2FC8
    LDI R3,0x00 ; dungeon_quest.c:3465      LDI R3,0
.org 0x2FCB
    CMP16 RP0,RP1 ; dungeon_quest.c:3466      CMP16 RP0,RP1
.org 0x2FCD
    BEQ +3 ; dungeon_quest.c:3467      BEQ +3
.org 0x2FCF
    JMP 0x2FF8 ; dungeon_quest.c:3468      JMP L_335
.org 0x2FD2
    LDXI R0,[RP3+3] ; dungeon_quest.c:3469      LDXI R0,[RP3+3]
.org 0x2FD5
    LDI R1,0x00 ; dungeon_quest.c:3470      LDI R1,0
.org 0x2FD8
    LD R2,[0x8F29] ; dungeon_quest.c:3471      LD R2,[c_7079]
.org 0x2FDC
    LDI R3,0x00 ; dungeon_quest.c:3472      LDI R3,0
.org 0x2FDF
    CMP16 RP0,RP1 ; dungeon_quest.c:3473      CMP16 RP0,RP1
.org 0x2FE1
    LDI16 RP0,0x0001 ; dungeon_quest.c:3474      LDI16 RP0,1
.org 0x2FE5
    BEQ +4 ; dungeon_quest.c:3475      BEQ +4
.org 0x2FE7
    LDI16 RP0,0x0000 ; dungeon_quest.c:3476      LDI16 RP0,0
.org 0x2FEB
    OR R0,R1 ; dungeon_quest.c:3477      OR R0,R1
.org 0x2FED
    LDI16 RP0,0x0000 ; dungeon_quest.c:3478      LDI16 RP0,0
.org 0x2FF1
    BEQ +2 ; dungeon_quest.c:3479      BEQ +2
.org 0x2FF3
    INC16 RP0 ; dungeon_quest.c:3480      INC16 RP0
.org 0x2FF5
    JMP 0x2FFC ; dungeon_quest.c:3481      JMP L_336
.org 0x2FF8
    LDI16 RP0,0x0000 ; dungeon_quest.c:3483      LDI16 RP0,0
.org 0x2FFC
    OR R0,R1 ; dungeon_quest.c:3485      OR R0,R1
.org 0x2FFE
    BNE +3 ; dungeon_quest.c:3486      BNE +3
.org 0x3000
    JMP 0x3010 ; dungeon_quest.c:3487      JMP L_333
.org 0x3003
    CALL 0x2E53 ; dungeon_quest.c:3488      CALL c_68757274
.org 0x3006
    LDI16 RP0,0x0001 ; dungeon_quest.c:3489      LDI16 RP0,0x0001
.org 0x300A
    LDI R1,0x00 ; dungeon_quest.c:3490      LDI R1,0
.org 0x300D
    JMP 0x310E ; dungeon_quest.c:3491      JMP L_320
.org 0x3010
    LDI16 RP0,0x8BFE ; dungeon_quest.c:3495      LDI16 RP0,c_776F726C64
.org 0x3014
    PUSH16 RP0 ; dungeon_quest.c:3496      PUSH16 RP0
.org 0x3016
    LDXI R0,[RP3+2] ; dungeon_quest.c:3497      LDXI R0,[RP3+2]
.org 0x3019
    LDI R1,0x00 ; dungeon_quest.c:3498      LDI R1,0
.org 0x301C
    LDI R1,0x00 ; dungeon_quest.c:3499      LDI R1,0
.org 0x301F
    PUSH16 RP0 ; dungeon_quest.c:3500      PUSH16 RP0
.org 0x3021
    LDXI R0,[RP3+3] ; dungeon_quest.c:3501      LDXI R0,[RP3+3]
.org 0x3024
    LDI R1,0x00 ; dungeon_quest.c:3502      LDI R1,0
.org 0x3027
    LDI R1,0x00 ; dungeon_quest.c:3503      LDI R1,0
.org 0x302A
    PUSH16 RP0 ; dungeon_quest.c:3504      PUSH16 RP0
.org 0x302C
    CALL 0x1515 ; dungeon_quest.c:3505      CALL c_706F73
.org 0x302F
    ADJSP +4 ; dungeon_quest.c:3506      ADJSP +4
.org 0x3031
    MOV16 RP1,RP0 ; dungeon_quest.c:3507      MOV16 RP1,RP0
.org 0x3033
    POP16 RP0 ; dungeon_quest.c:3508      POP16 RP0
.org 0x3035
    ADD16 RP0,RP1 ; dungeon_quest.c:3509      ADD16 RP0,RP1
.org 0x3037
    LDX R0,[RP0] ; dungeon_quest.c:3510      LDX R0,[RP0]
.org 0x3039
    LDI R1,0x00 ; dungeon_quest.c:3511      LDI R1,0
.org 0x303C
    LDI16 RP1,0x002E ; dungeon_quest.c:3512      LDI16 RP1,0x002E
.org 0x3040
    CMP16 RP0,RP1 ; dungeon_quest.c:3513      CMP16 RP0,RP1
.org 0x3042
    BEQ +3 ; dungeon_quest.c:3514      BEQ +3
.org 0x3044
    JMP 0x307F ; dungeon_quest.c:3515      JMP L_340
.org 0x3047
    LDXI R0,[RP3+2] ; dungeon_quest.c:3516      LDXI R0,[RP3+2]
.org 0x304A
    LDI R1,0x00 ; dungeon_quest.c:3517      LDI R1,0
.org 0x304D
    LDI R1,0x00 ; dungeon_quest.c:3518      LDI R1,0
.org 0x3050
    PUSH16 RP0 ; dungeon_quest.c:3519      PUSH16 RP0
.org 0x3052
    LDXI R0,[RP3+3] ; dungeon_quest.c:3520      LDXI R0,[RP3+3]
.org 0x3055
    LDI R1,0x00 ; dungeon_quest.c:3521      LDI R1,0
.org 0x3058
    LDI R1,0x00 ; dungeon_quest.c:3522      LDI R1,0
.org 0x305B
    PUSH16 RP0 ; dungeon_quest.c:3523      PUSH16 RP0
.org 0x305D
    CALL 0x2D5B ; dungeon_quest.c:3524      CALL c_656E656D795F6174
.org 0x3060
    ADJSP +4 ; dungeon_quest.c:3525      ADJSP +4
.org 0x3062
    LDI16 RP1,0x00FF ; dungeon_quest.c:3526      LDI16 RP1,0x00FF
.org 0x3066
    CMP16 RP0,RP1 ; dungeon_quest.c:3527      CMP16 RP0,RP1
.org 0x3068
    LDI16 RP0,0x0001 ; dungeon_quest.c:3528      LDI16 RP0,1
.org 0x306C
    BNE +4 ; dungeon_quest.c:3529      BNE +4
.org 0x306E
    LDI16 RP0,0x0000 ; dungeon_quest.c:3530      LDI16 RP0,0
.org 0x3072
    OR R0,R1 ; dungeon_quest.c:3531      OR R0,R1
.org 0x3074
    LDI16 RP0,0x0000 ; dungeon_quest.c:3532      LDI16 RP0,0
.org 0x3078
    BEQ +2 ; dungeon_quest.c:3533      BEQ +2
.org 0x307A
    INC16 RP0 ; dungeon_quest.c:3534      INC16 RP0
.org 0x307C
    JMP 0x3083 ; dungeon_quest.c:3535      JMP L_341
.org 0x307F
    LDI16 RP0,0x0001 ; dungeon_quest.c:3537      LDI16 RP0,1
.org 0x3083
    OR R0,R1 ; dungeon_quest.c:3539      OR R0,R1
.org 0x3085
    BNE +3 ; dungeon_quest.c:3540      BNE +3
.org 0x3087
    JMP 0x3094 ; dungeon_quest.c:3541      JMP L_338
.org 0x308A
    LDI16 RP0,0x0000 ; dungeon_quest.c:3542      LDI16 RP0,0x0000
.org 0x308E
    LDI R1,0x00 ; dungeon_quest.c:3543      LDI R1,0
.org 0x3091
    JMP 0x310E ; dungeon_quest.c:3544      JMP L_320
.org 0x3094
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3547      LDI16 RP0,c_6578
.org 0x3098
    LDXI R2,[RP3+0] ; dungeon_quest.c:3548      LDXI R2,[RP3+0]
.org 0x309B
    LDI R3,0x00 ; dungeon_quest.c:3549      LDI R3,0
.org 0x309E
    ADD16 RP0,RP1 ; dungeon_quest.c:3550      ADD16 RP0,RP1
.org 0x30A0
    PUSH16 RP0 ; dungeon_quest.c:3551      PUSH16 RP0
.org 0x30A2
    LDXI R0,[RP3+2] ; dungeon_quest.c:3552      LDXI R0,[RP3+2]
.org 0x30A5
    LDI R1,0x00 ; dungeon_quest.c:3553      LDI R1,0
.org 0x30A8
    LDI R1,0x00 ; dungeon_quest.c:3554      LDI R1,0
.org 0x30AB
    POP16 RP1 ; dungeon_quest.c:3555      POP16 RP1
.org 0x30AD
    STX [RP1],R0 ; dungeon_quest.c:3556      STX [RP1],R0
.org 0x30AF
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3557      LDI16 RP0,c_6579
.org 0x30B3
    LDXI R2,[RP3+0] ; dungeon_quest.c:3558      LDXI R2,[RP3+0]
.org 0x30B6
    LDI R3,0x00 ; dungeon_quest.c:3559      LDI R3,0
.org 0x30B9
    ADD16 RP0,RP1 ; dungeon_quest.c:3560      ADD16 RP0,RP1
.org 0x30BB
    PUSH16 RP0 ; dungeon_quest.c:3561      PUSH16 RP0
.org 0x30BD
    LDXI R0,[RP3+3] ; dungeon_quest.c:3562      LDXI R0,[RP3+3]
.org 0x30C0
    LDI R1,0x00 ; dungeon_quest.c:3563      LDI R1,0
.org 0x30C3
    LDI R1,0x00 ; dungeon_quest.c:3564      LDI R1,0
.org 0x30C6
    POP16 RP1 ; dungeon_quest.c:3565      POP16 RP1
.org 0x30C8
    STX [RP1],R0 ; dungeon_quest.c:3566      STX [RP1],R0
.org 0x30CA
    LDXI R0,[RP3+4] ; dungeon_quest.c:3567      LDXI R0,[RP3+4]
.org 0x30CD
    LDI R1,0x00 ; dungeon_quest.c:3568      LDI R1,0
.org 0x30D0
    LDI R1,0x00 ; dungeon_quest.c:3569      LDI R1,0
.org 0x30D3
    PUSH16 RP0 ; dungeon_quest.c:3570      PUSH16 RP0
.org 0x30D5
    LDXI R0,[RP3+5] ; dungeon_quest.c:3571      LDXI R0,[RP3+5]
.org 0x30D8
    LDI R1,0x00 ; dungeon_quest.c:3572      LDI R1,0
.org 0x30DB
    LDI R1,0x00 ; dungeon_quest.c:3573      LDI R1,0
.org 0x30DE
    PUSH16 RP0 ; dungeon_quest.c:3574      PUSH16 RP0
.org 0x30E0
    CALL 0x1640 ; dungeon_quest.c:3575      CALL c_63656C6C
.org 0x30E3
    ADJSP +4 ; dungeon_quest.c:3576      ADJSP +4
.org 0x30E5
    LDXI R0,[RP3+2] ; dungeon_quest.c:3577      LDXI R0,[RP3+2]
.org 0x30E8
    LDI R1,0x00 ; dungeon_quest.c:3578      LDI R1,0
.org 0x30EB
    LDI R1,0x00 ; dungeon_quest.c:3579      LDI R1,0
.org 0x30EE
    PUSH16 RP0 ; dungeon_quest.c:3580      PUSH16 RP0
.org 0x30F0
    LDXI R0,[RP3+3] ; dungeon_quest.c:3581      LDXI R0,[RP3+3]
.org 0x30F3
    LDI R1,0x00 ; dungeon_quest.c:3582      LDI R1,0
.org 0x30F6
    LDI R1,0x00 ; dungeon_quest.c:3583      LDI R1,0
.org 0x30F9
    PUSH16 RP0 ; dungeon_quest.c:3584      PUSH16 RP0
.org 0x30FB
    CALL 0x1640 ; dungeon_quest.c:3585      CALL c_63656C6C
.org 0x30FE
    ADJSP +4 ; dungeon_quest.c:3586      ADJSP +4
.org 0x3100
    LDI16 RP0,0x0001 ; dungeon_quest.c:3587      LDI16 RP0,0x0001
.org 0x3104
    LDI R1,0x00 ; dungeon_quest.c:3588      LDI R1,0
.org 0x3107
    JMP 0x310E ; dungeon_quest.c:3589      JMP L_320
.org 0x310A
    LDI16 RP0,0x0000 ; dungeon_quest.c:3591      LDI16 RP0,0
.org 0x310E
    LDI16 RP1,0x000C ; dungeon_quest.c:3593      LDI16 RP1,12
.org 0x3112
    ADD16 RP3,RP1 ; dungeon_quest.c:3594      ADD16 RP3,RP1
.org 0x3114
    RET ; dungeon_quest.c:3595      RET
.org 0x3115
    LDI16 RP1,0x000B ; dungeon_quest.c:3599      LDI16 RP1,11
.org 0x3119
    SUB16 RP3,RP1 ; dungeon_quest.c:3600      SUB16 RP3,RP1
.org 0x311B
    LDI16 RP1,0xA000 ; dungeon_quest.c:3601      LDI16 RP1,0xA000
.org 0x311F
    CMP16 RP3,RP1 ; dungeon_quest.c:3602      CMP16 RP3,RP1
.org 0x3121
    BHS +3 ; dungeon_quest.c:3603      BHS +3
.org 0x3123
    JMP 0x494E ; dungeon_quest.c:3604      JMP __frame_fault
.org 0x3126
    LD R0,[0x8F43] ; dungeon_quest.c:3614      LD R0,[c_7475726E73]
.org 0x312A
    LDI R1,0x00 ; dungeon_quest.c:3615      LDI R1,0
.org 0x312D
    INC16 RP0 ; dungeon_quest.c:3616      INC16 RP0
.org 0x312F
    LDI R1,0x00 ; dungeon_quest.c:3617      LDI R1,0
.org 0x3132
    ST [0x8F43],R0 ; dungeon_quest.c:3618      ST [c_7475726E73+0],R0
.org 0x3136
    LDI16 RP0,0x0000 ; dungeon_quest.c:3620      LDI16 RP0,0x0000
.org 0x313A
    LDI R1,0x00 ; dungeon_quest.c:3621      LDI R1,0
.org 0x313D
    STXI [RP3+0],R0 ; dungeon_quest.c:3622      STXI [RP3+0],R0
.org 0x3140
    LDXI R0,[RP3+0] ; dungeon_quest.c:3624      LDXI R0,[RP3+0]
.org 0x3143
    LDI R1,0x00 ; dungeon_quest.c:3625      LDI R1,0
.org 0x3146
    LDI16 RP1,0x0007 ; dungeon_quest.c:3626      LDI16 RP1,0x0007
.org 0x314A
    CMP16 RP0,RP1 ; dungeon_quest.c:3627      CMP16 RP0,RP1
.org 0x314C
    BLT +3 ; dungeon_quest.c:3628      BLT +3
.org 0x314E
    JMP 0x3490 ; dungeon_quest.c:3629      JMP L_355
.org 0x3151
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3631      LDI16 RP0,c_6568
.org 0x3155
    LDXI R2,[RP3+0] ; dungeon_quest.c:3632      LDXI R2,[RP3+0]
.org 0x3158
    LDI R3,0x00 ; dungeon_quest.c:3633      LDI R3,0
.org 0x315B
    ADD16 RP0,RP1 ; dungeon_quest.c:3634      ADD16 RP0,RP1
.org 0x315D
    LDX R0,[RP0] ; dungeon_quest.c:3635      LDX R0,[RP0]
.org 0x315F
    LDI R1,0x00 ; dungeon_quest.c:3636      LDI R1,0
.org 0x3162
    OR R0,R1 ; dungeon_quest.c:3637      OR R0,R1
.org 0x3164
    LDI16 RP0,0x0000 ; dungeon_quest.c:3638      LDI16 RP0,0
.org 0x3168
    BNE +2 ; dungeon_quest.c:3639      BNE +2
.org 0x316A
    INC16 RP0 ; dungeon_quest.c:3640      INC16 RP0
.org 0x316C
    OR R0,R1 ; dungeon_quest.c:3641      OR R0,R1
.org 0x316E
    BNE +3 ; dungeon_quest.c:3642      BNE +3
.org 0x3170
    JMP 0x3176 ; dungeon_quest.c:3643      JMP L_357
.org 0x3173
    JMP 0x347F ; dungeon_quest.c:3644      JMP L_354
.org 0x3176
    LD R0,[0x8F28] ; dungeon_quest.c:3647      LD R0,[c_7078]
.org 0x317A
    LDI R1,0x00 ; dungeon_quest.c:3648      LDI R1,0
.org 0x317D
    PUSH16 RP0 ; dungeon_quest.c:3649      PUSH16 RP0
.org 0x317F
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3650      LDI16 RP0,c_6578
.org 0x3183
    LDXI R2,[RP3+0] ; dungeon_quest.c:3651      LDXI R2,[RP3+0]
.org 0x3186
    LDI R3,0x00 ; dungeon_quest.c:3652      LDI R3,0
.org 0x3189
    ADD16 RP0,RP1 ; dungeon_quest.c:3653      ADD16 RP0,RP1
.org 0x318B
    LDX R0,[RP0] ; dungeon_quest.c:3654      LDX R0,[RP0]
.org 0x318D
    LDI R1,0x00 ; dungeon_quest.c:3655      LDI R1,0
.org 0x3190
    MOV16 RP1,RP0 ; dungeon_quest.c:3656      MOV16 RP1,RP0
.org 0x3192
    POP16 RP0 ; dungeon_quest.c:3657      POP16 RP0
.org 0x3194
    SUB16 RP0,RP1 ; dungeon_quest.c:3658      SUB16 RP0,RP1
.org 0x3196
    STXI16 [RP3+3],RP0 ; dungeon_quest.c:3659      STXI16 [RP3+3],RP0
.org 0x3199
    LD R0,[0x8F29] ; dungeon_quest.c:3660      LD R0,[c_7079]
.org 0x319D
    LDI R1,0x00 ; dungeon_quest.c:3661      LDI R1,0
.org 0x31A0
    PUSH16 RP0 ; dungeon_quest.c:3662      PUSH16 RP0
.org 0x31A2
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3663      LDI16 RP0,c_6579
.org 0x31A6
    LDXI R2,[RP3+0] ; dungeon_quest.c:3664      LDXI R2,[RP3+0]
.org 0x31A9
    LDI R3,0x00 ; dungeon_quest.c:3665      LDI R3,0
.org 0x31AC
    ADD16 RP0,RP1 ; dungeon_quest.c:3666      ADD16 RP0,RP1
.org 0x31AE
    LDX R0,[RP0] ; dungeon_quest.c:3667      LDX R0,[RP0]
.org 0x31B0
    LDI R1,0x00 ; dungeon_quest.c:3668      LDI R1,0
.org 0x31B3
    MOV16 RP1,RP0 ; dungeon_quest.c:3669      MOV16 RP1,RP0
.org 0x31B5
    POP16 RP0 ; dungeon_quest.c:3670      POP16 RP0
.org 0x31B7
    SUB16 RP0,RP1 ; dungeon_quest.c:3671      SUB16 RP0,RP1
.org 0x31B9
    STXI16 [RP3+5],RP0 ; dungeon_quest.c:3672      STXI16 [RP3+5],RP0
.org 0x31BC
    LDXI16 RP0,[RP3+3] ; dungeon_quest.c:3673      LDXI16 RP0,[RP3+3]
.org 0x31BF
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:3674      STXI16 [RP3+7],RP0
.org 0x31C2
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:3675      LDXI16 RP0,[RP3+5]
.org 0x31C5
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:3676      STXI16 [RP3+9],RP0
.org 0x31C8
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3678      LDXI16 RP0,[RP3+7]
.org 0x31CB
    LDI16 RP1,0x0000 ; dungeon_quest.c:3679      LDI16 RP1,0x0000
.org 0x31CF
    CMP16 RP0,RP1 ; dungeon_quest.c:3680      CMP16 RP0,RP1
.org 0x31D1
    BLT +3 ; dungeon_quest.c:3681      BLT +3
.org 0x31D3
    JMP 0x31E2 ; dungeon_quest.c:3682      JMP L_359
.org 0x31D6
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3683      LDXI16 RP0,[RP3+7]
.org 0x31D9
    NOT R0 ; dungeon_quest.c:3684      NOT R0
.org 0x31DB
    NOT R1 ; dungeon_quest.c:3685      NOT R1
.org 0x31DD
    INC16 RP0 ; dungeon_quest.c:3686      INC16 RP0
.org 0x31DF
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:3687      STXI16 [RP3+7],RP0
.org 0x31E2
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3689      LDXI16 RP0,[RP3+9]
.org 0x31E5
    LDI16 RP1,0x0000 ; dungeon_quest.c:3690      LDI16 RP1,0x0000
.org 0x31E9
    CMP16 RP0,RP1 ; dungeon_quest.c:3691      CMP16 RP0,RP1
.org 0x31EB
    BLT +3 ; dungeon_quest.c:3692      BLT +3
.org 0x31ED
    JMP 0x31FC ; dungeon_quest.c:3693      JMP L_361
.org 0x31F0
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3694      LDXI16 RP0,[RP3+9]
.org 0x31F3
    NOT R0 ; dungeon_quest.c:3695      NOT R0
.org 0x31F5
    NOT R1 ; dungeon_quest.c:3696      NOT R1
.org 0x31F7
    INC16 RP0 ; dungeon_quest.c:3697      INC16 RP0
.org 0x31F9
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:3698      STXI16 [RP3+9],RP0
.org 0x31FC
    LDI16 RP0,0x0080 ; dungeon_quest.c:3701      LDI16 RP0,0x0080
.org 0x3200
    LDI R1,0x00 ; dungeon_quest.c:3702      LDI R1,0
.org 0x3203
    STXI [RP3+1],R0 ; dungeon_quest.c:3703      STXI [RP3+1],R0
.org 0x3206
    LDXI16 RP0,[RP3+3] ; dungeon_quest.c:3704      LDXI16 RP0,[RP3+3]
.org 0x3209
    LDI16 RP1,0x0000 ; dungeon_quest.c:3705      LDI16 RP1,0x0000
.org 0x320D
    CMP16 RP0,RP1 ; dungeon_quest.c:3706      CMP16 RP0,RP1
.org 0x320F
    BLT +3 ; dungeon_quest.c:3707      BLT +3
.org 0x3211
    JMP 0x321E ; dungeon_quest.c:3708      JMP L_363
.org 0x3214
    LDI16 RP0,0x0040 ; dungeon_quest.c:3709      LDI16 RP0,0x0040
.org 0x3218
    LDI R1,0x00 ; dungeon_quest.c:3710      LDI R1,0
.org 0x321B
    STXI [RP3+1],R0 ; dungeon_quest.c:3711      STXI [RP3+1],R0
.org 0x321E
    LDI16 RP0,0x0020 ; dungeon_quest.c:3713      LDI16 RP0,0x0020
.org 0x3222
    LDI R1,0x00 ; dungeon_quest.c:3714      LDI R1,0
.org 0x3225
    STXI [RP3+2],R0 ; dungeon_quest.c:3715      STXI [RP3+2],R0
.org 0x3228
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:3716      LDXI16 RP0,[RP3+5]
.org 0x322B
    LDI16 RP1,0x0000 ; dungeon_quest.c:3717      LDI16 RP1,0x0000
.org 0x322F
    CMP16 RP0,RP1 ; dungeon_quest.c:3718      CMP16 RP0,RP1
.org 0x3231
    BLT +3 ; dungeon_quest.c:3719      BLT +3
.org 0x3233
    JMP 0x3240 ; dungeon_quest.c:3720      JMP L_365
.org 0x3236
    LDI16 RP0,0x0010 ; dungeon_quest.c:3721      LDI16 RP0,0x0010
.org 0x323A
    LDI R1,0x00 ; dungeon_quest.c:3722      LDI R1,0
.org 0x323D
    STXI [RP3+2],R0 ; dungeon_quest.c:3723      STXI [RP3+2],R0
.org 0x3240
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3726      LDXI16 RP0,[RP3+7]
.org 0x3243
    LDXI16 RP1,[RP3+9] ; dungeon_quest.c:3727      LDXI16 RP1,[RP3+9]
.org 0x3246
    ADD16 RP0,RP1 ; dungeon_quest.c:3728      ADD16 RP0,RP1
.org 0x3248
    LDI16 RP1,0x0009 ; dungeon_quest.c:3729      LDI16 RP1,0x0009
.org 0x324C
    CMP16 RP0,RP1 ; dungeon_quest.c:3730      CMP16 RP0,RP1
.org 0x324E
    BLE +3 ; dungeon_quest.c:3731      BLE +3
.org 0x3250
    JMP 0x33C7 ; dungeon_quest.c:3732      JMP L_367
.org 0x3253
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3734      LDXI16 RP0,[RP3+7]
.org 0x3256
    LDXI16 RP1,[RP3+9] ; dungeon_quest.c:3735      LDXI16 RP1,[RP3+9]
.org 0x3259
    CMP16 RP0,RP1 ; dungeon_quest.c:3736      CMP16 RP0,RP1
.org 0x325B
    BGE +3 ; dungeon_quest.c:3737      BGE +3
.org 0x325D
    JMP 0x3315 ; dungeon_quest.c:3738      JMP L_370
.org 0x3260
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3739      LDXI16 RP0,[RP3+7]
.org 0x3263
    OR R0,R1 ; dungeon_quest.c:3740      OR R0,R1
.org 0x3265
    BNE +3 ; dungeon_quest.c:3741      BNE +3
.org 0x3267
    JMP 0x3292 ; dungeon_quest.c:3742      JMP L_375
.org 0x326A
    LDXI R0,[RP3+0] ; dungeon_quest.c:3743      LDXI R0,[RP3+0]
.org 0x326D
    LDI R1,0x00 ; dungeon_quest.c:3744      LDI R1,0
.org 0x3270
    LDI R1,0x00 ; dungeon_quest.c:3745      LDI R1,0
.org 0x3273
    PUSH16 RP0 ; dungeon_quest.c:3746      PUSH16 RP0
.org 0x3275
    LDXI R0,[RP3+1] ; dungeon_quest.c:3747      LDXI R0,[RP3+1]
.org 0x3278
    LDI R1,0x00 ; dungeon_quest.c:3748      LDI R1,0
.org 0x327B
    LDI R1,0x00 ; dungeon_quest.c:3749      LDI R1,0
.org 0x327E
    PUSH16 RP0 ; dungeon_quest.c:3750      PUSH16 RP0
.org 0x3280
    CALL 0x2EE7 ; dungeon_quest.c:3751      CALL c_656E656D795F73746570
.org 0x3283
    ADJSP +4 ; dungeon_quest.c:3752      ADJSP +4
.org 0x3285
    OR R0,R1 ; dungeon_quest.c:3753      OR R0,R1
.org 0x3287
    LDI16 RP0,0x0000 ; dungeon_quest.c:3754      LDI16 RP0,0
.org 0x328B
    BEQ +2 ; dungeon_quest.c:3755      BEQ +2
.org 0x328D
    INC16 RP0 ; dungeon_quest.c:3756      INC16 RP0
.org 0x328F
    JMP 0x3296 ; dungeon_quest.c:3757      JMP L_376
.org 0x3292
    LDI16 RP0,0x0000 ; dungeon_quest.c:3759      LDI16 RP0,0
.org 0x3296
    OR R0,R1 ; dungeon_quest.c:3761      OR R0,R1
.org 0x3298
    BNE +3 ; dungeon_quest.c:3762      BNE +3
.org 0x329A
    JMP 0x32B9 ; dungeon_quest.c:3763      JMP L_373
.org 0x329D
    LD R0,[0x8F27] ; dungeon_quest.c:3764      LD R0,[c_7374617465]
.org 0x32A1
    LDI R1,0x00 ; dungeon_quest.c:3765      LDI R1,0
.org 0x32A4
    LDI16 RP1,0x0001 ; dungeon_quest.c:3766      LDI16 RP1,0x0001
.org 0x32A8
    CMP16 RP0,RP1 ; dungeon_quest.c:3767      CMP16 RP0,RP1
.org 0x32AA
    BNE +3 ; dungeon_quest.c:3768      BNE +3
.org 0x32AC
    JMP 0x32B6 ; dungeon_quest.c:3769      JMP L_378
.org 0x32AF
    LDI16 RP0,0x0000 ; dungeon_quest.c:3770      LDI16 RP0,0
.org 0x32B3
    JMP 0x3494 ; dungeon_quest.c:3771      JMP L_342
.org 0x32B6
    JMP 0x347F ; dungeon_quest.c:3773      JMP L_354
.org 0x32B9
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3776      LDXI16 RP0,[RP3+9]
.org 0x32BC
    OR R0,R1 ; dungeon_quest.c:3777      OR R0,R1
.org 0x32BE
    BNE +3 ; dungeon_quest.c:3778      BNE +3
.org 0x32C0
    JMP 0x32EB ; dungeon_quest.c:3779      JMP L_382
.org 0x32C3
    LDXI R0,[RP3+0] ; dungeon_quest.c:3780      LDXI R0,[RP3+0]
.org 0x32C6
    LDI R1,0x00 ; dungeon_quest.c:3781      LDI R1,0
.org 0x32C9
    LDI R1,0x00 ; dungeon_quest.c:3782      LDI R1,0
.org 0x32CC
    PUSH16 RP0 ; dungeon_quest.c:3783      PUSH16 RP0
.org 0x32CE
    LDXI R0,[RP3+2] ; dungeon_quest.c:3784      LDXI R0,[RP3+2]
.org 0x32D1
    LDI R1,0x00 ; dungeon_quest.c:3785      LDI R1,0
.org 0x32D4
    LDI R1,0x00 ; dungeon_quest.c:3786      LDI R1,0
.org 0x32D7
    PUSH16 RP0 ; dungeon_quest.c:3787      PUSH16 RP0
.org 0x32D9
    CALL 0x2EE7 ; dungeon_quest.c:3788      CALL c_656E656D795F73746570
.org 0x32DC
    ADJSP +4 ; dungeon_quest.c:3789      ADJSP +4
.org 0x32DE
    OR R0,R1 ; dungeon_quest.c:3790      OR R0,R1
.org 0x32E0
    LDI16 RP0,0x0000 ; dungeon_quest.c:3791      LDI16 RP0,0
.org 0x32E4
    BEQ +2 ; dungeon_quest.c:3792      BEQ +2
.org 0x32E6
    INC16 RP0 ; dungeon_quest.c:3793      INC16 RP0
.org 0x32E8
    JMP 0x32EF ; dungeon_quest.c:3794      JMP L_383
.org 0x32EB
    LDI16 RP0,0x0000 ; dungeon_quest.c:3796      LDI16 RP0,0
.org 0x32EF
    OR R0,R1 ; dungeon_quest.c:3798      OR R0,R1
.org 0x32F1
    BNE +3 ; dungeon_quest.c:3799      BNE +3
.org 0x32F3
    JMP 0x3312 ; dungeon_quest.c:3800      JMP L_380
.org 0x32F6
    LD R0,[0x8F27] ; dungeon_quest.c:3801      LD R0,[c_7374617465]
.org 0x32FA
    LDI R1,0x00 ; dungeon_quest.c:3802      LDI R1,0
.org 0x32FD
    LDI16 RP1,0x0001 ; dungeon_quest.c:3803      LDI16 RP1,0x0001
.org 0x3301
    CMP16 RP0,RP1 ; dungeon_quest.c:3804      CMP16 RP0,RP1
.org 0x3303
    BNE +3 ; dungeon_quest.c:3805      BNE +3
.org 0x3305
    JMP 0x330F ; dungeon_quest.c:3806      JMP L_385
.org 0x3308
    LDI16 RP0,0x0000 ; dungeon_quest.c:3807      LDI16 RP0,0
.org 0x330C
    JMP 0x3494 ; dungeon_quest.c:3808      JMP L_342
.org 0x330F
    JMP 0x347F ; dungeon_quest.c:3810      JMP L_354
.org 0x3312
    JMP 0x33C7 ; dungeon_quest.c:3814      JMP L_371
.org 0x3315
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3817      LDXI16 RP0,[RP3+9]
.org 0x3318
    OR R0,R1 ; dungeon_quest.c:3818      OR R0,R1
.org 0x331A
    BNE +3 ; dungeon_quest.c:3819      BNE +3
.org 0x331C
    JMP 0x3347 ; dungeon_quest.c:3820      JMP L_390
.org 0x331F
    LDXI R0,[RP3+0] ; dungeon_quest.c:3821      LDXI R0,[RP3+0]
.org 0x3322
    LDI R1,0x00 ; dungeon_quest.c:3822      LDI R1,0
.org 0x3325
    LDI R1,0x00 ; dungeon_quest.c:3823      LDI R1,0
.org 0x3328
    PUSH16 RP0 ; dungeon_quest.c:3824      PUSH16 RP0
.org 0x332A
    LDXI R0,[RP3+2] ; dungeon_quest.c:3825      LDXI R0,[RP3+2]
.org 0x332D
    LDI R1,0x00 ; dungeon_quest.c:3826      LDI R1,0
.org 0x3330
    LDI R1,0x00 ; dungeon_quest.c:3827      LDI R1,0
.org 0x3333
    PUSH16 RP0 ; dungeon_quest.c:3828      PUSH16 RP0
.org 0x3335
    CALL 0x2EE7 ; dungeon_quest.c:3829      CALL c_656E656D795F73746570
.org 0x3338
    ADJSP +4 ; dungeon_quest.c:3830      ADJSP +4
.org 0x333A
    OR R0,R1 ; dungeon_quest.c:3831      OR R0,R1
.org 0x333C
    LDI16 RP0,0x0000 ; dungeon_quest.c:3832      LDI16 RP0,0
.org 0x3340
    BEQ +2 ; dungeon_quest.c:3833      BEQ +2
.org 0x3342
    INC16 RP0 ; dungeon_quest.c:3834      INC16 RP0
.org 0x3344
    JMP 0x334B ; dungeon_quest.c:3835      JMP L_391
.org 0x3347
    LDI16 RP0,0x0000 ; dungeon_quest.c:3837      LDI16 RP0,0
.org 0x334B
    OR R0,R1 ; dungeon_quest.c:3839      OR R0,R1
.org 0x334D
    BNE +3 ; dungeon_quest.c:3840      BNE +3
.org 0x334F
    JMP 0x336E ; dungeon_quest.c:3841      JMP L_388
.org 0x3352
    LD R0,[0x8F27] ; dungeon_quest.c:3842      LD R0,[c_7374617465]
.org 0x3356
    LDI R1,0x00 ; dungeon_quest.c:3843      LDI R1,0
.org 0x3359
    LDI16 RP1,0x0001 ; dungeon_quest.c:3844      LDI16 RP1,0x0001
.org 0x335D
    CMP16 RP0,RP1 ; dungeon_quest.c:3845      CMP16 RP0,RP1
.org 0x335F
    BNE +3 ; dungeon_quest.c:3846      BNE +3
.org 0x3361
    JMP 0x336B ; dungeon_quest.c:3847      JMP L_393
.org 0x3364
    LDI16 RP0,0x0000 ; dungeon_quest.c:3848      LDI16 RP0,0
.org 0x3368
    JMP 0x3494 ; dungeon_quest.c:3849      JMP L_342
.org 0x336B
    JMP 0x347F ; dungeon_quest.c:3851      JMP L_354
.org 0x336E
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3854      LDXI16 RP0,[RP3+7]
.org 0x3371
    OR R0,R1 ; dungeon_quest.c:3855      OR R0,R1
.org 0x3373
    BNE +3 ; dungeon_quest.c:3856      BNE +3
.org 0x3375
    JMP 0x33A0 ; dungeon_quest.c:3857      JMP L_397
.org 0x3378
    LDXI R0,[RP3+0] ; dungeon_quest.c:3858      LDXI R0,[RP3+0]
.org 0x337B
    LDI R1,0x00 ; dungeon_quest.c:3859      LDI R1,0
.org 0x337E
    LDI R1,0x00 ; dungeon_quest.c:3860      LDI R1,0
.org 0x3381
    PUSH16 RP0 ; dungeon_quest.c:3861      PUSH16 RP0
.org 0x3383
    LDXI R0,[RP3+1] ; dungeon_quest.c:3862      LDXI R0,[RP3+1]
.org 0x3386
    LDI R1,0x00 ; dungeon_quest.c:3863      LDI R1,0
.org 0x3389
    LDI R1,0x00 ; dungeon_quest.c:3864      LDI R1,0
.org 0x338C
    PUSH16 RP0 ; dungeon_quest.c:3865      PUSH16 RP0
.org 0x338E
    CALL 0x2EE7 ; dungeon_quest.c:3866      CALL c_656E656D795F73746570
.org 0x3391
    ADJSP +4 ; dungeon_quest.c:3867      ADJSP +4
.org 0x3393
    OR R0,R1 ; dungeon_quest.c:3868      OR R0,R1
.org 0x3395
    LDI16 RP0,0x0000 ; dungeon_quest.c:3869      LDI16 RP0,0
.org 0x3399
    BEQ +2 ; dungeon_quest.c:3870      BEQ +2
.org 0x339B
    INC16 RP0 ; dungeon_quest.c:3871      INC16 RP0
.org 0x339D
    JMP 0x33A4 ; dungeon_quest.c:3872      JMP L_398
.org 0x33A0
    LDI16 RP0,0x0000 ; dungeon_quest.c:3874      LDI16 RP0,0
.org 0x33A4
    OR R0,R1 ; dungeon_quest.c:3876      OR R0,R1
.org 0x33A6
    BNE +3 ; dungeon_quest.c:3877      BNE +3
.org 0x33A8
    JMP 0x33C7 ; dungeon_quest.c:3878      JMP L_395
.org 0x33AB
    LD R0,[0x8F27] ; dungeon_quest.c:3879      LD R0,[c_7374617465]
.org 0x33AF
    LDI R1,0x00 ; dungeon_quest.c:3880      LDI R1,0
.org 0x33B2
    LDI16 RP1,0x0001 ; dungeon_quest.c:3881      LDI16 RP1,0x0001
.org 0x33B6
    CMP16 RP0,RP1 ; dungeon_quest.c:3882      CMP16 RP0,RP1
.org 0x33B8
    BNE +3 ; dungeon_quest.c:3883      BNE +3
.org 0x33BA
    JMP 0x33C4 ; dungeon_quest.c:3884      JMP L_400
.org 0x33BD
    LDI16 RP0,0x0000 ; dungeon_quest.c:3885      LDI16 RP0,0
.org 0x33C1
    JMP 0x3494 ; dungeon_quest.c:3886      JMP L_342
.org 0x33C4
    JMP 0x347F ; dungeon_quest.c:3888      JMP L_354
.org 0x33C7
    LD R0,[0x8F43] ; dungeon_quest.c:3896      LD R0,[c_7475726E73]
.org 0x33CB
    LDI R1,0x00 ; dungeon_quest.c:3897      LDI R1,0
.org 0x33CE
    LDXI R2,[RP3+0] ; dungeon_quest.c:3898      LDXI R2,[RP3+0]
.org 0x33D1
    LDI R3,0x00 ; dungeon_quest.c:3899      LDI R3,0
.org 0x33D4
    ADD16 RP0,RP1 ; dungeon_quest.c:3900      ADD16 RP0,RP1
.org 0x33D6
    LDI16 RP1,0x0003 ; dungeon_quest.c:3901      LDI16 RP1,0x0003
.org 0x33DA
    AND R0,R2 ; dungeon_quest.c:3902      AND R0,R2
.org 0x33DC
    AND R1,R3 ; dungeon_quest.c:3903      AND R1,R3
.org 0x33DE
    LDI R1,0x00 ; dungeon_quest.c:3904      LDI R1,0
.org 0x33E1
    LDI R1,0x00 ; dungeon_quest.c:3905      LDI R1,0
.org 0x33E4
    STXI [RP3+1],R0 ; dungeon_quest.c:3906      STXI [RP3+1],R0
.org 0x33E7
    LDXI R0,[RP3+1] ; dungeon_quest.c:3907      LDXI R0,[RP3+1]
.org 0x33EA
    LDI R1,0x00 ; dungeon_quest.c:3908      LDI R1,0
.org 0x33ED
    LDI16 RP1,0x0000 ; dungeon_quest.c:3909      LDI16 RP1,0x0000
.org 0x33F1
    CMP16 RP0,RP1 ; dungeon_quest.c:3910      CMP16 RP0,RP1
.org 0x33F3
    BEQ +3 ; dungeon_quest.c:3911      BEQ +3
.org 0x33F5
    JMP 0x3405 ; dungeon_quest.c:3912      JMP L_402
.org 0x33F8
    LDI16 RP0,0x0010 ; dungeon_quest.c:3913      LDI16 RP0,0x0010
.org 0x33FC
    LDI R1,0x00 ; dungeon_quest.c:3914      LDI R1,0
.org 0x33FF
    STXI [RP3+2],R0 ; dungeon_quest.c:3915      STXI [RP3+2],R0
.org 0x3402
    JMP 0x344B ; dungeon_quest.c:3916      JMP L_403
.org 0x3405
    LDXI R0,[RP3+1] ; dungeon_quest.c:3918      LDXI R0,[RP3+1]
.org 0x3408
    LDI R1,0x00 ; dungeon_quest.c:3919      LDI R1,0
.org 0x340B
    LDI16 RP1,0x0001 ; dungeon_quest.c:3920      LDI16 RP1,0x0001
.org 0x340F
    CMP16 RP0,RP1 ; dungeon_quest.c:3921      CMP16 RP0,RP1
.org 0x3411
    BEQ +3 ; dungeon_quest.c:3922      BEQ +3
.org 0x3413
    JMP 0x3423 ; dungeon_quest.c:3923      JMP L_404
.org 0x3416
    LDI16 RP0,0x0020 ; dungeon_quest.c:3924      LDI16 RP0,0x0020
.org 0x341A
    LDI R1,0x00 ; dungeon_quest.c:3925      LDI R1,0
.org 0x341D
    STXI [RP3+2],R0 ; dungeon_quest.c:3926      STXI [RP3+2],R0
.org 0x3420
    JMP 0x344B ; dungeon_quest.c:3927      JMP L_405
.org 0x3423
    LDXI R0,[RP3+1] ; dungeon_quest.c:3929      LDXI R0,[RP3+1]
.org 0x3426
    LDI R1,0x00 ; dungeon_quest.c:3930      LDI R1,0
.org 0x3429
    LDI16 RP1,0x0002 ; dungeon_quest.c:3931      LDI16 RP1,0x0002
.org 0x342D
    CMP16 RP0,RP1 ; dungeon_quest.c:3932      CMP16 RP0,RP1
.org 0x342F
    BEQ +3 ; dungeon_quest.c:3933      BEQ +3
.org 0x3431
    JMP 0x3441 ; dungeon_quest.c:3934      JMP L_406
.org 0x3434
    LDI16 RP0,0x0040 ; dungeon_quest.c:3935      LDI16 RP0,0x0040
.org 0x3438
    LDI R1,0x00 ; dungeon_quest.c:3936      LDI R1,0
.org 0x343B
    STXI [RP3+2],R0 ; dungeon_quest.c:3937      STXI [RP3+2],R0
.org 0x343E
    JMP 0x344B ; dungeon_quest.c:3938      JMP L_407
.org 0x3441
    LDI16 RP0,0x0080 ; dungeon_quest.c:3940      LDI16 RP0,0x0080
.org 0x3445
    LDI R1,0x00 ; dungeon_quest.c:3941      LDI R1,0
.org 0x3448
    STXI [RP3+2],R0 ; dungeon_quest.c:3942      STXI [RP3+2],R0
.org 0x344B
    LDXI R0,[RP3+0] ; dungeon_quest.c:3947      LDXI R0,[RP3+0]
.org 0x344E
    LDI R1,0x00 ; dungeon_quest.c:3948      LDI R1,0
.org 0x3451
    LDI R1,0x00 ; dungeon_quest.c:3949      LDI R1,0
.org 0x3454
    PUSH16 RP0 ; dungeon_quest.c:3950      PUSH16 RP0
.org 0x3456
    LDXI R0,[RP3+2] ; dungeon_quest.c:3951      LDXI R0,[RP3+2]
.org 0x3459
    LDI R1,0x00 ; dungeon_quest.c:3952      LDI R1,0
.org 0x345C
    LDI R1,0x00 ; dungeon_quest.c:3953      LDI R1,0
.org 0x345F
    PUSH16 RP0 ; dungeon_quest.c:3954      PUSH16 RP0
.org 0x3461
    CALL 0x2EE7 ; dungeon_quest.c:3955      CALL c_656E656D795F73746570
.org 0x3464
    ADJSP +4 ; dungeon_quest.c:3956      ADJSP +4
.org 0x3466
    LD R0,[0x8F27] ; dungeon_quest.c:3957      LD R0,[c_7374617465]
.org 0x346A
    LDI R1,0x00 ; dungeon_quest.c:3958      LDI R1,0
.org 0x346D
    LDI16 RP1,0x0001 ; dungeon_quest.c:3959      LDI16 RP1,0x0001
.org 0x3471
    CMP16 RP0,RP1 ; dungeon_quest.c:3960      CMP16 RP0,RP1
.org 0x3473
    BNE +3 ; dungeon_quest.c:3961      BNE +3
.org 0x3475
    JMP 0x347F ; dungeon_quest.c:3962      JMP L_408
.org 0x3478
    LDI16 RP0,0x0000 ; dungeon_quest.c:3963      LDI16 RP0,0
.org 0x347C
    JMP 0x3494 ; dungeon_quest.c:3964      JMP L_342
.org 0x347F
    LDXI R0,[RP3+0] ; dungeon_quest.c:3969      LDXI R0,[RP3+0]
.org 0x3482
    LDI R1,0x00 ; dungeon_quest.c:3970      LDI R1,0
.org 0x3485
    INC16 RP0 ; dungeon_quest.c:3971      INC16 RP0
.org 0x3487
    LDI R1,0x00 ; dungeon_quest.c:3972      LDI R1,0
.org 0x348A
    STXI [RP3+0],R0 ; dungeon_quest.c:3973      STXI [RP3+0],R0
.org 0x348D
    JMP 0x3140 ; dungeon_quest.c:3974      JMP L_353
.org 0x3490
    LDI16 RP0,0x0000 ; dungeon_quest.c:3978      LDI16 RP0,0
.org 0x3494
    LDI16 RP1,0x000B ; dungeon_quest.c:3980      LDI16 RP1,11
.org 0x3498
    ADD16 RP3,RP1 ; dungeon_quest.c:3981      ADD16 RP3,RP1
.org 0x349A
    RET ; dungeon_quest.c:3982      RET
.org 0x349B
    LDI16 RP1,0x0017 ; dungeon_quest.c:3986      LDI16 RP1,23
.org 0x349F
    SUB16 RP3,RP1 ; dungeon_quest.c:3987      SUB16 RP3,RP1
.org 0x34A1
    LDI16 RP1,0xA000 ; dungeon_quest.c:3988      LDI16 RP1,0xA000
.org 0x34A5
    CMP16 RP3,RP1 ; dungeon_quest.c:3989      CMP16 RP3,RP1
.org 0x34A7
    BHS +3 ; dungeon_quest.c:3990      BHS +3
.org 0x34A9
    JMP 0x494E ; dungeon_quest.c:3991      JMP __frame_fault
.org 0x34AC
    LDI16 RP0,0x00FF ; dungeon_quest.c:4007      LDI16 RP0,0x00FF
.org 0x34B0
    LDI R1,0x00 ; dungeon_quest.c:4008      LDI R1,0
.org 0x34B3
    STXI [RP3+1],R0 ; dungeon_quest.c:4009      STXI [RP3+1],R0
.org 0x34B6
    LDI16 RP0,0x7FFF ; dungeon_quest.c:4010      LDI16 RP0,0x7FFF
.org 0x34BA
    STXI16 [RP3+21],RP0 ; dungeon_quest.c:4011      STXI16 [RP3+21],RP0
.org 0x34BD
    LDI16 RP0,0x0000 ; dungeon_quest.c:4012      LDI16 RP0,0x0000
.org 0x34C1
    LDI R1,0x00 ; dungeon_quest.c:4013      LDI R1,0
.org 0x34C4
    STXI [RP3+0],R0 ; dungeon_quest.c:4014      STXI [RP3+0],R0
.org 0x34C7
    LDXI R0,[RP3+0] ; dungeon_quest.c:4016      LDXI R0,[RP3+0]
.org 0x34CA
    LDI R1,0x00 ; dungeon_quest.c:4017      LDI R1,0
.org 0x34CD
    LDI16 RP1,0x0007 ; dungeon_quest.c:4018      LDI16 RP1,0x0007
.org 0x34D1
    CMP16 RP0,RP1 ; dungeon_quest.c:4019      CMP16 RP0,RP1
.org 0x34D3
    BLT +3 ; dungeon_quest.c:4020      BLT +3
.org 0x34D5
    JMP 0x37F6 ; dungeon_quest.c:4021      JMP L_430
.org 0x34D8
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4022      LDI16 RP0,c_6568
.org 0x34DC
    LDXI R2,[RP3+0] ; dungeon_quest.c:4023      LDXI R2,[RP3+0]
.org 0x34DF
    LDI R3,0x00 ; dungeon_quest.c:4024      LDI R3,0
.org 0x34E2
    ADD16 RP0,RP1 ; dungeon_quest.c:4025      ADD16 RP0,RP1
.org 0x34E4
    LDX R0,[RP0] ; dungeon_quest.c:4026      LDX R0,[RP0]
.org 0x34E6
    LDI R1,0x00 ; dungeon_quest.c:4027      LDI R1,0
.org 0x34E9
    OR R0,R1 ; dungeon_quest.c:4028      OR R0,R1
.org 0x34EB
    LDI16 RP0,0x0000 ; dungeon_quest.c:4029      LDI16 RP0,0
.org 0x34EF
    BNE +2 ; dungeon_quest.c:4030      BNE +2
.org 0x34F1
    INC16 RP0 ; dungeon_quest.c:4031      INC16 RP0
.org 0x34F3
    OR R0,R1 ; dungeon_quest.c:4032      OR R0,R1
.org 0x34F5
    BNE +3 ; dungeon_quest.c:4033      BNE +3
.org 0x34F7
    JMP 0x34FD ; dungeon_quest.c:4034      JMP L_432
.org 0x34FA
    JMP 0x37E5 ; dungeon_quest.c:4035      JMP L_429
.org 0x34FD
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4037      LDI16 RP0,c_6578
.org 0x3501
    LDXI R2,[RP3+0] ; dungeon_quest.c:4038      LDXI R2,[RP3+0]
.org 0x3504
    LDI R3,0x00 ; dungeon_quest.c:4039      LDI R3,0
.org 0x3507
    ADD16 RP0,RP1 ; dungeon_quest.c:4040      ADD16 RP0,RP1
.org 0x3509
    LDX R0,[RP0] ; dungeon_quest.c:4041      LDX R0,[RP0]
.org 0x350B
    LDI R1,0x00 ; dungeon_quest.c:4042      LDI R1,0
.org 0x350E
    LD R2,[0x8F28] ; dungeon_quest.c:4043      LD R2,[c_7078]
.org 0x3512
    LDI R3,0x00 ; dungeon_quest.c:4044      LDI R3,0
.org 0x3515
    SUB16 RP0,RP1 ; dungeon_quest.c:4045      SUB16 RP0,RP1
.org 0x3517
    STXI16 [RP3+5],RP0 ; dungeon_quest.c:4046      STXI16 [RP3+5],RP0
.org 0x351A
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4047      LDI16 RP0,c_6579
.org 0x351E
    LDXI R2,[RP3+0] ; dungeon_quest.c:4048      LDXI R2,[RP3+0]
.org 0x3521
    LDI R3,0x00 ; dungeon_quest.c:4049      LDI R3,0
.org 0x3524
    ADD16 RP0,RP1 ; dungeon_quest.c:4050      ADD16 RP0,RP1
.org 0x3526
    LDX R0,[RP0] ; dungeon_quest.c:4051      LDX R0,[RP0]
.org 0x3528
    LDI R1,0x00 ; dungeon_quest.c:4052      LDI R1,0
.org 0x352B
    LD R2,[0x8F29] ; dungeon_quest.c:4053      LD R2,[c_7079]
.org 0x352F
    LDI R3,0x00 ; dungeon_quest.c:4054      LDI R3,0
.org 0x3532
    SUB16 RP0,RP1 ; dungeon_quest.c:4055      SUB16 RP0,RP1
.org 0x3534
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:4056      STXI16 [RP3+7],RP0
.org 0x3537
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4057      LDXI16 RP0,[RP3+5]
.org 0x353A
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:4058      STXI16 [RP3+9],RP0
.org 0x353D
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4059      LDXI16 RP0,[RP3+7]
.org 0x3540
    STXI16 [RP3+11],RP0 ; dungeon_quest.c:4060      STXI16 [RP3+11],RP0
.org 0x3543
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4061      LDXI16 RP0,[RP3+9]
.org 0x3546
    LDI16 RP1,0x0000 ; dungeon_quest.c:4062      LDI16 RP1,0x0000
.org 0x354A
    CMP16 RP0,RP1 ; dungeon_quest.c:4063      CMP16 RP0,RP1
.org 0x354C
    BLT +3 ; dungeon_quest.c:4064      BLT +3
.org 0x354E
    JMP 0x355D ; dungeon_quest.c:4065      JMP L_434
.org 0x3551
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4066      LDXI16 RP0,[RP3+9]
.org 0x3554
    NOT R0 ; dungeon_quest.c:4067      NOT R0
.org 0x3556
    NOT R1 ; dungeon_quest.c:4068      NOT R1
.org 0x3558
    INC16 RP0 ; dungeon_quest.c:4069      INC16 RP0
.org 0x355A
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:4070      STXI16 [RP3+9],RP0
.org 0x355D
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4072      LDXI16 RP0,[RP3+11]
.org 0x3560
    LDI16 RP1,0x0000 ; dungeon_quest.c:4073      LDI16 RP1,0x0000
.org 0x3564
    CMP16 RP0,RP1 ; dungeon_quest.c:4074      CMP16 RP0,RP1
.org 0x3566
    BLT +3 ; dungeon_quest.c:4075      BLT +3
.org 0x3568
    JMP 0x3577 ; dungeon_quest.c:4076      JMP L_436
.org 0x356B
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4077      LDXI16 RP0,[RP3+11]
.org 0x356E
    NOT R0 ; dungeon_quest.c:4078      NOT R0
.org 0x3570
    NOT R1 ; dungeon_quest.c:4079      NOT R1
.org 0x3572
    INC16 RP0 ; dungeon_quest.c:4080      INC16 RP0
.org 0x3574
    STXI16 [RP3+11],RP0 ; dungeon_quest.c:4081      STXI16 [RP3+11],RP0
.org 0x3577
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4083      LDXI16 RP0,[RP3+9]
.org 0x357A
    LDXI16 RP1,[RP3+11] ; dungeon_quest.c:4084      LDXI16 RP1,[RP3+11]
.org 0x357D
    ADD16 RP0,RP1 ; dungeon_quest.c:4085      ADD16 RP0,RP1
.org 0x357F
    STXI16 [RP3+17],RP0 ; dungeon_quest.c:4086      STXI16 [RP3+17],RP0
.org 0x3582
    LDI16 RP0,0x0000 ; dungeon_quest.c:4087      LDI16 RP0,0x0000
.org 0x3586
    LDI R1,0x00 ; dungeon_quest.c:4088      LDI R1,0
.org 0x3589
    STXI [RP3+2],R0 ; dungeon_quest.c:4089      STXI [RP3+2],R0
.org 0x358C
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4090      LDXI16 RP0,[RP3+9]
.org 0x358F
    OR R0,R1 ; dungeon_quest.c:4091      OR R0,R1
.org 0x3591
    LDI16 RP0,0x0000 ; dungeon_quest.c:4092      LDI16 RP0,0
.org 0x3595
    BNE +2 ; dungeon_quest.c:4093      BNE +2
.org 0x3597
    INC16 RP0 ; dungeon_quest.c:4094      INC16 RP0
.org 0x3599
    OR R0,R1 ; dungeon_quest.c:4095      OR R0,R1
.org 0x359B
    BEQ +3 ; dungeon_quest.c:4096      BEQ +3
.org 0x359D
    JMP 0x35BA ; dungeon_quest.c:4097      JMP L_442
.org 0x35A0
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4098      LDXI16 RP0,[RP3+11]
.org 0x35A3
    OR R0,R1 ; dungeon_quest.c:4099      OR R0,R1
.org 0x35A5
    LDI16 RP0,0x0000 ; dungeon_quest.c:4100      LDI16 RP0,0
.org 0x35A9
    BNE +2 ; dungeon_quest.c:4101      BNE +2
.org 0x35AB
    INC16 RP0 ; dungeon_quest.c:4102      INC16 RP0
.org 0x35AD
    OR R0,R1 ; dungeon_quest.c:4103      OR R0,R1
.org 0x35AF
    LDI16 RP0,0x0000 ; dungeon_quest.c:4104      LDI16 RP0,0
.org 0x35B3
    BEQ +2 ; dungeon_quest.c:4105      BEQ +2
.org 0x35B5
    INC16 RP0 ; dungeon_quest.c:4106      INC16 RP0
.org 0x35B7
    JMP 0x35BE ; dungeon_quest.c:4107      JMP L_443
.org 0x35BA
    LDI16 RP0,0x0001 ; dungeon_quest.c:4109      LDI16 RP0,1
.org 0x35BE
    OR R0,R1 ; dungeon_quest.c:4111      OR R0,R1
.org 0x35C0
    BEQ +3 ; dungeon_quest.c:4112      BEQ +3
.org 0x35C2
    JMP 0x35E4 ; dungeon_quest.c:4113      JMP L_440
.org 0x35C5
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4114      LDXI16 RP0,[RP3+9]
.org 0x35C8
    LDXI16 RP1,[RP3+11] ; dungeon_quest.c:4115      LDXI16 RP1,[RP3+11]
.org 0x35CB
    CMP16 RP0,RP1 ; dungeon_quest.c:4116      CMP16 RP0,RP1
.org 0x35CD
    LDI16 RP0,0x0001 ; dungeon_quest.c:4117      LDI16 RP0,1
.org 0x35D1
    BEQ +4 ; dungeon_quest.c:4118      BEQ +4
.org 0x35D3
    LDI16 RP0,0x0000 ; dungeon_quest.c:4119      LDI16 RP0,0
.org 0x35D7
    OR R0,R1 ; dungeon_quest.c:4120      OR R0,R1
.org 0x35D9
    LDI16 RP0,0x0000 ; dungeon_quest.c:4121      LDI16 RP0,0
.org 0x35DD
    BEQ +2 ; dungeon_quest.c:4122      BEQ +2
.org 0x35DF
    INC16 RP0 ; dungeon_quest.c:4123      INC16 RP0
.org 0x35E1
    JMP 0x35E8 ; dungeon_quest.c:4124      JMP L_441
.org 0x35E4
    LDI16 RP0,0x0001 ; dungeon_quest.c:4126      LDI16 RP0,1
.org 0x35E8
    OR R0,R1 ; dungeon_quest.c:4128      OR R0,R1
.org 0x35EA
    BNE +3 ; dungeon_quest.c:4129      BNE +3
.org 0x35EC
    JMP 0x379D ; dungeon_quest.c:4130      JMP L_438
.org 0x35EF
    LDI16 RP0,0x0000 ; dungeon_quest.c:4131      LDI16 RP0,0x0000
.org 0x35F3
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4132      STXI16 [RP3+13],RP0
.org 0x35F6
    LDI16 RP0,0x0000 ; dungeon_quest.c:4133      LDI16 RP0,0x0000
.org 0x35FA
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4134      STXI16 [RP3+15],RP0
.org 0x35FD
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4135      LDXI16 RP0,[RP3+5]
.org 0x3600
    LDI16 RP1,0x0000 ; dungeon_quest.c:4136      LDI16 RP1,0x0000
.org 0x3604
    CMP16 RP0,RP1 ; dungeon_quest.c:4137      CMP16 RP0,RP1
.org 0x3606
    BGT +3 ; dungeon_quest.c:4138      BGT +3
.org 0x3608
    JMP 0x3612 ; dungeon_quest.c:4139      JMP L_445
.org 0x360B
    LDI16 RP0,0x0001 ; dungeon_quest.c:4140      LDI16 RP0,0x0001
.org 0x360F
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4141      STXI16 [RP3+13],RP0
.org 0x3612
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4143      LDXI16 RP0,[RP3+5]
.org 0x3615
    LDI16 RP1,0x0000 ; dungeon_quest.c:4144      LDI16 RP1,0x0000
.org 0x3619
    CMP16 RP0,RP1 ; dungeon_quest.c:4145      CMP16 RP0,RP1
.org 0x361B
    BLT +3 ; dungeon_quest.c:4146      BLT +3
.org 0x361D
    JMP 0x3627 ; dungeon_quest.c:4147      JMP L_447
.org 0x3620
    LDI16 RP0,0xFFFF ; dungeon_quest.c:4148      LDI16 RP0,0xFFFF
.org 0x3624
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4149      STXI16 [RP3+13],RP0
.org 0x3627
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4151      LDXI16 RP0,[RP3+7]
.org 0x362A
    LDI16 RP1,0x0000 ; dungeon_quest.c:4152      LDI16 RP1,0x0000
.org 0x362E
    CMP16 RP0,RP1 ; dungeon_quest.c:4153      CMP16 RP0,RP1
.org 0x3630
    BGT +3 ; dungeon_quest.c:4154      BGT +3
.org 0x3632
    JMP 0x363C ; dungeon_quest.c:4155      JMP L_449
.org 0x3635
    LDI16 RP0,0x0001 ; dungeon_quest.c:4156      LDI16 RP0,0x0001
.org 0x3639
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4157      STXI16 [RP3+15],RP0
.org 0x363C
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4159      LDXI16 RP0,[RP3+7]
.org 0x363F
    LDI16 RP1,0x0000 ; dungeon_quest.c:4160      LDI16 RP1,0x0000
.org 0x3643
    CMP16 RP0,RP1 ; dungeon_quest.c:4161      CMP16 RP0,RP1
.org 0x3645
    BLT +3 ; dungeon_quest.c:4162      BLT +3
.org 0x3647
    JMP 0x3651 ; dungeon_quest.c:4163      JMP L_451
.org 0x364A
    LDI16 RP0,0xFFFF ; dungeon_quest.c:4164      LDI16 RP0,0xFFFF
.org 0x364E
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4165      STXI16 [RP3+15],RP0
.org 0x3651
    LD R0,[0x8F28] ; dungeon_quest.c:4167      LD R0,[c_7078]
.org 0x3655
    LDI R1,0x00 ; dungeon_quest.c:4168      LDI R1,0
.org 0x3658
    LDI R1,0x00 ; dungeon_quest.c:4169      LDI R1,0
.org 0x365B
    STXI [RP3+3],R0 ; dungeon_quest.c:4170      STXI [RP3+3],R0
.org 0x365E
    LD R0,[0x8F29] ; dungeon_quest.c:4171      LD R0,[c_7079]
.org 0x3662
    LDI R1,0x00 ; dungeon_quest.c:4172      LDI R1,0
.org 0x3665
    LDI R1,0x00 ; dungeon_quest.c:4173      LDI R1,0
.org 0x3668
    STXI [RP3+4],R0 ; dungeon_quest.c:4174      STXI [RP3+4],R0
.org 0x366B
    LDI16 RP0,0x0001 ; dungeon_quest.c:4175      LDI16 RP0,0x0001
.org 0x366F
    LDI R1,0x00 ; dungeon_quest.c:4176      LDI R1,0
.org 0x3672
    STXI [RP3+2],R0 ; dungeon_quest.c:4177      STXI [RP3+2],R0
.org 0x3675
    LDXI R0,[RP3+3] ; dungeon_quest.c:4179      LDXI R0,[RP3+3]
.org 0x3678
    LDI R1,0x00 ; dungeon_quest.c:4180      LDI R1,0
.org 0x367B
    PUSH16 RP0 ; dungeon_quest.c:4181      PUSH16 RP0
.org 0x367D
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4182      LDI16 RP0,c_6578
.org 0x3681
    LDXI R2,[RP3+0] ; dungeon_quest.c:4183      LDXI R2,[RP3+0]
.org 0x3684
    LDI R3,0x00 ; dungeon_quest.c:4184      LDI R3,0
.org 0x3687
    ADD16 RP0,RP1 ; dungeon_quest.c:4185      ADD16 RP0,RP1
.org 0x3689
    LDX R0,[RP0] ; dungeon_quest.c:4186      LDX R0,[RP0]
.org 0x368B
    LDI R1,0x00 ; dungeon_quest.c:4187      LDI R1,0
.org 0x368E
    MOV16 RP1,RP0 ; dungeon_quest.c:4188      MOV16 RP1,RP0
.org 0x3690
    POP16 RP0 ; dungeon_quest.c:4189      POP16 RP0
.org 0x3692
    CMP16 RP0,RP1 ; dungeon_quest.c:4190      CMP16 RP0,RP1
.org 0x3694
    BEQ +3 ; dungeon_quest.c:4191      BEQ +3
.org 0x3696
    JMP 0x36CF ; dungeon_quest.c:4192      JMP L_457
.org 0x3699
    LDXI R0,[RP3+4] ; dungeon_quest.c:4193      LDXI R0,[RP3+4]
.org 0x369C
    LDI R1,0x00 ; dungeon_quest.c:4194      LDI R1,0
.org 0x369F
    PUSH16 RP0 ; dungeon_quest.c:4195      PUSH16 RP0
.org 0x36A1
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4196      LDI16 RP0,c_6579
.org 0x36A5
    LDXI R2,[RP3+0] ; dungeon_quest.c:4197      LDXI R2,[RP3+0]
.org 0x36A8
    LDI R3,0x00 ; dungeon_quest.c:4198      LDI R3,0
.org 0x36AB
    ADD16 RP0,RP1 ; dungeon_quest.c:4199      ADD16 RP0,RP1
.org 0x36AD
    LDX R0,[RP0] ; dungeon_quest.c:4200      LDX R0,[RP0]
.org 0x36AF
    LDI R1,0x00 ; dungeon_quest.c:4201      LDI R1,0
.org 0x36B2
    MOV16 RP1,RP0 ; dungeon_quest.c:4202      MOV16 RP1,RP0
.org 0x36B4
    POP16 RP0 ; dungeon_quest.c:4203      POP16 RP0
.org 0x36B6
    CMP16 RP0,RP1 ; dungeon_quest.c:4204      CMP16 RP0,RP1
.org 0x36B8
    LDI16 RP0,0x0001 ; dungeon_quest.c:4205      LDI16 RP0,1
.org 0x36BC
    BNE +4 ; dungeon_quest.c:4206      BNE +4
.org 0x36BE
    LDI16 RP0,0x0000 ; dungeon_quest.c:4207      LDI16 RP0,0
.org 0x36C2
    OR R0,R1 ; dungeon_quest.c:4208      OR R0,R1
.org 0x36C4
    LDI16 RP0,0x0000 ; dungeon_quest.c:4209      LDI16 RP0,0
.org 0x36C8
    BEQ +2 ; dungeon_quest.c:4210      BEQ +2
.org 0x36CA
    INC16 RP0 ; dungeon_quest.c:4211      INC16 RP0
.org 0x36CC
    JMP 0x36D3 ; dungeon_quest.c:4212      JMP L_458
.org 0x36CF
    LDI16 RP0,0x0001 ; dungeon_quest.c:4214      LDI16 RP0,1
.org 0x36D3
    OR R0,R1 ; dungeon_quest.c:4216      OR R0,R1
.org 0x36D5
    BNE +3 ; dungeon_quest.c:4217      BNE +3
.org 0x36D7
    JMP 0x379D ; dungeon_quest.c:4218      JMP L_456
.org 0x36DA
    LDXI R0,[RP3+3] ; dungeon_quest.c:4219      LDXI R0,[RP3+3]
.org 0x36DD
    LDI R1,0x00 ; dungeon_quest.c:4220      LDI R1,0
.org 0x36E0
    LDXI16 RP1,[RP3+13] ; dungeon_quest.c:4221      LDXI16 RP1,[RP3+13]
.org 0x36E3
    ADD16 RP0,RP1 ; dungeon_quest.c:4222      ADD16 RP0,RP1
.org 0x36E5
    LDI R1,0x00 ; dungeon_quest.c:4223      LDI R1,0
.org 0x36E8
    LDI R1,0x00 ; dungeon_quest.c:4224      LDI R1,0
.org 0x36EB
    STXI [RP3+3],R0 ; dungeon_quest.c:4225      STXI [RP3+3],R0
.org 0x36EE
    LDXI R0,[RP3+4] ; dungeon_quest.c:4226      LDXI R0,[RP3+4]
.org 0x36F1
    LDI R1,0x00 ; dungeon_quest.c:4227      LDI R1,0
.org 0x36F4
    LDXI16 RP1,[RP3+15] ; dungeon_quest.c:4228      LDXI16 RP1,[RP3+15]
.org 0x36F7
    ADD16 RP0,RP1 ; dungeon_quest.c:4229      ADD16 RP0,RP1
.org 0x36F9
    LDI R1,0x00 ; dungeon_quest.c:4230      LDI R1,0
.org 0x36FC
    LDI R1,0x00 ; dungeon_quest.c:4231      LDI R1,0
.org 0x36FF
    STXI [RP3+4],R0 ; dungeon_quest.c:4232      STXI [RP3+4],R0
.org 0x3702
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4233      LDI16 RP0,c_776F726C64
.org 0x3706
    PUSH16 RP0 ; dungeon_quest.c:4234      PUSH16 RP0
.org 0x3708
    LDXI R0,[RP3+3] ; dungeon_quest.c:4235      LDXI R0,[RP3+3]
.org 0x370B
    LDI R1,0x00 ; dungeon_quest.c:4236      LDI R1,0
.org 0x370E
    LDI R1,0x00 ; dungeon_quest.c:4237      LDI R1,0
.org 0x3711
    PUSH16 RP0 ; dungeon_quest.c:4238      PUSH16 RP0
.org 0x3713
    LDXI R0,[RP3+4] ; dungeon_quest.c:4239      LDXI R0,[RP3+4]
.org 0x3716
    LDI R1,0x00 ; dungeon_quest.c:4240      LDI R1,0
.org 0x3719
    LDI R1,0x00 ; dungeon_quest.c:4241      LDI R1,0
.org 0x371C
    PUSH16 RP0 ; dungeon_quest.c:4242      PUSH16 RP0
.org 0x371E
    CALL 0x1515 ; dungeon_quest.c:4243      CALL c_706F73
.org 0x3721
    ADJSP +4 ; dungeon_quest.c:4244      ADJSP +4
.org 0x3723
    MOV16 RP1,RP0 ; dungeon_quest.c:4245      MOV16 RP1,RP0
.org 0x3725
    POP16 RP0 ; dungeon_quest.c:4246      POP16 RP0
.org 0x3727
    ADD16 RP0,RP1 ; dungeon_quest.c:4247      ADD16 RP0,RP1
.org 0x3729
    LDX R0,[RP0] ; dungeon_quest.c:4248      LDX R0,[RP0]
.org 0x372B
    LDI R1,0x00 ; dungeon_quest.c:4249      LDI R1,0
.org 0x372E
    LDI16 RP1,0x0023 ; dungeon_quest.c:4250      LDI16 RP1,0x0023
.org 0x3732
    CMP16 RP0,RP1 ; dungeon_quest.c:4251      CMP16 RP0,RP1
.org 0x3734
    BNE +3 ; dungeon_quest.c:4252      BNE +3
.org 0x3736
    JMP 0x3782 ; dungeon_quest.c:4253      JMP L_462
.org 0x3739
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4254      LDI16 RP0,c_776F726C64
.org 0x373D
    PUSH16 RP0 ; dungeon_quest.c:4255      PUSH16 RP0
.org 0x373F
    LDXI R0,[RP3+3] ; dungeon_quest.c:4256      LDXI R0,[RP3+3]
.org 0x3742
    LDI R1,0x00 ; dungeon_quest.c:4257      LDI R1,0
.org 0x3745
    LDI R1,0x00 ; dungeon_quest.c:4258      LDI R1,0
.org 0x3748
    PUSH16 RP0 ; dungeon_quest.c:4259      PUSH16 RP0
.org 0x374A
    LDXI R0,[RP3+4] ; dungeon_quest.c:4260      LDXI R0,[RP3+4]
.org 0x374D
    LDI R1,0x00 ; dungeon_quest.c:4261      LDI R1,0
.org 0x3750
    LDI R1,0x00 ; dungeon_quest.c:4262      LDI R1,0
.org 0x3753
    PUSH16 RP0 ; dungeon_quest.c:4263      PUSH16 RP0
.org 0x3755
    CALL 0x1515 ; dungeon_quest.c:4264      CALL c_706F73
.org 0x3758
    ADJSP +4 ; dungeon_quest.c:4265      ADJSP +4
.org 0x375A
    MOV16 RP1,RP0 ; dungeon_quest.c:4266      MOV16 RP1,RP0
.org 0x375C
    POP16 RP0 ; dungeon_quest.c:4267      POP16 RP0
.org 0x375E
    ADD16 RP0,RP1 ; dungeon_quest.c:4268      ADD16 RP0,RP1
.org 0x3760
    LDX R0,[RP0] ; dungeon_quest.c:4269      LDX R0,[RP0]
.org 0x3762
    LDI R1,0x00 ; dungeon_quest.c:4270      LDI R1,0
.org 0x3765
    LDI16 RP1,0x0045 ; dungeon_quest.c:4271      LDI16 RP1,0x0045
.org 0x3769
    CMP16 RP0,RP1 ; dungeon_quest.c:4272      CMP16 RP0,RP1
.org 0x376B
    LDI16 RP0,0x0001 ; dungeon_quest.c:4273      LDI16 RP0,1
.org 0x376F
    BEQ +4 ; dungeon_quest.c:4274      BEQ +4
.org 0x3771
    LDI16 RP0,0x0000 ; dungeon_quest.c:4275      LDI16 RP0,0
.org 0x3775
    OR R0,R1 ; dungeon_quest.c:4276      OR R0,R1
.org 0x3777
    LDI16 RP0,0x0000 ; dungeon_quest.c:4277      LDI16 RP0,0
.org 0x377B
    BEQ +2 ; dungeon_quest.c:4278      BEQ +2
.org 0x377D
    INC16 RP0 ; dungeon_quest.c:4279      INC16 RP0
.org 0x377F
    JMP 0x3786 ; dungeon_quest.c:4280      JMP L_463
.org 0x3782
    LDI16 RP0,0x0001 ; dungeon_quest.c:4282      LDI16 RP0,1
.org 0x3786
    OR R0,R1 ; dungeon_quest.c:4284      OR R0,R1
.org 0x3788
    BNE +3 ; dungeon_quest.c:4285      BNE +3
.org 0x378A
    JMP 0x379A ; dungeon_quest.c:4286      JMP L_460
.org 0x378D
    LDI16 RP0,0x0000 ; dungeon_quest.c:4287      LDI16 RP0,0x0000
.org 0x3791
    LDI R1,0x00 ; dungeon_quest.c:4288      LDI R1,0
.org 0x3794
    STXI [RP3+2],R0 ; dungeon_quest.c:4289      STXI [RP3+2],R0
.org 0x3797
    JMP 0x379D ; dungeon_quest.c:4290      JMP L_456
.org 0x379A
    JMP 0x3675 ; dungeon_quest.c:4295      JMP L_454
.org 0x379D
    LDXI16 RP0,[RP3+17] ; dungeon_quest.c:4300      LDXI16 RP0,[RP3+17]
.org 0x37A0
    STXI16 [RP3+19],RP0 ; dungeon_quest.c:4301      STXI16 [RP3+19],RP0
.org 0x37A3
    LDXI R0,[RP3+2] ; dungeon_quest.c:4302      LDXI R0,[RP3+2]
.org 0x37A6
    LDI R1,0x00 ; dungeon_quest.c:4303      LDI R1,0
.org 0x37A9
    OR R0,R1 ; dungeon_quest.c:4304      OR R0,R1
.org 0x37AB
    LDI16 RP0,0x0000 ; dungeon_quest.c:4305      LDI16 RP0,0
.org 0x37AF
    BNE +2 ; dungeon_quest.c:4306      BNE +2
.org 0x37B1
    INC16 RP0 ; dungeon_quest.c:4307      INC16 RP0
.org 0x37B3
    OR R0,R1 ; dungeon_quest.c:4308      OR R0,R1
.org 0x37B5
    BNE +3 ; dungeon_quest.c:4309      BNE +3
.org 0x37B7
    JMP 0x37C6 ; dungeon_quest.c:4310      JMP L_465
.org 0x37BA
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4311      LDXI16 RP0,[RP3+19]
.org 0x37BD
    LDI16 RP1,0x0064 ; dungeon_quest.c:4312      LDI16 RP1,0x0064
.org 0x37C1
    ADD16 RP0,RP1 ; dungeon_quest.c:4313      ADD16 RP0,RP1
.org 0x37C3
    STXI16 [RP3+19],RP0 ; dungeon_quest.c:4314      STXI16 [RP3+19],RP0
.org 0x37C6
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4316      LDXI16 RP0,[RP3+19]
.org 0x37C9
    LDXI16 RP1,[RP3+21] ; dungeon_quest.c:4317      LDXI16 RP1,[RP3+21]
.org 0x37CC
    CMP16 RP0,RP1 ; dungeon_quest.c:4318      CMP16 RP0,RP1
.org 0x37CE
    BLT +3 ; dungeon_quest.c:4319      BLT +3
.org 0x37D0
    JMP 0x37E5 ; dungeon_quest.c:4320      JMP L_467
.org 0x37D3
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4321      LDXI16 RP0,[RP3+19]
.org 0x37D6
    STXI16 [RP3+21],RP0 ; dungeon_quest.c:4322      STXI16 [RP3+21],RP0
.org 0x37D9
    LDXI R0,[RP3+0] ; dungeon_quest.c:4323      LDXI R0,[RP3+0]
.org 0x37DC
    LDI R1,0x00 ; dungeon_quest.c:4324      LDI R1,0
.org 0x37DF
    LDI R1,0x00 ; dungeon_quest.c:4325      LDI R1,0
.org 0x37E2
    STXI [RP3+1],R0 ; dungeon_quest.c:4326      STXI [RP3+1],R0
.org 0x37E5
    LDXI R0,[RP3+0] ; dungeon_quest.c:4331      LDXI R0,[RP3+0]
.org 0x37E8
    LDI R1,0x00 ; dungeon_quest.c:4332      LDI R1,0
.org 0x37EB
    INC16 RP0 ; dungeon_quest.c:4333      INC16 RP0
.org 0x37ED
    LDI R1,0x00 ; dungeon_quest.c:4334      LDI R1,0
.org 0x37F0
    STXI [RP3+0],R0 ; dungeon_quest.c:4335      STXI [RP3+0],R0
.org 0x37F3
    JMP 0x34C7 ; dungeon_quest.c:4336      JMP L_428
.org 0x37F6
    LDXI R0,[RP3+1] ; dungeon_quest.c:4339      LDXI R0,[RP3+1]
.org 0x37F9
    LDI R1,0x00 ; dungeon_quest.c:4340      LDI R1,0
.org 0x37FC
    LDI R1,0x00 ; dungeon_quest.c:4341      LDI R1,0
.org 0x37FF
    JMP 0x3806 ; dungeon_quest.c:4342      JMP L_410
.org 0x3802
    LDI16 RP0,0x0000 ; dungeon_quest.c:4344      LDI16 RP0,0
.org 0x3806
    LDI16 RP1,0x0017 ; dungeon_quest.c:4346      LDI16 RP1,23
.org 0x380A
    ADD16 RP3,RP1 ; dungeon_quest.c:4347      ADD16 RP3,RP1
.org 0x380C
    RET ; dungeon_quest.c:4348      RET
.org 0x380D
    LDI16 RP1,0x0008 ; dungeon_quest.c:4352      LDI16 RP1,8
.org 0x3811
    SUB16 RP3,RP1 ; dungeon_quest.c:4353      SUB16 RP3,RP1
.org 0x3813
    LDI16 RP1,0xA000 ; dungeon_quest.c:4354      LDI16 RP1,0xA000
.org 0x3817
    CMP16 RP3,RP1 ; dungeon_quest.c:4355      CMP16 RP3,RP1
.org 0x3819
    BHS +3 ; dungeon_quest.c:4356      BHS +3
.org 0x381B
    JMP 0x494E ; dungeon_quest.c:4357      JMP __frame_fault
.org 0x381E
    LD R0,[0x8F55] ; dungeon_quest.c:4360      LD R0,[c_666972655F64656C6179]
.org 0x3822
    LDI R1,0x00 ; dungeon_quest.c:4361      LDI R1,0
.org 0x3825
    OR R0,R1 ; dungeon_quest.c:4362      OR R0,R1
.org 0x3827
    BNE +3 ; dungeon_quest.c:4363      BNE +3
.org 0x3829
    JMP 0x3833 ; dungeon_quest.c:4364      JMP L_474
.org 0x382C
    LDI16 RP0,0x0000 ; dungeon_quest.c:4365      LDI16 RP0,0
.org 0x3830
    JMP 0x391F ; dungeon_quest.c:4366      JMP L_470
.org 0x3833
    LDI16 RP0,0x0000 ; dungeon_quest.c:4368      LDI16 RP0,0x0000
.org 0x3837
    LDI R1,0x00 ; dungeon_quest.c:4369      LDI R1,0
.org 0x383A
    STXI [RP3+0],R0 ; dungeon_quest.c:4370      STXI [RP3+0],R0
.org 0x383D
    LDXI R0,[RP3+0] ; dungeon_quest.c:4372      LDXI R0,[RP3+0]
.org 0x3840
    LDI R1,0x00 ; dungeon_quest.c:4373      LDI R1,0
.org 0x3843
    LDI16 RP1,0x0004 ; dungeon_quest.c:4374      LDI16 RP1,0x0004
.org 0x3847
    CMP16 RP0,RP1 ; dungeon_quest.c:4375      CMP16 RP0,RP1
.org 0x3849
    BLT +3 ; dungeon_quest.c:4376      BLT +3
.org 0x384B
    JMP 0x391B ; dungeon_quest.c:4377      JMP L_479
.org 0x384E
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4378      LDI16 RP0,c_616374697665
.org 0x3852
    LDXI R2,[RP3+0] ; dungeon_quest.c:4379      LDXI R2,[RP3+0]
.org 0x3855
    LDI R3,0x00 ; dungeon_quest.c:4380      LDI R3,0
.org 0x3858
    ADD16 RP0,RP1 ; dungeon_quest.c:4381      ADD16 RP0,RP1
.org 0x385A
    LDX R0,[RP0] ; dungeon_quest.c:4382      LDX R0,[RP0]
.org 0x385C
    LDI R1,0x00 ; dungeon_quest.c:4383      LDI R1,0
.org 0x385F
    OR R0,R1 ; dungeon_quest.c:4384      OR R0,R1
.org 0x3861
    LDI16 RP0,0x0000 ; dungeon_quest.c:4385      LDI16 RP0,0
.org 0x3865
    BNE +2 ; dungeon_quest.c:4386      BNE +2
.org 0x3867
    INC16 RP0 ; dungeon_quest.c:4387      INC16 RP0
.org 0x3869
    OR R0,R1 ; dungeon_quest.c:4388      OR R0,R1
.org 0x386B
    BNE +3 ; dungeon_quest.c:4389      BNE +3
.org 0x386D
    JMP 0x390A ; dungeon_quest.c:4390      JMP L_480
.org 0x3870
    LDI16 RP0,0x8F44 ; dungeon_quest.c:4391      LDI16 RP0,c_6278
.org 0x3874
    LDXI R2,[RP3+0] ; dungeon_quest.c:4392      LDXI R2,[RP3+0]
.org 0x3877
    LDI R3,0x00 ; dungeon_quest.c:4393      LDI R3,0
.org 0x387A
    ADD16 RP0,RP1 ; dungeon_quest.c:4394      ADD16 RP0,RP1
.org 0x387C
    PUSH16 RP0 ; dungeon_quest.c:4395      PUSH16 RP0
.org 0x387E
    LD R0,[0x8F28] ; dungeon_quest.c:4396      LD R0,[c_7078]
.org 0x3882
    LDI R1,0x00 ; dungeon_quest.c:4397      LDI R1,0
.org 0x3885
    LDI R1,0x00 ; dungeon_quest.c:4398      LDI R1,0
.org 0x3888
    POP16 RP1 ; dungeon_quest.c:4399      POP16 RP1
.org 0x388A
    STX [RP1],R0 ; dungeon_quest.c:4400      STX [RP1],R0
.org 0x388C
    LDI16 RP0,0x8F48 ; dungeon_quest.c:4401      LDI16 RP0,c_6279
.org 0x3890
    LDXI R2,[RP3+0] ; dungeon_quest.c:4402      LDXI R2,[RP3+0]
.org 0x3893
    LDI R3,0x00 ; dungeon_quest.c:4403      LDI R3,0
.org 0x3896
    ADD16 RP0,RP1 ; dungeon_quest.c:4404      ADD16 RP0,RP1
.org 0x3898
    PUSH16 RP0 ; dungeon_quest.c:4405      PUSH16 RP0
.org 0x389A
    LD R0,[0x8F29] ; dungeon_quest.c:4406      LD R0,[c_7079]
.org 0x389E
    LDI R1,0x00 ; dungeon_quest.c:4407      LDI R1,0
.org 0x38A1
    LDI R1,0x00 ; dungeon_quest.c:4408      LDI R1,0
.org 0x38A4
    POP16 RP1 ; dungeon_quest.c:4409      POP16 RP1
.org 0x38A6
    STX [RP1],R0 ; dungeon_quest.c:4410      STX [RP1],R0
.org 0x38A8
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4411      LDI16 RP0,c_6264
.org 0x38AC
    LDXI R2,[RP3+0] ; dungeon_quest.c:4412      LDXI R2,[RP3+0]
.org 0x38AF
    LDI R3,0x00 ; dungeon_quest.c:4413      LDI R3,0
.org 0x38B2
    ADD16 RP0,RP1 ; dungeon_quest.c:4414      ADD16 RP0,RP1
.org 0x38B4
    PUSH16 RP0 ; dungeon_quest.c:4415      PUSH16 RP0
.org 0x38B6
    LD R0,[0x8F54] ; dungeon_quest.c:4416      LD R0,[c_666163696E67]
.org 0x38BA
    LDI R1,0x00 ; dungeon_quest.c:4417      LDI R1,0
.org 0x38BD
    LDI R1,0x00 ; dungeon_quest.c:4418      LDI R1,0
.org 0x38C0
    POP16 RP1 ; dungeon_quest.c:4419      POP16 RP1
.org 0x38C2
    STX [RP1],R0 ; dungeon_quest.c:4420      STX [RP1],R0
.org 0x38C4
    LDI16 RP0,0x8F61 ; dungeon_quest.c:4421      LDI16 RP0,c_62746172676574
.org 0x38C8
    LDXI R2,[RP3+0] ; dungeon_quest.c:4422      LDXI R2,[RP3+0]
.org 0x38CB
    LDI R3,0x00 ; dungeon_quest.c:4423      LDI R3,0
.org 0x38CE
    ADD16 RP0,RP1 ; dungeon_quest.c:4424      ADD16 RP0,RP1
.org 0x38D0
    PUSH16 RP0 ; dungeon_quest.c:4425      PUSH16 RP0
.org 0x38D2
    CALL 0x349B ; dungeon_quest.c:4426      CALL c_61696D
.org 0x38D5
    LDI R1,0x00 ; dungeon_quest.c:4427      LDI R1,0
.org 0x38D8
    POP16 RP1 ; dungeon_quest.c:4428      POP16 RP1
.org 0x38DA
    STX [RP1],R0 ; dungeon_quest.c:4429      STX [RP1],R0
.org 0x38DC
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4430      LDI16 RP0,c_616374697665
.org 0x38E0
    LDXI R2,[RP3+0] ; dungeon_quest.c:4431      LDXI R2,[RP3+0]
.org 0x38E3
    LDI R3,0x00 ; dungeon_quest.c:4432      LDI R3,0
.org 0x38E6
    ADD16 RP0,RP1 ; dungeon_quest.c:4433      ADD16 RP0,RP1
.org 0x38E8
    PUSH16 RP0 ; dungeon_quest.c:4434      PUSH16 RP0
.org 0x38EA
    LDI16 RP0,0x0001 ; dungeon_quest.c:4435      LDI16 RP0,0x0001
.org 0x38EE
    LDI R1,0x00 ; dungeon_quest.c:4436      LDI R1,0
.org 0x38F1
    POP16 RP1 ; dungeon_quest.c:4437      POP16 RP1
.org 0x38F3
    STX [RP1],R0 ; dungeon_quest.c:4438      STX [RP1],R0
.org 0x38F5
    LDI16 RP0,0x000A ; dungeon_quest.c:4439      LDI16 RP0,0x000A
.org 0x38F9
    LDI R1,0x00 ; dungeon_quest.c:4440      LDI R1,0
.org 0x38FC
    ST [0x8F55],R0 ; dungeon_quest.c:4441      ST [c_666972655F64656C6179+0],R0
.org 0x3900
    CALL 0x201B ; dungeon_quest.c:4442      CALL c_73686F74
.org 0x3903
    LDI16 RP0,0x0000 ; dungeon_quest.c:4443      LDI16 RP0,0
.org 0x3907
    JMP 0x391F ; dungeon_quest.c:4444      JMP L_470
.org 0x390A
    LDXI R0,[RP3+0] ; dungeon_quest.c:4448      LDXI R0,[RP3+0]
.org 0x390D
    LDI R1,0x00 ; dungeon_quest.c:4449      LDI R1,0
.org 0x3910
    INC16 RP0 ; dungeon_quest.c:4450      INC16 RP0
.org 0x3912
    LDI R1,0x00 ; dungeon_quest.c:4451      LDI R1,0
.org 0x3915
    STXI [RP3+0],R0 ; dungeon_quest.c:4452      STXI [RP3+0],R0
.org 0x3918
    JMP 0x383D ; dungeon_quest.c:4453      JMP L_477
.org 0x391B
    LDI16 RP0,0x0000 ; dungeon_quest.c:4457      LDI16 RP0,0
.org 0x391F
    LDI16 RP1,0x0008 ; dungeon_quest.c:4459      LDI16 RP1,8
.org 0x3923
    ADD16 RP3,RP1 ; dungeon_quest.c:4460      ADD16 RP3,RP1
.org 0x3925
    RET ; dungeon_quest.c:4461      RET
.org 0x3926
    LDI16 RP1,0x000C ; dungeon_quest.c:4465      LDI16 RP1,12
.org 0x392A
    SUB16 RP3,RP1 ; dungeon_quest.c:4466      SUB16 RP3,RP1
.org 0x392C
    LDI16 RP1,0xA000 ; dungeon_quest.c:4467      LDI16 RP1,0xA000
.org 0x3930
    CMP16 RP3,RP1 ; dungeon_quest.c:4468      CMP16 RP3,RP1
.org 0x3932
    BHS +3 ; dungeon_quest.c:4469      BHS +3
.org 0x3934
    JMP 0x494E ; dungeon_quest.c:4470      JMP __frame_fault
.org 0x3937
    LDI16 RP0,0x0000 ; dungeon_quest.c:4480      LDI16 RP0,0x0000
.org 0x393B
    LDI R1,0x00 ; dungeon_quest.c:4481      LDI R1,0
.org 0x393E
    STXI [RP3+0],R0 ; dungeon_quest.c:4482      STXI [RP3+0],R0
.org 0x3941
    LDXI R0,[RP3+0] ; dungeon_quest.c:4484      LDXI R0,[RP3+0]
.org 0x3944
    LDI R1,0x00 ; dungeon_quest.c:4485      LDI R1,0
.org 0x3947
    LDI16 RP1,0x0004 ; dungeon_quest.c:4486      LDI16 RP1,0x0004
.org 0x394B
    CMP16 RP0,RP1 ; dungeon_quest.c:4487      CMP16 RP0,RP1
.org 0x394D
    BLT +3 ; dungeon_quest.c:4488      BLT +3
.org 0x394F
    JMP 0x3F96 ; dungeon_quest.c:4489      JMP L_496
.org 0x3952
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4491      LDI16 RP0,c_616374697665
.org 0x3956
    LDXI R2,[RP3+0] ; dungeon_quest.c:4492      LDXI R2,[RP3+0]
.org 0x3959
    LDI R3,0x00 ; dungeon_quest.c:4493      LDI R3,0
.org 0x395C
    ADD16 RP0,RP1 ; dungeon_quest.c:4494      ADD16 RP0,RP1
.org 0x395E
    LDX R0,[RP0] ; dungeon_quest.c:4495      LDX R0,[RP0]
.org 0x3960
    LDI R1,0x00 ; dungeon_quest.c:4496      LDI R1,0
.org 0x3963
    OR R0,R1 ; dungeon_quest.c:4497      OR R0,R1
.org 0x3965
    LDI16 RP0,0x0000 ; dungeon_quest.c:4498      LDI16 RP0,0
.org 0x3969
    BNE +2 ; dungeon_quest.c:4499      BNE +2
.org 0x396B
    INC16 RP0 ; dungeon_quest.c:4500      INC16 RP0
.org 0x396D
    OR R0,R1 ; dungeon_quest.c:4501      OR R0,R1
.org 0x396F
    BNE +3 ; dungeon_quest.c:4502      BNE +3
.org 0x3971
    JMP 0x3977 ; dungeon_quest.c:4503      JMP L_498
.org 0x3974
    JMP 0x3F85 ; dungeon_quest.c:4504      JMP L_495
.org 0x3977
    LDI16 RP0,0x8F44 ; dungeon_quest.c:4507      LDI16 RP0,c_6278
.org 0x397B
    LDXI R2,[RP3+0] ; dungeon_quest.c:4508      LDXI R2,[RP3+0]
.org 0x397E
    LDI R3,0x00 ; dungeon_quest.c:4509      LDI R3,0
.org 0x3981
    ADD16 RP0,RP1 ; dungeon_quest.c:4510      ADD16 RP0,RP1
.org 0x3983
    LDX R0,[RP0] ; dungeon_quest.c:4511      LDX R0,[RP0]
.org 0x3985
    LDI R1,0x00 ; dungeon_quest.c:4512      LDI R1,0
.org 0x3988
    LDI R1,0x00 ; dungeon_quest.c:4513      LDI R1,0
.org 0x398B
    STXI [RP3+3],R0 ; dungeon_quest.c:4514      STXI [RP3+3],R0
.org 0x398E
    LDI16 RP0,0x8F48 ; dungeon_quest.c:4515      LDI16 RP0,c_6279
.org 0x3992
    LDXI R2,[RP3+0] ; dungeon_quest.c:4516      LDXI R2,[RP3+0]
.org 0x3995
    LDI R3,0x00 ; dungeon_quest.c:4517      LDI R3,0
.org 0x3998
    ADD16 RP0,RP1 ; dungeon_quest.c:4518      ADD16 RP0,RP1
.org 0x399A
    LDX R0,[RP0] ; dungeon_quest.c:4519      LDX R0,[RP0]
.org 0x399C
    LDI R1,0x00 ; dungeon_quest.c:4520      LDI R1,0
.org 0x399F
    LDI R1,0x00 ; dungeon_quest.c:4521      LDI R1,0
.org 0x39A2
    STXI [RP3+4],R0 ; dungeon_quest.c:4522      STXI [RP3+4],R0
.org 0x39A5
    LDXI R0,[RP3+3] ; dungeon_quest.c:4523      LDXI R0,[RP3+3]
.org 0x39A8
    LDI R1,0x00 ; dungeon_quest.c:4524      LDI R1,0
.org 0x39AB
    LDI R1,0x00 ; dungeon_quest.c:4525      LDI R1,0
.org 0x39AE
    STXI [RP3+1],R0 ; dungeon_quest.c:4526      STXI [RP3+1],R0
.org 0x39B1
    LDXI R0,[RP3+4] ; dungeon_quest.c:4527      LDXI R0,[RP3+4]
.org 0x39B4
    LDI R1,0x00 ; dungeon_quest.c:4528      LDI R1,0
.org 0x39B7
    LDI R1,0x00 ; dungeon_quest.c:4529      LDI R1,0
.org 0x39BA
    STXI [RP3+2],R0 ; dungeon_quest.c:4530      STXI [RP3+2],R0
.org 0x39BD
    LDXI R0,[RP3+1] ; dungeon_quest.c:4531      LDXI R0,[RP3+1]
.org 0x39C0
    LDI R1,0x00 ; dungeon_quest.c:4532      LDI R1,0
.org 0x39C3
    LDI R1,0x00 ; dungeon_quest.c:4533      LDI R1,0
.org 0x39C6
    PUSH16 RP0 ; dungeon_quest.c:4534      PUSH16 RP0
.org 0x39C8
    LDXI R0,[RP3+2] ; dungeon_quest.c:4535      LDXI R0,[RP3+2]
.org 0x39CB
    LDI R1,0x00 ; dungeon_quest.c:4536      LDI R1,0
.org 0x39CE
    LDI R1,0x00 ; dungeon_quest.c:4537      LDI R1,0
.org 0x39D1
    PUSH16 RP0 ; dungeon_quest.c:4538      PUSH16 RP0
.org 0x39D3
    CALL 0x2D5B ; dungeon_quest.c:4539      CALL c_656E656D795F6174
.org 0x39D6
    ADJSP +4 ; dungeon_quest.c:4540      ADJSP +4
.org 0x39D8
    LDI R1,0x00 ; dungeon_quest.c:4541      LDI R1,0
.org 0x39DB
    STXI [RP3+5],R0 ; dungeon_quest.c:4542      STXI [RP3+5],R0
.org 0x39DE
    LDXI R0,[RP3+5] ; dungeon_quest.c:4543      LDXI R0,[RP3+5]
.org 0x39E1
    LDI R1,0x00 ; dungeon_quest.c:4544      LDI R1,0
.org 0x39E4
    LDI16 RP1,0x00FF ; dungeon_quest.c:4545      LDI16 RP1,0x00FF
.org 0x39E8
    CMP16 RP0,RP1 ; dungeon_quest.c:4546      CMP16 RP0,RP1
.org 0x39EA
    BNE +3 ; dungeon_quest.c:4547      BNE +3
.org 0x39EC
    JMP 0x3A82 ; dungeon_quest.c:4548      JMP L_500
.org 0x39EF
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4549      LDI16 RP0,c_616374697665
.org 0x39F3
    LDXI R2,[RP3+0] ; dungeon_quest.c:4550      LDXI R2,[RP3+0]
.org 0x39F6
    LDI R3,0x00 ; dungeon_quest.c:4551      LDI R3,0
.org 0x39F9
    ADD16 RP0,RP1 ; dungeon_quest.c:4552      ADD16 RP0,RP1
.org 0x39FB
    PUSH16 RP0 ; dungeon_quest.c:4553      PUSH16 RP0
.org 0x39FD
    LDI16 RP0,0x0000 ; dungeon_quest.c:4554      LDI16 RP0,0x0000
.org 0x3A01
    LDI R1,0x00 ; dungeon_quest.c:4555      LDI R1,0
.org 0x3A04
    POP16 RP1 ; dungeon_quest.c:4556      POP16 RP1
.org 0x3A06
    STX [RP1],R0 ; dungeon_quest.c:4557      STX [RP1],R0
.org 0x3A08
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4558      LDI16 RP0,c_6568
.org 0x3A0C
    LDXI R2,[RP3+5] ; dungeon_quest.c:4559      LDXI R2,[RP3+5]
.org 0x3A0F
    LDI R3,0x00 ; dungeon_quest.c:4560      LDI R3,0
.org 0x3A12
    ADD16 RP0,RP1 ; dungeon_quest.c:4561      ADD16 RP0,RP1
.org 0x3A14
    PUSH16 RP0 ; dungeon_quest.c:4562      PUSH16 RP0
.org 0x3A16
    LDX R0,[RP0] ; dungeon_quest.c:4563      LDX R0,[RP0]
.org 0x3A18
    LDI R1,0x00 ; dungeon_quest.c:4564      LDI R1,0
.org 0x3A1B
    DEC16 RP0 ; dungeon_quest.c:4565      DEC16 RP0
.org 0x3A1D
    LDI R1,0x00 ; dungeon_quest.c:4566      LDI R1,0
.org 0x3A20
    POP16 RP1 ; dungeon_quest.c:4567      POP16 RP1
.org 0x3A22
    STX [RP1],R0 ; dungeon_quest.c:4568      STX [RP1],R0
.org 0x3A24
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4569      LDI16 RP0,c_6568
.org 0x3A28
    LDXI R2,[RP3+5] ; dungeon_quest.c:4570      LDXI R2,[RP3+5]
.org 0x3A2B
    LDI R3,0x00 ; dungeon_quest.c:4571      LDI R3,0
.org 0x3A2E
    ADD16 RP0,RP1 ; dungeon_quest.c:4572      ADD16 RP0,RP1
.org 0x3A30
    LDX R0,[RP0] ; dungeon_quest.c:4573      LDX R0,[RP0]
.org 0x3A32
    LDI R1,0x00 ; dungeon_quest.c:4574      LDI R1,0
.org 0x3A35
    OR R0,R1 ; dungeon_quest.c:4575      OR R0,R1
.org 0x3A37
    LDI16 RP0,0x0000 ; dungeon_quest.c:4576      LDI16 RP0,0
.org 0x3A3B
    BNE +2 ; dungeon_quest.c:4577      BNE +2
.org 0x3A3D
    INC16 RP0 ; dungeon_quest.c:4578      INC16 RP0
.org 0x3A3F
    OR R0,R1 ; dungeon_quest.c:4579      OR R0,R1
.org 0x3A41
    BNE +3 ; dungeon_quest.c:4580      BNE +3
.org 0x3A43
    JMP 0x3A56 ; dungeon_quest.c:4581      JMP L_503
.org 0x3A46
    LD R0,[0x8F59] ; dungeon_quest.c:4582      LD R0,[c_6B696C6C73]
.org 0x3A4A
    LDI R1,0x00 ; dungeon_quest.c:4583      LDI R1,0
.org 0x3A4D
    INC16 RP0 ; dungeon_quest.c:4584      INC16 RP0
.org 0x3A4F
    LDI R1,0x00 ; dungeon_quest.c:4585      LDI R1,0
.org 0x3A52
    ST [0x8F59],R0 ; dungeon_quest.c:4586      ST [c_6B696C6C73+0],R0
.org 0x3A56
    LDI16 RP0,0x0006 ; dungeon_quest.c:4588      LDI16 RP0,0x0006
.org 0x3A5A
    LDI R1,0x00 ; dungeon_quest.c:4589      LDI R1,0
.org 0x3A5D
    PUSH16 RP0 ; dungeon_quest.c:4590      PUSH16 RP0
.org 0x3A5F
    CALL 0x1E83 ; dungeon_quest.c:4591      CALL c_656666656374
.org 0x3A62
    ADJSP +2 ; dungeon_quest.c:4592      ADJSP +2
.org 0x3A64
    LDXI R0,[RP3+1] ; dungeon_quest.c:4593      LDXI R0,[RP3+1]
.org 0x3A67
    LDI R1,0x00 ; dungeon_quest.c:4594      LDI R1,0
.org 0x3A6A
    LDI R1,0x00 ; dungeon_quest.c:4595      LDI R1,0
.org 0x3A6D
    PUSH16 RP0 ; dungeon_quest.c:4596      PUSH16 RP0
.org 0x3A6F
    LDXI R0,[RP3+2] ; dungeon_quest.c:4597      LDXI R0,[RP3+2]
.org 0x3A72
    LDI R1,0x00 ; dungeon_quest.c:4598      LDI R1,0
.org 0x3A75
    LDI R1,0x00 ; dungeon_quest.c:4599      LDI R1,0
.org 0x3A78
    PUSH16 RP0 ; dungeon_quest.c:4600      PUSH16 RP0
.org 0x3A7A
    CALL 0x1640 ; dungeon_quest.c:4601      CALL c_63656C6C
.org 0x3A7D
    ADJSP +4 ; dungeon_quest.c:4602      ADJSP +4
.org 0x3A7F
    JMP 0x3F85 ; dungeon_quest.c:4603      JMP L_495
.org 0x3A82
    LDI16 RP0,0x8F61 ; dungeon_quest.c:4607      LDI16 RP0,c_62746172676574
.org 0x3A86
    LDXI R2,[RP3+0] ; dungeon_quest.c:4608      LDXI R2,[RP3+0]
.org 0x3A89
    LDI R3,0x00 ; dungeon_quest.c:4609      LDI R3,0
.org 0x3A8C
    ADD16 RP0,RP1 ; dungeon_quest.c:4610      ADD16 RP0,RP1
.org 0x3A8E
    LDX R0,[RP0] ; dungeon_quest.c:4611      LDX R0,[RP0]
.org 0x3A90
    LDI R1,0x00 ; dungeon_quest.c:4612      LDI R1,0
.org 0x3A93
    LDI R1,0x00 ; dungeon_quest.c:4613      LDI R1,0
.org 0x3A96
    STXI [RP3+6],R0 ; dungeon_quest.c:4614      STXI [RP3+6],R0
.org 0x3A99
    LDXI R0,[RP3+6] ; dungeon_quest.c:4615      LDXI R0,[RP3+6]
.org 0x3A9C
    LDI R1,0x00 ; dungeon_quest.c:4616      LDI R1,0
.org 0x3A9F
    LDI16 RP1,0x00FF ; dungeon_quest.c:4617      LDI16 RP1,0x00FF
.org 0x3AA3
    CMP16 RP0,RP1 ; dungeon_quest.c:4618      CMP16 RP0,RP1
.org 0x3AA5
    BNE +3 ; dungeon_quest.c:4619      BNE +3
.org 0x3AA7
    JMP 0x3AC8 ; dungeon_quest.c:4620      JMP L_507
.org 0x3AAA
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4621      LDI16 RP0,c_6568
.org 0x3AAE
    LDXI R2,[RP3+6] ; dungeon_quest.c:4622      LDXI R2,[RP3+6]
.org 0x3AB1
    LDI R3,0x00 ; dungeon_quest.c:4623      LDI R3,0
.org 0x3AB4
    ADD16 RP0,RP1 ; dungeon_quest.c:4624      ADD16 RP0,RP1
.org 0x3AB6
    LDX R0,[RP0] ; dungeon_quest.c:4625      LDX R0,[RP0]
.org 0x3AB8
    LDI R1,0x00 ; dungeon_quest.c:4626      LDI R1,0
.org 0x3ABB
    OR R0,R1 ; dungeon_quest.c:4627      OR R0,R1
.org 0x3ABD
    LDI16 RP0,0x0000 ; dungeon_quest.c:4628      LDI16 RP0,0
.org 0x3AC1
    BEQ +2 ; dungeon_quest.c:4629      BEQ +2
.org 0x3AC3
    INC16 RP0 ; dungeon_quest.c:4630      INC16 RP0
.org 0x3AC5
    JMP 0x3ACC ; dungeon_quest.c:4631      JMP L_508
.org 0x3AC8
    LDI16 RP0,0x0000 ; dungeon_quest.c:4633      LDI16 RP0,0
.org 0x3ACC
    OR R0,R1 ; dungeon_quest.c:4635      OR R0,R1
.org 0x3ACE
    BNE +3 ; dungeon_quest.c:4636      BNE +3
.org 0x3AD0
    JMP 0x3B8C ; dungeon_quest.c:4637      JMP L_505
.org 0x3AD3
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4638      LDI16 RP0,c_6578
.org 0x3AD7
    LDXI R2,[RP3+6] ; dungeon_quest.c:4639      LDXI R2,[RP3+6]
.org 0x3ADA
    LDI R3,0x00 ; dungeon_quest.c:4640      LDI R3,0
.org 0x3ADD
    ADD16 RP0,RP1 ; dungeon_quest.c:4641      ADD16 RP0,RP1
.org 0x3ADF
    LDX R0,[RP0] ; dungeon_quest.c:4642      LDX R0,[RP0]
.org 0x3AE1
    LDI R1,0x00 ; dungeon_quest.c:4643      LDI R1,0
.org 0x3AE4
    LDXI R2,[RP3+1] ; dungeon_quest.c:4644      LDXI R2,[RP3+1]
.org 0x3AE7
    LDI R3,0x00 ; dungeon_quest.c:4645      LDI R3,0
.org 0x3AEA
    CMP16 RP0,RP1 ; dungeon_quest.c:4646      CMP16 RP0,RP1
.org 0x3AEC
    BGT +3 ; dungeon_quest.c:4647      BGT +3
.org 0x3AEE
    JMP 0x3B02 ; dungeon_quest.c:4648      JMP L_510
.org 0x3AF1
    LDXI R0,[RP3+1] ; dungeon_quest.c:4649      LDXI R0,[RP3+1]
.org 0x3AF4
    LDI R1,0x00 ; dungeon_quest.c:4650      LDI R1,0
.org 0x3AF7
    INC16 RP0 ; dungeon_quest.c:4651      INC16 RP0
.org 0x3AF9
    LDI R1,0x00 ; dungeon_quest.c:4652      LDI R1,0
.org 0x3AFC
    STXI [RP3+1],R0 ; dungeon_quest.c:4653      STXI [RP3+1],R0
.org 0x3AFF
    JMP 0x3B2E ; dungeon_quest.c:4654      JMP L_511
.org 0x3B02
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4656      LDI16 RP0,c_6578
.org 0x3B06
    LDXI R2,[RP3+6] ; dungeon_quest.c:4657      LDXI R2,[RP3+6]
.org 0x3B09
    LDI R3,0x00 ; dungeon_quest.c:4658      LDI R3,0
.org 0x3B0C
    ADD16 RP0,RP1 ; dungeon_quest.c:4659      ADD16 RP0,RP1
.org 0x3B0E
    LDX R0,[RP0] ; dungeon_quest.c:4660      LDX R0,[RP0]
.org 0x3B10
    LDI R1,0x00 ; dungeon_quest.c:4661      LDI R1,0
.org 0x3B13
    LDXI R2,[RP3+1] ; dungeon_quest.c:4662      LDXI R2,[RP3+1]
.org 0x3B16
    LDI R3,0x00 ; dungeon_quest.c:4663      LDI R3,0
.org 0x3B19
    CMP16 RP0,RP1 ; dungeon_quest.c:4664      CMP16 RP0,RP1
.org 0x3B1B
    BLT +3 ; dungeon_quest.c:4665      BLT +3
.org 0x3B1D
    JMP 0x3B2E ; dungeon_quest.c:4666      JMP L_512
.org 0x3B20
    LDXI R0,[RP3+1] ; dungeon_quest.c:4667      LDXI R0,[RP3+1]
.org 0x3B23
    LDI R1,0x00 ; dungeon_quest.c:4668      LDI R1,0
.org 0x3B26
    DEC16 RP0 ; dungeon_quest.c:4669      DEC16 RP0
.org 0x3B28
    LDI R1,0x00 ; dungeon_quest.c:4670      LDI R1,0
.org 0x3B2B
    STXI [RP3+1],R0 ; dungeon_quest.c:4671      STXI [RP3+1],R0
.org 0x3B2E
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4674      LDI16 RP0,c_6579
.org 0x3B32
    LDXI R2,[RP3+6] ; dungeon_quest.c:4675      LDXI R2,[RP3+6]
.org 0x3B35
    LDI R3,0x00 ; dungeon_quest.c:4676      LDI R3,0
.org 0x3B38
    ADD16 RP0,RP1 ; dungeon_quest.c:4677      ADD16 RP0,RP1
.org 0x3B3A
    LDX R0,[RP0] ; dungeon_quest.c:4678      LDX R0,[RP0]
.org 0x3B3C
    LDI R1,0x00 ; dungeon_quest.c:4679      LDI R1,0
.org 0x3B3F
    LDXI R2,[RP3+2] ; dungeon_quest.c:4680      LDXI R2,[RP3+2]
.org 0x3B42
    LDI R3,0x00 ; dungeon_quest.c:4681      LDI R3,0
.org 0x3B45
    CMP16 RP0,RP1 ; dungeon_quest.c:4682      CMP16 RP0,RP1
.org 0x3B47
    BGT +3 ; dungeon_quest.c:4683      BGT +3
.org 0x3B49
    JMP 0x3B5D ; dungeon_quest.c:4684      JMP L_514
.org 0x3B4C
    LDXI R0,[RP3+2] ; dungeon_quest.c:4685      LDXI R0,[RP3+2]
.org 0x3B4F
    LDI R1,0x00 ; dungeon_quest.c:4686      LDI R1,0
.org 0x3B52
    INC16 RP0 ; dungeon_quest.c:4687      INC16 RP0
.org 0x3B54
    LDI R1,0x00 ; dungeon_quest.c:4688      LDI R1,0
.org 0x3B57
    STXI [RP3+2],R0 ; dungeon_quest.c:4689      STXI [RP3+2],R0
.org 0x3B5A
    JMP 0x3B89 ; dungeon_quest.c:4690      JMP L_515
.org 0x3B5D
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4692      LDI16 RP0,c_6579
.org 0x3B61
    LDXI R2,[RP3+6] ; dungeon_quest.c:4693      LDXI R2,[RP3+6]
.org 0x3B64
    LDI R3,0x00 ; dungeon_quest.c:4694      LDI R3,0
.org 0x3B67
    ADD16 RP0,RP1 ; dungeon_quest.c:4695      ADD16 RP0,RP1
.org 0x3B69
    LDX R0,[RP0] ; dungeon_quest.c:4696      LDX R0,[RP0]
.org 0x3B6B
    LDI R1,0x00 ; dungeon_quest.c:4697      LDI R1,0
.org 0x3B6E
    LDXI R2,[RP3+2] ; dungeon_quest.c:4698      LDXI R2,[RP3+2]
.org 0x3B71
    LDI R3,0x00 ; dungeon_quest.c:4699      LDI R3,0
.org 0x3B74
    CMP16 RP0,RP1 ; dungeon_quest.c:4700      CMP16 RP0,RP1
.org 0x3B76
    BLT +3 ; dungeon_quest.c:4701      BLT +3
.org 0x3B78
    JMP 0x3B89 ; dungeon_quest.c:4702      JMP L_516
.org 0x3B7B
    LDXI R0,[RP3+2] ; dungeon_quest.c:4703      LDXI R0,[RP3+2]
.org 0x3B7E
    LDI R1,0x00 ; dungeon_quest.c:4704      LDI R1,0
.org 0x3B81
    DEC16 RP0 ; dungeon_quest.c:4705      DEC16 RP0
.org 0x3B83
    LDI R1,0x00 ; dungeon_quest.c:4706      LDI R1,0
.org 0x3B86
    STXI [RP3+2],R0 ; dungeon_quest.c:4707      STXI [RP3+2],R0
.org 0x3B89
    JMP 0x3C21 ; dungeon_quest.c:4711      JMP L_506
.org 0x3B8C
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4713      LDI16 RP0,c_6264
.org 0x3B90
    LDXI R2,[RP3+0] ; dungeon_quest.c:4714      LDXI R2,[RP3+0]
.org 0x3B93
    LDI R3,0x00 ; dungeon_quest.c:4715      LDI R3,0
.org 0x3B96
    ADD16 RP0,RP1 ; dungeon_quest.c:4716      ADD16 RP0,RP1
.org 0x3B98
    LDX R0,[RP0] ; dungeon_quest.c:4717      LDX R0,[RP0]
.org 0x3B9A
    LDI R1,0x00 ; dungeon_quest.c:4718      LDI R1,0
.org 0x3B9D
    LDI16 RP1,0x0010 ; dungeon_quest.c:4719      LDI16 RP1,0x0010
.org 0x3BA1
    CMP16 RP0,RP1 ; dungeon_quest.c:4720      CMP16 RP0,RP1
.org 0x3BA3
    BEQ +3 ; dungeon_quest.c:4721      BEQ +3
.org 0x3BA5
    JMP 0x3BB9 ; dungeon_quest.c:4722      JMP L_519
.org 0x3BA8
    LDXI R0,[RP3+2] ; dungeon_quest.c:4723      LDXI R0,[RP3+2]
.org 0x3BAB
    LDI R1,0x00 ; dungeon_quest.c:4724      LDI R1,0
.org 0x3BAE
    DEC16 RP0 ; dungeon_quest.c:4725      DEC16 RP0
.org 0x3BB0
    LDI R1,0x00 ; dungeon_quest.c:4726      LDI R1,0
.org 0x3BB3
    STXI [RP3+2],R0 ; dungeon_quest.c:4727      STXI [RP3+2],R0
.org 0x3BB6
    JMP 0x3C21 ; dungeon_quest.c:4728      JMP L_520
.org 0x3BB9
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4730      LDI16 RP0,c_6264
.org 0x3BBD
    LDXI R2,[RP3+0] ; dungeon_quest.c:4731      LDXI R2,[RP3+0]
.org 0x3BC0
    LDI R3,0x00 ; dungeon_quest.c:4732      LDI R3,0
.org 0x3BC3
    ADD16 RP0,RP1 ; dungeon_quest.c:4733      ADD16 RP0,RP1
.org 0x3BC5
    LDX R0,[RP0] ; dungeon_quest.c:4734      LDX R0,[RP0]
.org 0x3BC7
    LDI R1,0x00 ; dungeon_quest.c:4735      LDI R1,0
.org 0x3BCA
    LDI16 RP1,0x0020 ; dungeon_quest.c:4736      LDI16 RP1,0x0020
.org 0x3BCE
    CMP16 RP0,RP1 ; dungeon_quest.c:4737      CMP16 RP0,RP1
.org 0x3BD0
    BEQ +3 ; dungeon_quest.c:4738      BEQ +3
.org 0x3BD2
    JMP 0x3BE6 ; dungeon_quest.c:4739      JMP L_521
.org 0x3BD5
    LDXI R0,[RP3+2] ; dungeon_quest.c:4740      LDXI R0,[RP3+2]
.org 0x3BD8
    LDI R1,0x00 ; dungeon_quest.c:4741      LDI R1,0
.org 0x3BDB
    INC16 RP0 ; dungeon_quest.c:4742      INC16 RP0
.org 0x3BDD
    LDI R1,0x00 ; dungeon_quest.c:4743      LDI R1,0
.org 0x3BE0
    STXI [RP3+2],R0 ; dungeon_quest.c:4744      STXI [RP3+2],R0
.org 0x3BE3
    JMP 0x3C21 ; dungeon_quest.c:4745      JMP L_522
.org 0x3BE6
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4747      LDI16 RP0,c_6264
.org 0x3BEA
    LDXI R2,[RP3+0] ; dungeon_quest.c:4748      LDXI R2,[RP3+0]
.org 0x3BED
    LDI R3,0x00 ; dungeon_quest.c:4749      LDI R3,0
.org 0x3BF0
    ADD16 RP0,RP1 ; dungeon_quest.c:4750      ADD16 RP0,RP1
.org 0x3BF2
    LDX R0,[RP0] ; dungeon_quest.c:4751      LDX R0,[RP0]
.org 0x3BF4
    LDI R1,0x00 ; dungeon_quest.c:4752      LDI R1,0
.org 0x3BF7
    LDI16 RP1,0x0040 ; dungeon_quest.c:4753      LDI16 RP1,0x0040
.org 0x3BFB
    CMP16 RP0,RP1 ; dungeon_quest.c:4754      CMP16 RP0,RP1
.org 0x3BFD
    BEQ +3 ; dungeon_quest.c:4755      BEQ +3
.org 0x3BFF
    JMP 0x3C13 ; dungeon_quest.c:4756      JMP L_523
.org 0x3C02
    LDXI R0,[RP3+1] ; dungeon_quest.c:4757      LDXI R0,[RP3+1]
.org 0x3C05
    LDI R1,0x00 ; dungeon_quest.c:4758      LDI R1,0
.org 0x3C08
    DEC16 RP0 ; dungeon_quest.c:4759      DEC16 RP0
.org 0x3C0A
    LDI R1,0x00 ; dungeon_quest.c:4760      LDI R1,0
.org 0x3C0D
    STXI [RP3+1],R0 ; dungeon_quest.c:4761      STXI [RP3+1],R0
.org 0x3C10
    JMP 0x3C21 ; dungeon_quest.c:4762      JMP L_524
.org 0x3C13
    LDXI R0,[RP3+1] ; dungeon_quest.c:4764      LDXI R0,[RP3+1]
.org 0x3C16
    LDI R1,0x00 ; dungeon_quest.c:4765      LDI R1,0
.org 0x3C19
    INC16 RP0 ; dungeon_quest.c:4766      INC16 RP0
.org 0x3C1B
    LDI R1,0x00 ; dungeon_quest.c:4767      LDI R1,0
.org 0x3C1E
    STXI [RP3+1],R0 ; dungeon_quest.c:4768      STXI [RP3+1],R0
.org 0x3C21
    LDXI R0,[RP3+1] ; dungeon_quest.c:4775      LDXI R0,[RP3+1]
.org 0x3C24
    LDI R1,0x00 ; dungeon_quest.c:4776      LDI R1,0
.org 0x3C27
    LDI16 RP1,0x0023 ; dungeon_quest.c:4777      LDI16 RP1,0x0023
.org 0x3C2B
    CMP16 RP0,RP1 ; dungeon_quest.c:4778      CMP16 RP0,RP1
.org 0x3C2D
    BLT +3 ; dungeon_quest.c:4779      BLT +3
.org 0x3C2F
    JMP 0x3C55 ; dungeon_quest.c:4780      JMP L_527
.org 0x3C32
    LDXI R0,[RP3+2] ; dungeon_quest.c:4781      LDXI R0,[RP3+2]
.org 0x3C35
    LDI R1,0x00 ; dungeon_quest.c:4782      LDI R1,0
.org 0x3C38
    LDI16 RP1,0x0017 ; dungeon_quest.c:4783      LDI16 RP1,0x0017
.org 0x3C3C
    CMP16 RP0,RP1 ; dungeon_quest.c:4784      CMP16 RP0,RP1
.org 0x3C3E
    LDI16 RP0,0x0001 ; dungeon_quest.c:4785      LDI16 RP0,1
.org 0x3C42
    BGE +4 ; dungeon_quest.c:4786      BGE +4
.org 0x3C44
    LDI16 RP0,0x0000 ; dungeon_quest.c:4787      LDI16 RP0,0
.org 0x3C48
    OR R0,R1 ; dungeon_quest.c:4788      OR R0,R1
.org 0x3C4A
    LDI16 RP0,0x0000 ; dungeon_quest.c:4789      LDI16 RP0,0
.org 0x3C4E
    BEQ +2 ; dungeon_quest.c:4790      BEQ +2
.org 0x3C50
    INC16 RP0 ; dungeon_quest.c:4791      INC16 RP0
.org 0x3C52
    JMP 0x3C59 ; dungeon_quest.c:4792      JMP L_528
.org 0x3C55
    LDI16 RP0,0x0001 ; dungeon_quest.c:4794      LDI16 RP0,1
.org 0x3C59
    OR R0,R1 ; dungeon_quest.c:4796      OR R0,R1
.org 0x3C5B
    BNE +3 ; dungeon_quest.c:4797      BNE +3
.org 0x3C5D
    JMP 0x3C97 ; dungeon_quest.c:4798      JMP L_525
.org 0x3C60
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4799      LDI16 RP0,c_616374697665
.org 0x3C64
    LDXI R2,[RP3+0] ; dungeon_quest.c:4800      LDXI R2,[RP3+0]
.org 0x3C67
    LDI R3,0x00 ; dungeon_quest.c:4801      LDI R3,0
.org 0x3C6A
    ADD16 RP0,RP1 ; dungeon_quest.c:4802      ADD16 RP0,RP1
.org 0x3C6C
    PUSH16 RP0 ; dungeon_quest.c:4803      PUSH16 RP0
.org 0x3C6E
    LDI16 RP0,0x0000 ; dungeon_quest.c:4804      LDI16 RP0,0x0000
.org 0x3C72
    LDI R1,0x00 ; dungeon_quest.c:4805      LDI R1,0
.org 0x3C75
    POP16 RP1 ; dungeon_quest.c:4806      POP16 RP1
.org 0x3C77
    STX [RP1],R0 ; dungeon_quest.c:4807      STX [RP1],R0
.org 0x3C79
    LDXI R0,[RP3+3] ; dungeon_quest.c:4808      LDXI R0,[RP3+3]
.org 0x3C7C
    LDI R1,0x00 ; dungeon_quest.c:4809      LDI R1,0
.org 0x3C7F
    LDI R1,0x00 ; dungeon_quest.c:4810      LDI R1,0
.org 0x3C82
    PUSH16 RP0 ; dungeon_quest.c:4811      PUSH16 RP0
.org 0x3C84
    LDXI R0,[RP3+4] ; dungeon_quest.c:4812      LDXI R0,[RP3+4]
.org 0x3C87
    LDI R1,0x00 ; dungeon_quest.c:4813      LDI R1,0
.org 0x3C8A
    LDI R1,0x00 ; dungeon_quest.c:4814      LDI R1,0
.org 0x3C8D
    PUSH16 RP0 ; dungeon_quest.c:4815      PUSH16 RP0
.org 0x3C8F
    CALL 0x1640 ; dungeon_quest.c:4816      CALL c_63656C6C
.org 0x3C92
    ADJSP +4 ; dungeon_quest.c:4817      ADJSP +4
.org 0x3C94
    JMP 0x3F85 ; dungeon_quest.c:4818      JMP L_495
.org 0x3C97
    LDXI R0,[RP3+1] ; dungeon_quest.c:4822      LDXI R0,[RP3+1]
.org 0x3C9A
    LDI R1,0x00 ; dungeon_quest.c:4823      LDI R1,0
.org 0x3C9D
    LDXI R2,[RP3+3] ; dungeon_quest.c:4824      LDXI R2,[RP3+3]
.org 0x3CA0
    LDI R3,0x00 ; dungeon_quest.c:4825      LDI R3,0
.org 0x3CA3
    CMP16 RP0,RP1 ; dungeon_quest.c:4826      CMP16 RP0,RP1
.org 0x3CA5
    BNE +3 ; dungeon_quest.c:4827      BNE +3
.org 0x3CA7
    JMP 0x3CCF ; dungeon_quest.c:4828      JMP L_534
.org 0x3CAA
    LDXI R0,[RP3+2] ; dungeon_quest.c:4829      LDXI R0,[RP3+2]
.org 0x3CAD
    LDI R1,0x00 ; dungeon_quest.c:4830      LDI R1,0
.org 0x3CB0
    LDXI R2,[RP3+4] ; dungeon_quest.c:4831      LDXI R2,[RP3+4]
.org 0x3CB3
    LDI R3,0x00 ; dungeon_quest.c:4832      LDI R3,0
.org 0x3CB6
    CMP16 RP0,RP1 ; dungeon_quest.c:4833      CMP16 RP0,RP1
.org 0x3CB8
    LDI16 RP0,0x0001 ; dungeon_quest.c:4834      LDI16 RP0,1
.org 0x3CBC
    BNE +4 ; dungeon_quest.c:4835      BNE +4
.org 0x3CBE
    LDI16 RP0,0x0000 ; dungeon_quest.c:4836      LDI16 RP0,0
.org 0x3CC2
    OR R0,R1 ; dungeon_quest.c:4837      OR R0,R1
.org 0x3CC4
    LDI16 RP0,0x0000 ; dungeon_quest.c:4838      LDI16 RP0,0
.org 0x3CC8
    BEQ +2 ; dungeon_quest.c:4839      BEQ +2
.org 0x3CCA
    INC16 RP0 ; dungeon_quest.c:4840      INC16 RP0
.org 0x3CCC
    JMP 0x3CD3 ; dungeon_quest.c:4841      JMP L_535
.org 0x3CCF
    LDI16 RP0,0x0000 ; dungeon_quest.c:4843      LDI16 RP0,0
.org 0x3CD3
    OR R0,R1 ; dungeon_quest.c:4845      OR R0,R1
.org 0x3CD5
    BNE +3 ; dungeon_quest.c:4846      BNE +3
.org 0x3CD7
    JMP 0x3D6B ; dungeon_quest.c:4847      JMP L_532
.org 0x3CDA
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4848      LDI16 RP0,c_776F726C64
.org 0x3CDE
    PUSH16 RP0 ; dungeon_quest.c:4849      PUSH16 RP0
.org 0x3CE0
    LDXI R0,[RP3+1] ; dungeon_quest.c:4850      LDXI R0,[RP3+1]
.org 0x3CE3
    LDI R1,0x00 ; dungeon_quest.c:4851      LDI R1,0
.org 0x3CE6
    LDI R1,0x00 ; dungeon_quest.c:4852      LDI R1,0
.org 0x3CE9
    PUSH16 RP0 ; dungeon_quest.c:4853      PUSH16 RP0
.org 0x3CEB
    LDXI R0,[RP3+4] ; dungeon_quest.c:4854      LDXI R0,[RP3+4]
.org 0x3CEE
    LDI R1,0x00 ; dungeon_quest.c:4855      LDI R1,0
.org 0x3CF1
    LDI R1,0x00 ; dungeon_quest.c:4856      LDI R1,0
.org 0x3CF4
    PUSH16 RP0 ; dungeon_quest.c:4857      PUSH16 RP0
.org 0x3CF6
    CALL 0x1515 ; dungeon_quest.c:4858      CALL c_706F73
.org 0x3CF9
    ADJSP +4 ; dungeon_quest.c:4859      ADJSP +4
.org 0x3CFB
    MOV16 RP1,RP0 ; dungeon_quest.c:4860      MOV16 RP1,RP0
.org 0x3CFD
    POP16 RP0 ; dungeon_quest.c:4861      POP16 RP0
.org 0x3CFF
    ADD16 RP0,RP1 ; dungeon_quest.c:4862      ADD16 RP0,RP1
.org 0x3D01
    LDX R0,[RP0] ; dungeon_quest.c:4863      LDX R0,[RP0]
.org 0x3D03
    LDI R1,0x00 ; dungeon_quest.c:4864      LDI R1,0
.org 0x3D06
    LDI16 RP1,0x0023 ; dungeon_quest.c:4865      LDI16 RP1,0x0023
.org 0x3D0A
    CMP16 RP0,RP1 ; dungeon_quest.c:4866      CMP16 RP0,RP1
.org 0x3D0C
    BNE +3 ; dungeon_quest.c:4867      BNE +3
.org 0x3D0E
    JMP 0x3D5A ; dungeon_quest.c:4868      JMP L_536
.org 0x3D11
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4869      LDI16 RP0,c_776F726C64
.org 0x3D15
    PUSH16 RP0 ; dungeon_quest.c:4870      PUSH16 RP0
.org 0x3D17
    LDXI R0,[RP3+3] ; dungeon_quest.c:4871      LDXI R0,[RP3+3]
.org 0x3D1A
    LDI R1,0x00 ; dungeon_quest.c:4872      LDI R1,0
.org 0x3D1D
    LDI R1,0x00 ; dungeon_quest.c:4873      LDI R1,0
.org 0x3D20
    PUSH16 RP0 ; dungeon_quest.c:4874      PUSH16 RP0
.org 0x3D22
    LDXI R0,[RP3+2] ; dungeon_quest.c:4875      LDXI R0,[RP3+2]
.org 0x3D25
    LDI R1,0x00 ; dungeon_quest.c:4876      LDI R1,0
.org 0x3D28
    LDI R1,0x00 ; dungeon_quest.c:4877      LDI R1,0
.org 0x3D2B
    PUSH16 RP0 ; dungeon_quest.c:4878      PUSH16 RP0
.org 0x3D2D
    CALL 0x1515 ; dungeon_quest.c:4879      CALL c_706F73
.org 0x3D30
    ADJSP +4 ; dungeon_quest.c:4880      ADJSP +4
.org 0x3D32
    MOV16 RP1,RP0 ; dungeon_quest.c:4881      MOV16 RP1,RP0
.org 0x3D34
    POP16 RP0 ; dungeon_quest.c:4882      POP16 RP0
.org 0x3D36
    ADD16 RP0,RP1 ; dungeon_quest.c:4883      ADD16 RP0,RP1
.org 0x3D38
    LDX R0,[RP0] ; dungeon_quest.c:4884      LDX R0,[RP0]
.org 0x3D3A
    LDI R1,0x00 ; dungeon_quest.c:4885      LDI R1,0
.org 0x3D3D
    LDI16 RP1,0x0023 ; dungeon_quest.c:4886      LDI16 RP1,0x0023
.org 0x3D41
    CMP16 RP0,RP1 ; dungeon_quest.c:4887      CMP16 RP0,RP1
.org 0x3D43
    LDI16 RP0,0x0001 ; dungeon_quest.c:4888      LDI16 RP0,1
.org 0x3D47
    BEQ +4 ; dungeon_quest.c:4889      BEQ +4
.org 0x3D49
    LDI16 RP0,0x0000 ; dungeon_quest.c:4890      LDI16 RP0,0
.org 0x3D4D
    OR R0,R1 ; dungeon_quest.c:4891      OR R0,R1
.org 0x3D4F
    LDI16 RP0,0x0000 ; dungeon_quest.c:4892      LDI16 RP0,0
.org 0x3D53
    BEQ +2 ; dungeon_quest.c:4893      BEQ +2
.org 0x3D55
    INC16 RP0 ; dungeon_quest.c:4894      INC16 RP0
.org 0x3D57
    JMP 0x3D5E ; dungeon_quest.c:4895      JMP L_537
.org 0x3D5A
    LDI16 RP0,0x0001 ; dungeon_quest.c:4897      LDI16 RP0,1
.org 0x3D5E
    OR R0,R1 ; dungeon_quest.c:4899      OR R0,R1
.org 0x3D60
    LDI16 RP0,0x0000 ; dungeon_quest.c:4900      LDI16 RP0,0
.org 0x3D64
    BEQ +2 ; dungeon_quest.c:4901      BEQ +2
.org 0x3D66
    INC16 RP0 ; dungeon_quest.c:4902      INC16 RP0
.org 0x3D68
    JMP 0x3D6F ; dungeon_quest.c:4903      JMP L_533
.org 0x3D6B
    LDI16 RP0,0x0000 ; dungeon_quest.c:4905      LDI16 RP0,0
.org 0x3D6F
    OR R0,R1 ; dungeon_quest.c:4907      OR R0,R1
.org 0x3D71
    BNE +3 ; dungeon_quest.c:4908      BNE +3
.org 0x3D73
    JMP 0x3DAD ; dungeon_quest.c:4909      JMP L_530
.org 0x3D76
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4910      LDI16 RP0,c_616374697665
.org 0x3D7A
    LDXI R2,[RP3+0] ; dungeon_quest.c:4911      LDXI R2,[RP3+0]
.org 0x3D7D
    LDI R3,0x00 ; dungeon_quest.c:4912      LDI R3,0
.org 0x3D80
    ADD16 RP0,RP1 ; dungeon_quest.c:4913      ADD16 RP0,RP1
.org 0x3D82
    PUSH16 RP0 ; dungeon_quest.c:4914      PUSH16 RP0
.org 0x3D84
    LDI16 RP0,0x0000 ; dungeon_quest.c:4915      LDI16 RP0,0x0000
.org 0x3D88
    LDI R1,0x00 ; dungeon_quest.c:4916      LDI R1,0
.org 0x3D8B
    POP16 RP1 ; dungeon_quest.c:4917      POP16 RP1
.org 0x3D8D
    STX [RP1],R0 ; dungeon_quest.c:4918      STX [RP1],R0
.org 0x3D8F
    LDXI R0,[RP3+3] ; dungeon_quest.c:4919      LDXI R0,[RP3+3]
.org 0x3D92
    LDI R1,0x00 ; dungeon_quest.c:4920      LDI R1,0
.org 0x3D95
    LDI R1,0x00 ; dungeon_quest.c:4921      LDI R1,0
.org 0x3D98
    PUSH16 RP0 ; dungeon_quest.c:4922      PUSH16 RP0
.org 0x3D9A
    LDXI R0,[RP3+4] ; dungeon_quest.c:4923      LDXI R0,[RP3+4]
.org 0x3D9D
    LDI R1,0x00 ; dungeon_quest.c:4924      LDI R1,0
.org 0x3DA0
    LDI R1,0x00 ; dungeon_quest.c:4925      LDI R1,0
.org 0x3DA3
    PUSH16 RP0 ; dungeon_quest.c:4926      PUSH16 RP0
.org 0x3DA5
    CALL 0x1640 ; dungeon_quest.c:4927      CALL c_63656C6C
.org 0x3DA8
    ADJSP +4 ; dungeon_quest.c:4928      ADJSP +4
.org 0x3DAA
    JMP 0x3F85 ; dungeon_quest.c:4929      JMP L_495
.org 0x3DAD
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4933      LDI16 RP0,c_616374697665
.org 0x3DB1
    LDXI R2,[RP3+0] ; dungeon_quest.c:4934      LDXI R2,[RP3+0]
.org 0x3DB4
    LDI R3,0x00 ; dungeon_quest.c:4935      LDI R3,0
.org 0x3DB7
    ADD16 RP0,RP1 ; dungeon_quest.c:4936      ADD16 RP0,RP1
.org 0x3DB9
    PUSH16 RP0 ; dungeon_quest.c:4937      PUSH16 RP0
.org 0x3DBB
    LDI16 RP0,0x0000 ; dungeon_quest.c:4938      LDI16 RP0,0x0000
.org 0x3DBF
    LDI R1,0x00 ; dungeon_quest.c:4939      LDI R1,0
.org 0x3DC2
    POP16 RP1 ; dungeon_quest.c:4940      POP16 RP1
.org 0x3DC4
    STX [RP1],R0 ; dungeon_quest.c:4941      STX [RP1],R0
.org 0x3DC6
    LDXI R0,[RP3+3] ; dungeon_quest.c:4942      LDXI R0,[RP3+3]
.org 0x3DC9
    LDI R1,0x00 ; dungeon_quest.c:4943      LDI R1,0
.org 0x3DCC
    LDI R1,0x00 ; dungeon_quest.c:4944      LDI R1,0
.org 0x3DCF
    PUSH16 RP0 ; dungeon_quest.c:4945      PUSH16 RP0
.org 0x3DD1
    LDXI R0,[RP3+4] ; dungeon_quest.c:4946      LDXI R0,[RP3+4]
.org 0x3DD4
    LDI R1,0x00 ; dungeon_quest.c:4947      LDI R1,0
.org 0x3DD7
    LDI R1,0x00 ; dungeon_quest.c:4948      LDI R1,0
.org 0x3DDA
    PUSH16 RP0 ; dungeon_quest.c:4949      PUSH16 RP0
.org 0x3DDC
    CALL 0x1640 ; dungeon_quest.c:4950      CALL c_63656C6C
.org 0x3DDF
    ADJSP +4 ; dungeon_quest.c:4951      ADJSP +4
.org 0x3DE1
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4953      LDI16 RP0,c_776F726C64
.org 0x3DE5
    PUSH16 RP0 ; dungeon_quest.c:4954      PUSH16 RP0
.org 0x3DE7
    LDXI R0,[RP3+1] ; dungeon_quest.c:4955      LDXI R0,[RP3+1]
.org 0x3DEA
    LDI R1,0x00 ; dungeon_quest.c:4956      LDI R1,0
.org 0x3DED
    LDI R1,0x00 ; dungeon_quest.c:4957      LDI R1,0
.org 0x3DF0
    PUSH16 RP0 ; dungeon_quest.c:4958      PUSH16 RP0
.org 0x3DF2
    LDXI R0,[RP3+2] ; dungeon_quest.c:4959      LDXI R0,[RP3+2]
.org 0x3DF5
    LDI R1,0x00 ; dungeon_quest.c:4960      LDI R1,0
.org 0x3DF8
    LDI R1,0x00 ; dungeon_quest.c:4961      LDI R1,0
.org 0x3DFB
    PUSH16 RP0 ; dungeon_quest.c:4962      PUSH16 RP0
.org 0x3DFD
    CALL 0x1515 ; dungeon_quest.c:4963      CALL c_706F73
.org 0x3E00
    ADJSP +4 ; dungeon_quest.c:4964      ADJSP +4
.org 0x3E02
    MOV16 RP1,RP0 ; dungeon_quest.c:4965      MOV16 RP1,RP0
.org 0x3E04
    POP16 RP0 ; dungeon_quest.c:4966      POP16 RP0
.org 0x3E06
    ADD16 RP0,RP1 ; dungeon_quest.c:4967      ADD16 RP0,RP1
.org 0x3E08
    LDX R0,[RP0] ; dungeon_quest.c:4968      LDX R0,[RP0]
.org 0x3E0A
    LDI R1,0x00 ; dungeon_quest.c:4969      LDI R1,0
.org 0x3E0D
    LDI16 RP1,0x0023 ; dungeon_quest.c:4970      LDI16 RP1,0x0023
.org 0x3E11
    CMP16 RP0,RP1 ; dungeon_quest.c:4971      CMP16 RP0,RP1
.org 0x3E13
    BNE +3 ; dungeon_quest.c:4972      BNE +3
.org 0x3E15
    JMP 0x3E61 ; dungeon_quest.c:4973      JMP L_541
.org 0x3E18
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4974      LDI16 RP0,c_776F726C64
.org 0x3E1C
    PUSH16 RP0 ; dungeon_quest.c:4975      PUSH16 RP0
.org 0x3E1E
    LDXI R0,[RP3+1] ; dungeon_quest.c:4976      LDXI R0,[RP3+1]
.org 0x3E21
    LDI R1,0x00 ; dungeon_quest.c:4977      LDI R1,0
.org 0x3E24
    LDI R1,0x00 ; dungeon_quest.c:4978      LDI R1,0
.org 0x3E27
    PUSH16 RP0 ; dungeon_quest.c:4979      PUSH16 RP0
.org 0x3E29
    LDXI R0,[RP3+2] ; dungeon_quest.c:4980      LDXI R0,[RP3+2]
.org 0x3E2C
    LDI R1,0x00 ; dungeon_quest.c:4981      LDI R1,0
.org 0x3E2F
    LDI R1,0x00 ; dungeon_quest.c:4982      LDI R1,0
.org 0x3E32
    PUSH16 RP0 ; dungeon_quest.c:4983      PUSH16 RP0
.org 0x3E34
    CALL 0x1515 ; dungeon_quest.c:4984      CALL c_706F73
.org 0x3E37
    ADJSP +4 ; dungeon_quest.c:4985      ADJSP +4
.org 0x3E39
    MOV16 RP1,RP0 ; dungeon_quest.c:4986      MOV16 RP1,RP0
.org 0x3E3B
    POP16 RP0 ; dungeon_quest.c:4987      POP16 RP0
.org 0x3E3D
    ADD16 RP0,RP1 ; dungeon_quest.c:4988      ADD16 RP0,RP1
.org 0x3E3F
    LDX R0,[RP0] ; dungeon_quest.c:4989      LDX R0,[RP0]
.org 0x3E41
    LDI R1,0x00 ; dungeon_quest.c:4990      LDI R1,0
.org 0x3E44
    LDI16 RP1,0x0045 ; dungeon_quest.c:4991      LDI16 RP1,0x0045
.org 0x3E48
    CMP16 RP0,RP1 ; dungeon_quest.c:4992      CMP16 RP0,RP1
.org 0x3E4A
    LDI16 RP0,0x0001 ; dungeon_quest.c:4993      LDI16 RP0,1
.org 0x3E4E
    BEQ +4 ; dungeon_quest.c:4994      BEQ +4
.org 0x3E50
    LDI16 RP0,0x0000 ; dungeon_quest.c:4995      LDI16 RP0,0
.org 0x3E54
    OR R0,R1 ; dungeon_quest.c:4996      OR R0,R1
.org 0x3E56
    LDI16 RP0,0x0000 ; dungeon_quest.c:4997      LDI16 RP0,0
.org 0x3E5A
    BEQ +2 ; dungeon_quest.c:4998      BEQ +2
.org 0x3E5C
    INC16 RP0 ; dungeon_quest.c:4999      INC16 RP0
.org 0x3E5E
    JMP 0x3E65 ; dungeon_quest.c:5000      JMP L_542
.org 0x3E61
    LDI16 RP0,0x0001 ; dungeon_quest.c:5002      LDI16 RP0,1
.org 0x3E65
    OR R0,R1 ; dungeon_quest.c:5004      OR R0,R1
.org 0x3E67
    BNE +3 ; dungeon_quest.c:5005      BNE +3
.org 0x3E69
    JMP 0x3E6F ; dungeon_quest.c:5006      JMP L_539
.org 0x3E6C
    JMP 0x3F85 ; dungeon_quest.c:5007      JMP L_495
.org 0x3E6F
    LDXI R0,[RP3+1] ; dungeon_quest.c:5010      LDXI R0,[RP3+1]
.org 0x3E72
    LDI R1,0x00 ; dungeon_quest.c:5011      LDI R1,0
.org 0x3E75
    LDI R1,0x00 ; dungeon_quest.c:5012      LDI R1,0
.org 0x3E78
    PUSH16 RP0 ; dungeon_quest.c:5013      PUSH16 RP0
.org 0x3E7A
    LDXI R0,[RP3+2] ; dungeon_quest.c:5014      LDXI R0,[RP3+2]
.org 0x3E7D
    LDI R1,0x00 ; dungeon_quest.c:5015      LDI R1,0
.org 0x3E80
    LDI R1,0x00 ; dungeon_quest.c:5016      LDI R1,0
.org 0x3E83
    PUSH16 RP0 ; dungeon_quest.c:5017      PUSH16 RP0
.org 0x3E85
    CALL 0x2D5B ; dungeon_quest.c:5018      CALL c_656E656D795F6174
.org 0x3E88
    ADJSP +4 ; dungeon_quest.c:5019      ADJSP +4
.org 0x3E8A
    LDI R1,0x00 ; dungeon_quest.c:5020      LDI R1,0
.org 0x3E8D
    STXI [RP3+5],R0 ; dungeon_quest.c:5021      STXI [RP3+5],R0
.org 0x3E90
    LDXI R0,[RP3+5] ; dungeon_quest.c:5022      LDXI R0,[RP3+5]
.org 0x3E93
    LDI R1,0x00 ; dungeon_quest.c:5023      LDI R1,0
.org 0x3E96
    LDI16 RP1,0x00FF ; dungeon_quest.c:5024      LDI16 RP1,0x00FF
.org 0x3E9A
    CMP16 RP0,RP1 ; dungeon_quest.c:5025      CMP16 RP0,RP1
.org 0x3E9C
    BNE +3 ; dungeon_quest.c:5026      BNE +3
.org 0x3E9E
    JMP 0x3F1B ; dungeon_quest.c:5027      JMP L_543
.org 0x3EA1
    LDI16 RP0,0x8F3C ; dungeon_quest.c:5028      LDI16 RP0,c_6568
.org 0x3EA5
    LDXI R2,[RP3+5] ; dungeon_quest.c:5029      LDXI R2,[RP3+5]
.org 0x3EA8
    LDI R3,0x00 ; dungeon_quest.c:5030      LDI R3,0
.org 0x3EAB
    ADD16 RP0,RP1 ; dungeon_quest.c:5031      ADD16 RP0,RP1
.org 0x3EAD
    PUSH16 RP0 ; dungeon_quest.c:5032      PUSH16 RP0
.org 0x3EAF
    LDX R0,[RP0] ; dungeon_quest.c:5033      LDX R0,[RP0]
.org 0x3EB1
    LDI R1,0x00 ; dungeon_quest.c:5034      LDI R1,0
.org 0x3EB4
    DEC16 RP0 ; dungeon_quest.c:5035      DEC16 RP0
.org 0x3EB6
    LDI R1,0x00 ; dungeon_quest.c:5036      LDI R1,0
.org 0x3EB9
    POP16 RP1 ; dungeon_quest.c:5037      POP16 RP1
.org 0x3EBB
    STX [RP1],R0 ; dungeon_quest.c:5038      STX [RP1],R0
.org 0x3EBD
    LDI16 RP0,0x8F3C ; dungeon_quest.c:5039      LDI16 RP0,c_6568
.org 0x3EC1
    LDXI R2,[RP3+5] ; dungeon_quest.c:5040      LDXI R2,[RP3+5]
.org 0x3EC4
    LDI R3,0x00 ; dungeon_quest.c:5041      LDI R3,0
.org 0x3EC7
    ADD16 RP0,RP1 ; dungeon_quest.c:5042      ADD16 RP0,RP1
.org 0x3EC9
    LDX R0,[RP0] ; dungeon_quest.c:5043      LDX R0,[RP0]
.org 0x3ECB
    LDI R1,0x00 ; dungeon_quest.c:5044      LDI R1,0
.org 0x3ECE
    OR R0,R1 ; dungeon_quest.c:5045      OR R0,R1
.org 0x3ED0
    LDI16 RP0,0x0000 ; dungeon_quest.c:5046      LDI16 RP0,0
.org 0x3ED4
    BNE +2 ; dungeon_quest.c:5047      BNE +2
.org 0x3ED6
    INC16 RP0 ; dungeon_quest.c:5048      INC16 RP0
.org 0x3ED8
    OR R0,R1 ; dungeon_quest.c:5049      OR R0,R1
.org 0x3EDA
    BNE +3 ; dungeon_quest.c:5050      BNE +3
.org 0x3EDC
    JMP 0x3EEF ; dungeon_quest.c:5051      JMP L_546
.org 0x3EDF
    LD R0,[0x8F59] ; dungeon_quest.c:5052      LD R0,[c_6B696C6C73]
.org 0x3EE3
    LDI R1,0x00 ; dungeon_quest.c:5053      LDI R1,0
.org 0x3EE6
    INC16 RP0 ; dungeon_quest.c:5054      INC16 RP0
.org 0x3EE8
    LDI R1,0x00 ; dungeon_quest.c:5055      LDI R1,0
.org 0x3EEB
    ST [0x8F59],R0 ; dungeon_quest.c:5056      ST [c_6B696C6C73+0],R0
.org 0x3EEF
    LDI16 RP0,0x0006 ; dungeon_quest.c:5058      LDI16 RP0,0x0006
.org 0x3EF3
    LDI R1,0x00 ; dungeon_quest.c:5059      LDI R1,0
.org 0x3EF6
    PUSH16 RP0 ; dungeon_quest.c:5060      PUSH16 RP0
.org 0x3EF8
    CALL 0x1E83 ; dungeon_quest.c:5061      CALL c_656666656374
.org 0x3EFB
    ADJSP +2 ; dungeon_quest.c:5062      ADJSP +2
.org 0x3EFD
    LDXI R0,[RP3+1] ; dungeon_quest.c:5063      LDXI R0,[RP3+1]
.org 0x3F00
    LDI R1,0x00 ; dungeon_quest.c:5064      LDI R1,0
.org 0x3F03
    LDI R1,0x00 ; dungeon_quest.c:5065      LDI R1,0
.org 0x3F06
    PUSH16 RP0 ; dungeon_quest.c:5066      PUSH16 RP0
.org 0x3F08
    LDXI R0,[RP3+2] ; dungeon_quest.c:5067      LDXI R0,[RP3+2]
.org 0x3F0B
    LDI R1,0x00 ; dungeon_quest.c:5068      LDI R1,0
.org 0x3F0E
    LDI R1,0x00 ; dungeon_quest.c:5069      LDI R1,0
.org 0x3F11
    PUSH16 RP0 ; dungeon_quest.c:5070      PUSH16 RP0
.org 0x3F13
    CALL 0x1640 ; dungeon_quest.c:5071      CALL c_63656C6C
.org 0x3F16
    ADJSP +4 ; dungeon_quest.c:5072      ADJSP +4
.org 0x3F18
    JMP 0x3F85 ; dungeon_quest.c:5073      JMP L_495
.org 0x3F1B
    LDI16 RP0,0x8F44 ; dungeon_quest.c:5077      LDI16 RP0,c_6278
.org 0x3F1F
    LDXI R2,[RP3+0] ; dungeon_quest.c:5078      LDXI R2,[RP3+0]
.org 0x3F22
    LDI R3,0x00 ; dungeon_quest.c:5079      LDI R3,0
.org 0x3F25
    ADD16 RP0,RP1 ; dungeon_quest.c:5080      ADD16 RP0,RP1
.org 0x3F27
    PUSH16 RP0 ; dungeon_quest.c:5081      PUSH16 RP0
.org 0x3F29
    LDXI R0,[RP3+1] ; dungeon_quest.c:5082      LDXI R0,[RP3+1]
.org 0x3F2C
    LDI R1,0x00 ; dungeon_quest.c:5083      LDI R1,0
.org 0x3F2F
    LDI R1,0x00 ; dungeon_quest.c:5084      LDI R1,0
.org 0x3F32
    POP16 RP1 ; dungeon_quest.c:5085      POP16 RP1
.org 0x3F34
    STX [RP1],R0 ; dungeon_quest.c:5086      STX [RP1],R0
.org 0x3F36
    LDI16 RP0,0x8F48 ; dungeon_quest.c:5087      LDI16 RP0,c_6279
.org 0x3F3A
    LDXI R2,[RP3+0] ; dungeon_quest.c:5088      LDXI R2,[RP3+0]
.org 0x3F3D
    LDI R3,0x00 ; dungeon_quest.c:5089      LDI R3,0
.org 0x3F40
    ADD16 RP0,RP1 ; dungeon_quest.c:5090      ADD16 RP0,RP1
.org 0x3F42
    PUSH16 RP0 ; dungeon_quest.c:5091      PUSH16 RP0
.org 0x3F44
    LDXI R0,[RP3+2] ; dungeon_quest.c:5092      LDXI R0,[RP3+2]
.org 0x3F47
    LDI R1,0x00 ; dungeon_quest.c:5093      LDI R1,0
.org 0x3F4A
    LDI R1,0x00 ; dungeon_quest.c:5094      LDI R1,0
.org 0x3F4D
    POP16 RP1 ; dungeon_quest.c:5095      POP16 RP1
.org 0x3F4F
    STX [RP1],R0 ; dungeon_quest.c:5096      STX [RP1],R0
.org 0x3F51
    LDI16 RP0,0x8F50 ; dungeon_quest.c:5097      LDI16 RP0,c_616374697665
.org 0x3F55
    LDXI R2,[RP3+0] ; dungeon_quest.c:5098      LDXI R2,[RP3+0]
.org 0x3F58
    LDI R3,0x00 ; dungeon_quest.c:5099      LDI R3,0
.org 0x3F5B
    ADD16 RP0,RP1 ; dungeon_quest.c:5100      ADD16 RP0,RP1
.org 0x3F5D
    PUSH16 RP0 ; dungeon_quest.c:5101      PUSH16 RP0
.org 0x3F5F
    LDI16 RP0,0x0001 ; dungeon_quest.c:5102      LDI16 RP0,0x0001
.org 0x3F63
    LDI R1,0x00 ; dungeon_quest.c:5103      LDI R1,0
.org 0x3F66
    POP16 RP1 ; dungeon_quest.c:5104      POP16 RP1
.org 0x3F68
    STX [RP1],R0 ; dungeon_quest.c:5105      STX [RP1],R0
.org 0x3F6A
    LDXI R0,[RP3+1] ; dungeon_quest.c:5106      LDXI R0,[RP3+1]
.org 0x3F6D
    LDI R1,0x00 ; dungeon_quest.c:5107      LDI R1,0
.org 0x3F70
    LDI R1,0x00 ; dungeon_quest.c:5108      LDI R1,0
.org 0x3F73
    PUSH16 RP0 ; dungeon_quest.c:5109      PUSH16 RP0
.org 0x3F75
    LDXI R0,[RP3+2] ; dungeon_quest.c:5110      LDXI R0,[RP3+2]
.org 0x3F78
    LDI R1,0x00 ; dungeon_quest.c:5111      LDI R1,0
.org 0x3F7B
    LDI R1,0x00 ; dungeon_quest.c:5112      LDI R1,0
.org 0x3F7E
    PUSH16 RP0 ; dungeon_quest.c:5113      PUSH16 RP0
.org 0x3F80
    CALL 0x1640 ; dungeon_quest.c:5114      CALL c_63656C6C
.org 0x3F83
    ADJSP +4 ; dungeon_quest.c:5115      ADJSP +4
.org 0x3F85
    LDXI R0,[RP3+0] ; dungeon_quest.c:5119      LDXI R0,[RP3+0]
.org 0x3F88
    LDI R1,0x00 ; dungeon_quest.c:5120      LDI R1,0
.org 0x3F8B
    INC16 RP0 ; dungeon_quest.c:5121      INC16 RP0
.org 0x3F8D
    LDI R1,0x00 ; dungeon_quest.c:5122      LDI R1,0
.org 0x3F90
    STXI [RP3+0],R0 ; dungeon_quest.c:5123      STXI [RP3+0],R0
.org 0x3F93
    JMP 0x3941 ; dungeon_quest.c:5124      JMP L_494
.org 0x3F96
    LDI16 RP0,0x0000 ; dungeon_quest.c:5128      LDI16 RP0,0
.org 0x3F9A
    LDI16 RP1,0x000C ; dungeon_quest.c:5130      LDI16 RP1,12
.org 0x3F9E
    ADD16 RP3,RP1 ; dungeon_quest.c:5131      ADD16 RP3,RP1
.org 0x3FA0
    RET ; dungeon_quest.c:5132      RET
.org 0x3FA1
    LDI16 RP1,0x000C ; dungeon_quest.c:5136      LDI16 RP1,12
.org 0x3FA5
    SUB16 RP3,RP1 ; dungeon_quest.c:5137      SUB16 RP3,RP1
.org 0x3FA7
    LDI16 RP1,0xA000 ; dungeon_quest.c:5138      LDI16 RP1,0xA000
.org 0x3FAB
    CMP16 RP3,RP1 ; dungeon_quest.c:5139      CMP16 RP3,RP1
.org 0x3FAD
    BHS +3 ; dungeon_quest.c:5140      BHS +3
.org 0x3FAF
    JMP 0x494E ; dungeon_quest.c:5141      JMP __frame_fault
.org 0x3FB2
    LDS16 RP0,[SP+2] ; dungeon_quest.c:5142      LDS16 RP0,[SP+2]
.org 0x3FB5
    STXI [RP3+0],R0 ; dungeon_quest.c:5143      STXI [RP3+0],R0
.org 0x3FB8
    LD R0,[0x8F28] ; dungeon_quest.c:5152      LD R0,[c_7078]
.org 0x3FBC
    LDI R1,0x00 ; dungeon_quest.c:5153      LDI R1,0
.org 0x3FBF
    LDI R1,0x00 ; dungeon_quest.c:5154      LDI R1,0
.org 0x3FC2
    STXI [RP3+1],R0 ; dungeon_quest.c:5155      STXI [RP3+1],R0
.org 0x3FC5
    LD R0,[0x8F29] ; dungeon_quest.c:5156      LD R0,[c_7079]
.org 0x3FC9
    LDI R1,0x00 ; dungeon_quest.c:5157      LDI R1,0
.org 0x3FCC
    LDI R1,0x00 ; dungeon_quest.c:5158      LDI R1,0
.org 0x3FCF
    STXI [RP3+2],R0 ; dungeon_quest.c:5159      STXI [RP3+2],R0
.org 0x3FD2
    LDXI R0,[RP3+0] ; dungeon_quest.c:5161      LDXI R0,[RP3+0]
.org 0x3FD5
    LDI R1,0x00 ; dungeon_quest.c:5162      LDI R1,0
.org 0x3FD8
    LDI16 RP1,0x0010 ; dungeon_quest.c:5163      LDI16 RP1,0x0010
.org 0x3FDC
    AND R0,R2 ; dungeon_quest.c:5164      AND R0,R2
.org 0x3FDE
    AND R1,R3 ; dungeon_quest.c:5165      AND R1,R3
.org 0x3FE0
    OR R0,R1 ; dungeon_quest.c:5166      OR R0,R1
.org 0x3FE2
    BNE +3 ; dungeon_quest.c:5167      BNE +3
.org 0x3FE4
    JMP 0x4003 ; dungeon_quest.c:5168      JMP L_557
.org 0x3FE7
    LDXI R0,[RP3+2] ; dungeon_quest.c:5169      LDXI R0,[RP3+2]
.org 0x3FEA
    LDI R1,0x00 ; dungeon_quest.c:5170      LDI R1,0
.org 0x3FED
    DEC16 RP0 ; dungeon_quest.c:5171      DEC16 RP0
.org 0x3FEF
    LDI R1,0x00 ; dungeon_quest.c:5172      LDI R1,0
.org 0x3FF2
    STXI [RP3+2],R0 ; dungeon_quest.c:5173      STXI [RP3+2],R0
.org 0x3FF5
    LDI16 RP0,0x0010 ; dungeon_quest.c:5174      LDI16 RP0,0x0010
.org 0x3FF9
    LDI R1,0x00 ; dungeon_quest.c:5175      LDI R1,0
.org 0x3FFC
    ST [0x8F54],R0 ; dungeon_quest.c:5176      ST [c_666163696E67+0],R0
.org 0x4000
    JMP 0x409D ; dungeon_quest.c:5178      JMP L_558
.org 0x4003
    LDXI R0,[RP3+0] ; dungeon_quest.c:5180      LDXI R0,[RP3+0]
.org 0x4006
    LDI R1,0x00 ; dungeon_quest.c:5181      LDI R1,0
.org 0x4009
    LDI16 RP1,0x0020 ; dungeon_quest.c:5182      LDI16 RP1,0x0020
.org 0x400D
    AND R0,R2 ; dungeon_quest.c:5183      AND R0,R2
.org 0x400F
    AND R1,R3 ; dungeon_quest.c:5184      AND R1,R3
.org 0x4011
    OR R0,R1 ; dungeon_quest.c:5185      OR R0,R1
.org 0x4013
    BNE +3 ; dungeon_quest.c:5186      BNE +3
.org 0x4015
    JMP 0x4034 ; dungeon_quest.c:5187      JMP L_560
.org 0x4018
    LDXI R0,[RP3+2] ; dungeon_quest.c:5188      LDXI R0,[RP3+2]
.org 0x401B
    LDI R1,0x00 ; dungeon_quest.c:5189      LDI R1,0
.org 0x401E
    INC16 RP0 ; dungeon_quest.c:5190      INC16 RP0
.org 0x4020
    LDI R1,0x00 ; dungeon_quest.c:5191      LDI R1,0
.org 0x4023
    STXI [RP3+2],R0 ; dungeon_quest.c:5192      STXI [RP3+2],R0
.org 0x4026
    LDI16 RP0,0x0020 ; dungeon_quest.c:5193      LDI16 RP0,0x0020
.org 0x402A
    LDI R1,0x00 ; dungeon_quest.c:5194      LDI R1,0
.org 0x402D
    ST [0x8F54],R0 ; dungeon_quest.c:5195      ST [c_666163696E67+0],R0
.org 0x4031
    JMP 0x409D ; dungeon_quest.c:5197      JMP L_561
.org 0x4034
    LDXI R0,[RP3+0] ; dungeon_quest.c:5199      LDXI R0,[RP3+0]
.org 0x4037
    LDI R1,0x00 ; dungeon_quest.c:5200      LDI R1,0
.org 0x403A
    LDI16 RP1,0x0040 ; dungeon_quest.c:5201      LDI16 RP1,0x0040
.org 0x403E
    AND R0,R2 ; dungeon_quest.c:5202      AND R0,R2
.org 0x4040
    AND R1,R3 ; dungeon_quest.c:5203      AND R1,R3
.org 0x4042
    OR R0,R1 ; dungeon_quest.c:5204      OR R0,R1
.org 0x4044
    BNE +3 ; dungeon_quest.c:5205      BNE +3
.org 0x4046
    JMP 0x4065 ; dungeon_quest.c:5206      JMP L_563
.org 0x4049
    LDXI R0,[RP3+1] ; dungeon_quest.c:5207      LDXI R0,[RP3+1]
.org 0x404C
    LDI R1,0x00 ; dungeon_quest.c:5208      LDI R1,0
.org 0x404F
    DEC16 RP0 ; dungeon_quest.c:5209      DEC16 RP0
.org 0x4051
    LDI R1,0x00 ; dungeon_quest.c:5210      LDI R1,0
.org 0x4054
    STXI [RP3+1],R0 ; dungeon_quest.c:5211      STXI [RP3+1],R0
.org 0x4057
    LDI16 RP0,0x0040 ; dungeon_quest.c:5212      LDI16 RP0,0x0040
.org 0x405B
    LDI R1,0x00 ; dungeon_quest.c:5213      LDI R1,0
.org 0x405E
    ST [0x8F54],R0 ; dungeon_quest.c:5214      ST [c_666163696E67+0],R0
.org 0x4062
    JMP 0x409D ; dungeon_quest.c:5216      JMP L_564
.org 0x4065
    LDXI R0,[RP3+0] ; dungeon_quest.c:5218      LDXI R0,[RP3+0]
.org 0x4068
    LDI R1,0x00 ; dungeon_quest.c:5219      LDI R1,0
.org 0x406B
    LDI16 RP1,0x0080 ; dungeon_quest.c:5220      LDI16 RP1,0x0080
.org 0x406F
    AND R0,R2 ; dungeon_quest.c:5221      AND R0,R2
.org 0x4071
    AND R1,R3 ; dungeon_quest.c:5222      AND R1,R3
.org 0x4073
    OR R0,R1 ; dungeon_quest.c:5223      OR R0,R1
.org 0x4075
    BNE +3 ; dungeon_quest.c:5224      BNE +3
.org 0x4077
    JMP 0x4096 ; dungeon_quest.c:5225      JMP L_566
.org 0x407A
    LDXI R0,[RP3+1] ; dungeon_quest.c:5226      LDXI R0,[RP3+1]
.org 0x407D
    LDI R1,0x00 ; dungeon_quest.c:5227      LDI R1,0
.org 0x4080
    INC16 RP0 ; dungeon_quest.c:5228      INC16 RP0
.org 0x4082
    LDI R1,0x00 ; dungeon_quest.c:5229      LDI R1,0
.org 0x4085
    STXI [RP3+1],R0 ; dungeon_quest.c:5230      STXI [RP3+1],R0
.org 0x4088
    LDI16 RP0,0x0080 ; dungeon_quest.c:5231      LDI16 RP0,0x0080
.org 0x408C
    LDI R1,0x00 ; dungeon_quest.c:5232      LDI R1,0
.org 0x408F
    ST [0x8F54],R0 ; dungeon_quest.c:5233      ST [c_666163696E67+0],R0
.org 0x4093
    JMP 0x409D ; dungeon_quest.c:5235      JMP L_567
.org 0x4096
    LDI16 RP0,0x0000 ; dungeon_quest.c:5237      LDI16 RP0,0
.org 0x409A
    JMP 0x434A ; dungeon_quest.c:5238      JMP L_548
.org 0x409D
    LDXI R0,[RP3+1] ; dungeon_quest.c:5244      LDXI R0,[RP3+1]
.org 0x40A0
    LDI R1,0x00 ; dungeon_quest.c:5245      LDI R1,0
.org 0x40A3
    LDI R1,0x00 ; dungeon_quest.c:5246      LDI R1,0
.org 0x40A6
    PUSH16 RP0 ; dungeon_quest.c:5247      PUSH16 RP0
.org 0x40A8
    LDXI R0,[RP3+2] ; dungeon_quest.c:5248      LDXI R0,[RP3+2]
.org 0x40AB
    LDI R1,0x00 ; dungeon_quest.c:5249      LDI R1,0
.org 0x40AE
    LDI R1,0x00 ; dungeon_quest.c:5250      LDI R1,0
.org 0x40B1
    PUSH16 RP0 ; dungeon_quest.c:5251      PUSH16 RP0
.org 0x40B3
    CALL 0x1515 ; dungeon_quest.c:5252      CALL c_706F73
.org 0x40B6
    ADJSP +4 ; dungeon_quest.c:5253      ADJSP +4
.org 0x40B8
    STXI16 [RP3+6],RP0 ; dungeon_quest.c:5254      STXI16 [RP3+6],RP0
.org 0x40BB
    LDI16 RP0,0x8BFE ; dungeon_quest.c:5255      LDI16 RP0,c_776F726C64
.org 0x40BF
    LDXI16 RP1,[RP3+6] ; dungeon_quest.c:5256      LDXI16 RP1,[RP3+6]
.org 0x40C2
    ADD16 RP0,RP1 ; dungeon_quest.c:5257      ADD16 RP0,RP1
.org 0x40C4
    LDX R0,[RP0] ; dungeon_quest.c:5258      LDX R0,[RP0]
.org 0x40C6
    LDI R1,0x00 ; dungeon_quest.c:5259      LDI R1,0
.org 0x40C9
    LDI R1,0x00 ; dungeon_quest.c:5260      LDI R1,0
.org 0x40CC
    STXI [RP3+3],R0 ; dungeon_quest.c:5261      STXI [RP3+3],R0
.org 0x40CF
    LDXI R0,[RP3+3] ; dungeon_quest.c:5262      LDXI R0,[RP3+3]
.org 0x40D2
    LDI R1,0x00 ; dungeon_quest.c:5263      LDI R1,0
.org 0x40D5
    LDI16 RP1,0x0023 ; dungeon_quest.c:5264      LDI16 RP1,0x0023
.org 0x40D9
    CMP16 RP0,RP1 ; dungeon_quest.c:5265      CMP16 RP0,RP1
.org 0x40DB
    BEQ +3 ; dungeon_quest.c:5266      BEQ +3
.org 0x40DD
    JMP 0x40E7 ; dungeon_quest.c:5267      JMP L_569
.org 0x40E0
    LDI16 RP0,0x0000 ; dungeon_quest.c:5268      LDI16 RP0,0
.org 0x40E4
    JMP 0x434A ; dungeon_quest.c:5269      JMP L_548
.org 0x40E7
    LDXI R0,[RP3+1] ; dungeon_quest.c:5272      LDXI R0,[RP3+1]
.org 0x40EA
    LDI R1,0x00 ; dungeon_quest.c:5273      LDI R1,0
.org 0x40ED
    LDI R1,0x00 ; dungeon_quest.c:5274      LDI R1,0
.org 0x40F0
    PUSH16 RP0 ; dungeon_quest.c:5275      PUSH16 RP0
.org 0x40F2
    LDXI R0,[RP3+2] ; dungeon_quest.c:5276      LDXI R0,[RP3+2]
.org 0x40F5
    LDI R1,0x00 ; dungeon_quest.c:5277      LDI R1,0
.org 0x40F8
    LDI R1,0x00 ; dungeon_quest.c:5278      LDI R1,0
.org 0x40FB
    PUSH16 RP0 ; dungeon_quest.c:5279      PUSH16 RP0
.org 0x40FD
    CALL 0x2D5B ; dungeon_quest.c:5280      CALL c_656E656D795F6174
.org 0x4100
    ADJSP +4 ; dungeon_quest.c:5281      ADJSP +4
.org 0x4102
    LDI16 RP1,0x00FF ; dungeon_quest.c:5282      LDI16 RP1,0x00FF
.org 0x4106
    CMP16 RP0,RP1 ; dungeon_quest.c:5283      CMP16 RP0,RP1
.org 0x4108
    BNE +3 ; dungeon_quest.c:5284      BNE +3
.org 0x410A
    JMP 0x4117 ; dungeon_quest.c:5285      JMP L_571
.org 0x410D
    CALL 0x2E53 ; dungeon_quest.c:5286      CALL c_68757274
.org 0x4110
    LDI16 RP0,0x0000 ; dungeon_quest.c:5287      LDI16 RP0,0
.org 0x4114
    JMP 0x434A ; dungeon_quest.c:5288      JMP L_548
.org 0x4117
    LDXI R0,[RP3+3] ; dungeon_quest.c:5292      LDXI R0,[RP3+3]
.org 0x411A
    LDI R1,0x00 ; dungeon_quest.c:5293      LDI R1,0
.org 0x411D
    LDI16 RP1,0x0045 ; dungeon_quest.c:5294      LDI16 RP1,0x0045
.org 0x4121
    CMP16 RP0,RP1 ; dungeon_quest.c:5295      CMP16 RP0,RP1
.org 0x4123
    BEQ +3 ; dungeon_quest.c:5296      BEQ +3
.org 0x4125
    JMP 0x4209 ; dungeon_quest.c:5297      JMP L_574
.org 0x4128
    LD R0,[0x8F26] ; dungeon_quest.c:5298      LD R0,[c_6B6579]
.org 0x412C
    LDI R1,0x00 ; dungeon_quest.c:5299      LDI R1,0
.org 0x412F
    OR R0,R1 ; dungeon_quest.c:5300      OR R0,R1
.org 0x4131
    LDI16 RP0,0x0000 ; dungeon_quest.c:5301      LDI16 RP0,0
.org 0x4135
    BNE +2 ; dungeon_quest.c:5302      BNE +2
.org 0x4137
    INC16 RP0 ; dungeon_quest.c:5303      INC16 RP0
.org 0x4139
    OR R0,R1 ; dungeon_quest.c:5304      OR R0,R1
.org 0x413B
    BNE +3 ; dungeon_quest.c:5305      BNE +3
.org 0x413D
    JMP 0x4147 ; dungeon_quest.c:5306      JMP L_577
.org 0x4140
    LDI16 RP0,0x0000 ; dungeon_quest.c:5307      LDI16 RP0,0
.org 0x4144
    JMP 0x434A ; dungeon_quest.c:5308      JMP L_548
.org 0x4147
    LD R0,[0x8F23] ; dungeon_quest.c:5310      LD R0,[c_6C6576656C]
.org 0x414B
    LDI R1,0x00 ; dungeon_quest.c:5311      LDI R1,0
.org 0x414E
    LDI16 RP1,0x0002 ; dungeon_quest.c:5312      LDI16 RP1,0x0002
.org 0x4152
    CMP16 RP0,RP1 ; dungeon_quest.c:5313      CMP16 RP0,RP1
.org 0x4154
    BEQ +3 ; dungeon_quest.c:5314      BEQ +3
.org 0x4156
    JMP 0x416E ; dungeon_quest.c:5315      JMP L_579
.org 0x4159
    LDI16 RP0,0x0002 ; dungeon_quest.c:5316      LDI16 RP0,0x0002
.org 0x415D
    LDI R1,0x00 ; dungeon_quest.c:5317      LDI R1,0
.org 0x4160
    PUSH16 RP0 ; dungeon_quest.c:5318      PUSH16 RP0
.org 0x4162
    CALL 0x2B9D ; dungeon_quest.c:5319      CALL c_73637265656E
.org 0x4165
    ADJSP +2 ; dungeon_quest.c:5320      ADJSP +2
.org 0x4167
    LDI16 RP0,0x0000 ; dungeon_quest.c:5321      LDI16 RP0,0
.org 0x416B
    JMP 0x434A ; dungeon_quest.c:5322      JMP L_548
.org 0x416E
    LD R0,[0x8F23] ; dungeon_quest.c:5325      LD R0,[c_6C6576656C]
.org 0x4172
    LDI R1,0x00 ; dungeon_quest.c:5326      LDI R1,0
.org 0x4175
    INC16 RP0 ; dungeon_quest.c:5327      INC16 RP0
.org 0x4177
    LDI R1,0x00 ; dungeon_quest.c:5328      LDI R1,0
.org 0x417A
    ST [0x8F23],R0 ; dungeon_quest.c:5329      ST [c_6C6576656C+0],R0
.org 0x417E
    CALL 0x2053 ; dungeon_quest.c:5330      CALL c_73696C656E6365
.org 0x4181
    LDI16 RP0,0x0004 ; dungeon_quest.c:5331      LDI16 RP0,0x0004
.org 0x4185
    LDI R1,0x00 ; dungeon_quest.c:5332      LDI R1,0
.org 0x4188
    ST [0x8F27],R0 ; dungeon_quest.c:5333      ST [c_7374617465+0],R0
.org 0x418C
    CALL 0x18DD ; dungeon_quest.c:5334      CALL c_626C616E6B
.org 0x418F
    LDI16 RP0,0x000C ; dungeon_quest.c:5335      LDI16 RP0,0x000C
.org 0x4193
    LDI R1,0x00 ; dungeon_quest.c:5336      LDI R1,0
.org 0x4196
    PUSH16 RP0 ; dungeon_quest.c:5337      PUSH16 RP0
.org 0x4198
    LDI16 RP0,0x0009 ; dungeon_quest.c:5338      LDI16 RP0,0x0009
.org 0x419C
    LDI R1,0x00 ; dungeon_quest.c:5339      LDI R1,0
.org 0x419F
    PUSH16 RP0 ; dungeon_quest.c:5340      PUSH16 RP0
.org 0x41A1
    LDI16 RP0,0x4AC5 ; dungeon_quest.c:5341      LDI16 RP0,str_15
.org 0x41A5
    PUSH16 RP0 ; dungeon_quest.c:5342      PUSH16 RP0
.org 0x41A7
    CALL 0x1336 ; dungeon_quest.c:5343      CALL c_746578745F6174
.org 0x41AA
    ADJSP +6 ; dungeon_quest.c:5344      ADJSP +6
.org 0x41AC
    LDI16 RP0,0x000B ; dungeon_quest.c:5345      LDI16 RP0,0x000B
.org 0x41B0
    LDI R1,0x00 ; dungeon_quest.c:5346      LDI R1,0
.org 0x41B3
    PUSH16 RP0 ; dungeon_quest.c:5347      PUSH16 RP0
.org 0x41B5
    LDI16 RP0,0x000E ; dungeon_quest.c:5348      LDI16 RP0,0x000E
.org 0x41B9
    LDI R1,0x00 ; dungeon_quest.c:5349      LDI R1,0
.org 0x41BC
    PUSH16 RP0 ; dungeon_quest.c:5350      PUSH16 RP0
.org 0x41BE
    LDI16 RP0,0x4AD3 ; dungeon_quest.c:5351      LDI16 RP0,str_16
.org 0x41C2
    PUSH16 RP0 ; dungeon_quest.c:5352      PUSH16 RP0
.org 0x41C4
    CALL 0x1336 ; dungeon_quest.c:5353      CALL c_746578745F6174
.org 0x41C7
    ADJSP +6 ; dungeon_quest.c:5354      ADJSP +6
.org 0x41C9
    LDI16 RP0,0x001B ; dungeon_quest.c:5355      LDI16 RP0,0x001B
.org 0x41CD
    LDI R1,0x00 ; dungeon_quest.c:5356      LDI R1,0
.org 0x41D0
    PUSH16 RP0 ; dungeon_quest.c:5357      PUSH16 RP0
.org 0x41D2
    LDI16 RP0,0x000E ; dungeon_quest.c:5358      LDI16 RP0,0x000E
.org 0x41D6
    LDI R1,0x00 ; dungeon_quest.c:5359      LDI R1,0
.org 0x41D9
    PUSH16 RP0 ; dungeon_quest.c:5360      PUSH16 RP0
.org 0x41DB
    LD R0,[0x8F23] ; dungeon_quest.c:5361      LD R0,[c_6C6576656C]
.org 0x41DF
    LDI R1,0x00 ; dungeon_quest.c:5362      LDI R1,0
.org 0x41E2
    INC16 RP0 ; dungeon_quest.c:5363      INC16 RP0
.org 0x41E4
    LDI R1,0x00 ; dungeon_quest.c:5364      LDI R1,0
.org 0x41E7
    LDI R1,0x00 ; dungeon_quest.c:5365      LDI R1,0
.org 0x41EA
    PUSH16 RP0 ; dungeon_quest.c:5366      PUSH16 RP0
.org 0x41EC
    CALL 0x13D9 ; dungeon_quest.c:5367      CALL c_6E756D626572
.org 0x41EF
    ADJSP +6 ; dungeon_quest.c:5368      ADJSP +6
.org 0x41F1
    LDI16 RP0,0xF100 ; dungeon_quest.c:5369      LDI16 RP0,0xF100
.org 0x41F5
    PUSH16 RP0 ; dungeon_quest.c:5370      PUSH16 RP0
.org 0x41F7
    LDI16 RP0,0x0005 ; dungeon_quest.c:5371      LDI16 RP0,0x0005
.org 0x41FB
    LDI R1,0x00 ; dungeon_quest.c:5372      LDI R1,0
.org 0x41FE
    POP16 RP1 ; dungeon_quest.c:5373      POP16 RP1
.org 0x4200
    STX [RP1],R0 ; dungeon_quest.c:5374      STX [RP1],R0
.org 0x4202
    LDI16 RP0,0x0000 ; dungeon_quest.c:5375      LDI16 RP0,0
.org 0x4206
    JMP 0x434A ; dungeon_quest.c:5376      JMP L_548
.org 0x4209
    LD R0,[0x8F28] ; dungeon_quest.c:5380      LD R0,[c_7078]
.org 0x420D
    LDI R1,0x00 ; dungeon_quest.c:5381      LDI R1,0
.org 0x4210
    LDI R1,0x00 ; dungeon_quest.c:5382      LDI R1,0
.org 0x4213
    STXI [RP3+4],R0 ; dungeon_quest.c:5383      STXI [RP3+4],R0
.org 0x4216
    LD R0,[0x8F29] ; dungeon_quest.c:5384      LD R0,[c_7079]
.org 0x421A
    LDI R1,0x00 ; dungeon_quest.c:5385      LDI R1,0
.org 0x421D
    LDI R1,0x00 ; dungeon_quest.c:5386      LDI R1,0
.org 0x4220
    STXI [RP3+5],R0 ; dungeon_quest.c:5387      STXI [RP3+5],R0
.org 0x4223
    LDXI R0,[RP3+1] ; dungeon_quest.c:5388      LDXI R0,[RP3+1]
.org 0x4226
    LDI R1,0x00 ; dungeon_quest.c:5389      LDI R1,0
.org 0x4229
    LDI R1,0x00 ; dungeon_quest.c:5390      LDI R1,0
.org 0x422C
    ST [0x8F28],R0 ; dungeon_quest.c:5391      ST [c_7078+0],R0
.org 0x4230
    LDXI R0,[RP3+2] ; dungeon_quest.c:5392      LDXI R0,[RP3+2]
.org 0x4233
    LDI R1,0x00 ; dungeon_quest.c:5393      LDI R1,0
.org 0x4236
    LDI R1,0x00 ; dungeon_quest.c:5394      LDI R1,0
.org 0x4239
    ST [0x8F29],R0 ; dungeon_quest.c:5395      ST [c_7079+0],R0
.org 0x423D
    LDXI R0,[RP3+3] ; dungeon_quest.c:5397      LDXI R0,[RP3+3]
.org 0x4240
    LDI R1,0x00 ; dungeon_quest.c:5398      LDI R1,0
.org 0x4243
    LDI16 RP1,0x004B ; dungeon_quest.c:5399      LDI16 RP1,0x004B
.org 0x4247
    CMP16 RP0,RP1 ; dungeon_quest.c:5400      CMP16 RP0,RP1
.org 0x4249
    BEQ +3 ; dungeon_quest.c:5401      BEQ +3
.org 0x424B
    JMP 0x4267 ; dungeon_quest.c:5402      JMP L_582
.org 0x424E
    LDI16 RP0,0x0001 ; dungeon_quest.c:5403      LDI16 RP0,0x0001
.org 0x4252
    LDI R1,0x00 ; dungeon_quest.c:5404      LDI R1,0
.org 0x4255
    ST [0x8F26],R0 ; dungeon_quest.c:5405      ST [c_6B6579+0],R0
.org 0x4259
    LDI16 RP0,0x000F ; dungeon_quest.c:5406      LDI16 RP0,0x000F
.org 0x425D
    LDI R1,0x00 ; dungeon_quest.c:5407      LDI R1,0
.org 0x4260
    PUSH16 RP0 ; dungeon_quest.c:5408      PUSH16 RP0
.org 0x4262
    CALL 0x1E83 ; dungeon_quest.c:5409      CALL c_656666656374
.org 0x4265
    ADJSP +2 ; dungeon_quest.c:5410      ADJSP +2
.org 0x4267
    LDXI R0,[RP3+3] ; dungeon_quest.c:5413      LDXI R0,[RP3+3]
.org 0x426A
    LDI R1,0x00 ; dungeon_quest.c:5414      LDI R1,0
.org 0x426D
    LDI16 RP1,0x0047 ; dungeon_quest.c:5415      LDI16 RP1,0x0047
.org 0x4271
    CMP16 RP0,RP1 ; dungeon_quest.c:5416      CMP16 RP0,RP1
.org 0x4273
    BEQ +3 ; dungeon_quest.c:5417      BEQ +3
.org 0x4275
    JMP 0x4296 ; dungeon_quest.c:5418      JMP L_585
.org 0x4278
    LD R0,[0x8F25] ; dungeon_quest.c:5419      LD R0,[c_67656D73]
.org 0x427C
    LDI R1,0x00 ; dungeon_quest.c:5420      LDI R1,0
.org 0x427F
    INC16 RP0 ; dungeon_quest.c:5421      INC16 RP0
.org 0x4281
    LDI R1,0x00 ; dungeon_quest.c:5422      LDI R1,0
.org 0x4284
    ST [0x8F25],R0 ; dungeon_quest.c:5423      ST [c_67656D73+0],R0
.org 0x4288
    LDI16 RP0,0x000C ; dungeon_quest.c:5424      LDI16 RP0,0x000C
.org 0x428C
    LDI R1,0x00 ; dungeon_quest.c:5425      LDI R1,0
.org 0x428F
    PUSH16 RP0 ; dungeon_quest.c:5426      PUSH16 RP0
.org 0x4291
    CALL 0x1E83 ; dungeon_quest.c:5427      CALL c_656666656374
.org 0x4294
    ADJSP +2 ; dungeon_quest.c:5428      ADJSP +2
.org 0x4296
    LDXI R0,[RP3+3] ; dungeon_quest.c:5431      LDXI R0,[RP3+3]
.org 0x4299
    LDI R1,0x00 ; dungeon_quest.c:5432      LDI R1,0
.org 0x429C
    LDI16 RP1,0x0048 ; dungeon_quest.c:5433      LDI16 RP1,0x0048
.org 0x42A0
    CMP16 RP0,RP1 ; dungeon_quest.c:5434      CMP16 RP0,RP1
.org 0x42A2
    BEQ +3 ; dungeon_quest.c:5435      BEQ +3
.org 0x42A4
    JMP 0x42E6 ; dungeon_quest.c:5436      JMP L_588
.org 0x42A7
    LD R0,[0x8F24] ; dungeon_quest.c:5437      LD R0,[c_6870]
.org 0x42AB
    LDI R1,0x00 ; dungeon_quest.c:5438      LDI R1,0
.org 0x42AE
    LDI16 RP1,0x0003 ; dungeon_quest.c:5439      LDI16 RP1,0x0003
.org 0x42B2
    ADD16 RP0,RP1 ; dungeon_quest.c:5440      ADD16 RP0,RP1
.org 0x42B4
    LDI R1,0x00 ; dungeon_quest.c:5441      LDI R1,0
.org 0x42B7
    ST [0x8F24],R0 ; dungeon_quest.c:5442      ST [c_6870+0],R0
.org 0x42BB
    LD R0,[0x8F24] ; dungeon_quest.c:5443      LD R0,[c_6870]
.org 0x42BF
    LDI R1,0x00 ; dungeon_quest.c:5444      LDI R1,0
.org 0x42C2
    LDI16 RP1,0x000C ; dungeon_quest.c:5445      LDI16 RP1,0x000C
.org 0x42C6
    CMP16 RP0,RP1 ; dungeon_quest.c:5446      CMP16 RP0,RP1
.org 0x42C8
    BGT +3 ; dungeon_quest.c:5447      BGT +3
.org 0x42CA
    JMP 0x42D8 ; dungeon_quest.c:5448      JMP L_591
.org 0x42CD
    LDI16 RP0,0x000C ; dungeon_quest.c:5449      LDI16 RP0,0x000C
.org 0x42D1
    LDI R1,0x00 ; dungeon_quest.c:5450      LDI R1,0
.org 0x42D4
    ST [0x8F24],R0 ; dungeon_quest.c:5451      ST [c_6870+0],R0
.org 0x42D8
    LDI16 RP0,0x000A ; dungeon_quest.c:5453      LDI16 RP0,0x000A
.org 0x42DC
    LDI R1,0x00 ; dungeon_quest.c:5454      LDI R1,0
.org 0x42DF
    PUSH16 RP0 ; dungeon_quest.c:5455      PUSH16 RP0
.org 0x42E1
    CALL 0x1E83 ; dungeon_quest.c:5456      CALL c_656666656374
.org 0x42E4
    ADJSP +2 ; dungeon_quest.c:5457      ADJSP +2
.org 0x42E6
    LDI16 RP0,0x8BFE ; dungeon_quest.c:5461      LDI16 RP0,c_776F726C64
.org 0x42EA
    LDXI16 RP1,[RP3+6] ; dungeon_quest.c:5462      LDXI16 RP1,[RP3+6]
.org 0x42ED
    ADD16 RP0,RP1 ; dungeon_quest.c:5463      ADD16 RP0,RP1
.org 0x42EF
    PUSH16 RP0 ; dungeon_quest.c:5464      PUSH16 RP0
.org 0x42F1
    LDI16 RP0,0x002E ; dungeon_quest.c:5465      LDI16 RP0,0x002E
.org 0x42F5
    LDI R1,0x00 ; dungeon_quest.c:5466      LDI R1,0
.org 0x42F8
    POP16 RP1 ; dungeon_quest.c:5467      POP16 RP1
.org 0x42FA
    STX [RP1],R0 ; dungeon_quest.c:5468      STX [RP1],R0
.org 0x42FC
    LDXI R0,[RP3+4] ; dungeon_quest.c:5469      LDXI R0,[RP3+4]
.org 0x42FF
    LDI R1,0x00 ; dungeon_quest.c:5470      LDI R1,0
.org 0x4302
    LDI R1,0x00 ; dungeon_quest.c:5471      LDI R1,0
.org 0x4305
    PUSH16 RP0 ; dungeon_quest.c:5472      PUSH16 RP0
.org 0x4307
    LDXI R0,[RP3+5] ; dungeon_quest.c:5473      LDXI R0,[RP3+5]
.org 0x430A
    LDI R1,0x00 ; dungeon_quest.c:5474      LDI R1,0
.org 0x430D
    LDI R1,0x00 ; dungeon_quest.c:5475      LDI R1,0
.org 0x4310
    PUSH16 RP0 ; dungeon_quest.c:5476      PUSH16 RP0
.org 0x4312
    CALL 0x1640 ; dungeon_quest.c:5477      CALL c_63656C6C
.org 0x4315
    ADJSP +4 ; dungeon_quest.c:5478      ADJSP +4
.org 0x4317
    LDXI R0,[RP3+1] ; dungeon_quest.c:5479      LDXI R0,[RP3+1]
.org 0x431A
    LDI R1,0x00 ; dungeon_quest.c:5480      LDI R1,0
.org 0x431D
    LDI R1,0x00 ; dungeon_quest.c:5481      LDI R1,0
.org 0x4320
    PUSH16 RP0 ; dungeon_quest.c:5482      PUSH16 RP0
.org 0x4322
    LDXI R0,[RP3+2] ; dungeon_quest.c:5483      LDXI R0,[RP3+2]
.org 0x4325
    LDI R1,0x00 ; dungeon_quest.c:5484      LDI R1,0
.org 0x4328
    LDI R1,0x00 ; dungeon_quest.c:5485      LDI R1,0
.org 0x432B
    PUSH16 RP0 ; dungeon_quest.c:5486      PUSH16 RP0
.org 0x432D
    CALL 0x1640 ; dungeon_quest.c:5487      CALL c_63656C6C
.org 0x4330
    ADJSP +4 ; dungeon_quest.c:5488      ADJSP +4
.org 0x4332
    LDXI R0,[RP3+3] ; dungeon_quest.c:5489      LDXI R0,[RP3+3]
.org 0x4335
    LDI R1,0x00 ; dungeon_quest.c:5490      LDI R1,0
.org 0x4338
    LDI16 RP1,0x002E ; dungeon_quest.c:5491      LDI16 RP1,0x002E
.org 0x433C
    CMP16 RP0,RP1 ; dungeon_quest.c:5492      CMP16 RP0,RP1
.org 0x433E
    BNE +3 ; dungeon_quest.c:5493      BNE +3
.org 0x4340
    JMP 0x4346 ; dungeon_quest.c:5494      JMP L_593
.org 0x4343
    CALL 0x2A7C ; dungeon_quest.c:5495      CALL c_687564
.org 0x4346
    LDI16 RP0,0x0000 ; dungeon_quest.c:5498      LDI16 RP0,0
.org 0x434A
    LDI16 RP1,0x000C ; dungeon_quest.c:5500      LDI16 RP1,12
.org 0x434E
    ADD16 RP3,RP1 ; dungeon_quest.c:5501      ADD16 RP3,RP1
.org 0x4350
    RET ; dungeon_quest.c:5502      RET
.org 0x4351
    LDI16 RP1,0x0010 ; dungeon_quest.c:5506      LDI16 RP1,16
.org 0x4355
    SUB16 RP3,RP1 ; dungeon_quest.c:5507      SUB16 RP3,RP1
.org 0x4357
    LDI16 RP1,0xA000 ; dungeon_quest.c:5508      LDI16 RP1,0xA000
.org 0x435B
    CMP16 RP3,RP1 ; dungeon_quest.c:5509      CMP16 RP3,RP1
.org 0x435D
    BHS +3 ; dungeon_quest.c:5510      BHS +3
.org 0x435F
    JMP 0x494E ; dungeon_quest.c:5511      JMP __frame_fault
.org 0x4362
    LDI16 RP0,0xF100 ; dungeon_quest.c:5518      LDI16 RP0,0xF100
.org 0x4366
    PUSH16 RP0 ; dungeon_quest.c:5519      PUSH16 RP0
.org 0x4368
    LDI16 RP0,0x0000 ; dungeon_quest.c:5520      LDI16 RP0,0x0000
.org 0x436C
    LDI R1,0x00 ; dungeon_quest.c:5521      LDI R1,0
.org 0x436F
    POP16 RP1 ; dungeon_quest.c:5522      POP16 RP1
.org 0x4371
    STX [RP1],R0 ; dungeon_quest.c:5523      STX [RP1],R0
.org 0x4373
    LDI16 RP0,0xF107 ; dungeon_quest.c:5524      LDI16 RP0,0xF107
.org 0x4377
    PUSH16 RP0 ; dungeon_quest.c:5525      PUSH16 RP0
.org 0x4379
    LDI16 RP0,0x0001 ; dungeon_quest.c:5526      LDI16 RP0,0x0001
.org 0x437D
    LDI R1,0x00 ; dungeon_quest.c:5527      LDI R1,0
.org 0x4380
    POP16 RP1 ; dungeon_quest.c:5528      POP16 RP1
.org 0x4382
    STX [RP1],R0 ; dungeon_quest.c:5529      STX [RP1],R0
.org 0x4384
    LDI16 RP0,0xF108 ; dungeon_quest.c:5530      LDI16 RP0,0xF108
.org 0x4388
    PUSH16 RP0 ; dungeon_quest.c:5531      PUSH16 RP0
.org 0x438A
    LDI16 RP0,0x0000 ; dungeon_quest.c:5532      LDI16 RP0,0x0000
.org 0x438E
    LDI R1,0x00 ; dungeon_quest.c:5533      LDI R1,0
.org 0x4391
    POP16 RP1 ; dungeon_quest.c:5534      POP16 RP1
.org 0x4393
    STX [RP1],R0 ; dungeon_quest.c:5535      STX [RP1],R0
.org 0x4395
    LDI16 RP0,0xF109 ; dungeon_quest.c:5536      LDI16 RP0,0xF109
.org 0x4399
    PUSH16 RP0 ; dungeon_quest.c:5537      PUSH16 RP0
.org 0x439B
    LDI16 RP0,0x0000 ; dungeon_quest.c:5538      LDI16 RP0,0x0000
.org 0x439F
    LDI R1,0x00 ; dungeon_quest.c:5539      LDI R1,0
.org 0x43A2
    POP16 RP1 ; dungeon_quest.c:5540      POP16 RP1
.org 0x43A4
    STX [RP1],R0 ; dungeon_quest.c:5541      STX [RP1],R0
.org 0x43A6
    LDI16 RP0,0xF600 ; dungeon_quest.c:5542      LDI16 RP0,0xF600
.org 0x43AA
    PUSH16 RP0 ; dungeon_quest.c:5543      PUSH16 RP0
.org 0x43AC
    CALL 0x11B7 ; dungeon_quest.c:5544      CALL c_61646472657373
.org 0x43AF
    ADJSP +2 ; dungeon_quest.c:5545      ADJSP +2
.org 0x43B1
    LDI16 RP0,0x0000 ; dungeon_quest.c:5546      LDI16 RP0,0x0000
.org 0x43B5
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5547      STXI16 [RP3+4],RP0
.org 0x43B8
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5549      LDXI16 RP0,[RP3+4]
.org 0x43BB
    LDI16 RP1,0x0200 ; dungeon_quest.c:5550      LDI16 RP1,0x0200
.org 0x43BF
    CMP16 RP0,RP1 ; dungeon_quest.c:5551      CMP16 RP0,RP1
.org 0x43C1
    BLO +3 ; dungeon_quest.c:5552      BLO +3
.org 0x43C3
    JMP 0x43E2 ; dungeon_quest.c:5553      JMP L_606
.org 0x43C6
    LDI16 RP0,0xF106 ; dungeon_quest.c:5554      LDI16 RP0,0xF106
.org 0x43CA
    PUSH16 RP0 ; dungeon_quest.c:5555      PUSH16 RP0
.org 0x43CC
    LDI16 RP0,0x0000 ; dungeon_quest.c:5556      LDI16 RP0,0x0000
.org 0x43D0
    LDI R1,0x00 ; dungeon_quest.c:5557      LDI R1,0
.org 0x43D3
    POP16 RP1 ; dungeon_quest.c:5558      POP16 RP1
.org 0x43D5
    STX [RP1],R0 ; dungeon_quest.c:5559      STX [RP1],R0
.org 0x43D7
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5561      LDXI16 RP0,[RP3+4]
.org 0x43DA
    INC16 RP0 ; dungeon_quest.c:5562      INC16 RP0
.org 0x43DC
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5563      STXI16 [RP3+4],RP0
.org 0x43DF
    JMP 0x43B8 ; dungeon_quest.c:5564      JMP L_604
.org 0x43E2
    CALL 0x1943 ; dungeon_quest.c:5567      CALL c_6C6F61645F617274
.org 0x43E5
    LDI16 RP0,0xF110 ; dungeon_quest.c:5568      LDI16 RP0,0xF110
.org 0x43E9
    PUSH16 RP0 ; dungeon_quest.c:5569      PUSH16 RP0
.org 0x43EB
    LDI16 RP0,0x0000 ; dungeon_quest.c:5570      LDI16 RP0,0x0000
.org 0x43EF
    LDI R1,0x00 ; dungeon_quest.c:5571      LDI R1,0
.org 0x43F2
    POP16 RP1 ; dungeon_quest.c:5572      POP16 RP1
.org 0x43F4
    STX [RP1],R0 ; dungeon_quest.c:5573      STX [RP1],R0
.org 0x43F6
    LDI16 RP0,0xF111 ; dungeon_quest.c:5574      LDI16 RP0,0xF111
.org 0x43FA
    PUSH16 RP0 ; dungeon_quest.c:5575      PUSH16 RP0
.org 0x43FC
    LDI16 RP0,0x0000 ; dungeon_quest.c:5576      LDI16 RP0,0x0000
.org 0x4400
    LDI R1,0x00 ; dungeon_quest.c:5577      LDI R1,0
.org 0x4403
    POP16 RP1 ; dungeon_quest.c:5578      POP16 RP1
.org 0x4405
    STX [RP1],R0 ; dungeon_quest.c:5579      STX [RP1],R0
.org 0x4407
    LDI16 RP0,0x0000 ; dungeon_quest.c:5580      LDI16 RP0,0x0000
.org 0x440B
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5581      STXI16 [RP3+4],RP0
.org 0x440E
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5583      LDXI16 RP0,[RP3+4]
.org 0x4411
    LDI16 RP1,0x0020 ; dungeon_quest.c:5584      LDI16 RP1,0x0020
.org 0x4415
    CMP16 RP0,RP1 ; dungeon_quest.c:5585      CMP16 RP0,RP1
.org 0x4417
    BLO +3 ; dungeon_quest.c:5586      BLO +3
.org 0x4419
    JMP 0x4442 ; dungeon_quest.c:5587      JMP L_610
.org 0x441C
    LDI16 RP0,0xF112 ; dungeon_quest.c:5588      LDI16 RP0,0xF112
.org 0x4420
    PUSH16 RP0 ; dungeon_quest.c:5589      PUSH16 RP0
.org 0x4422
    LDI16 RP0,0x825C ; dungeon_quest.c:5590      LDI16 RP0,c_636F6C6F7273
.org 0x4426
    LDXI16 RP1,[RP3+4] ; dungeon_quest.c:5591      LDXI16 RP1,[RP3+4]
.org 0x4429
    ADD16 RP0,RP1 ; dungeon_quest.c:5592      ADD16 RP0,RP1
.org 0x442B
    LDX R0,[RP0] ; dungeon_quest.c:5593      LDX R0,[RP0]
.org 0x442D
    LDI R1,0x00 ; dungeon_quest.c:5594      LDI R1,0
.org 0x4430
    LDI R1,0x00 ; dungeon_quest.c:5595      LDI R1,0
.org 0x4433
    POP16 RP1 ; dungeon_quest.c:5596      POP16 RP1
.org 0x4435
    STX [RP1],R0 ; dungeon_quest.c:5597      STX [RP1],R0
.org 0x4437
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5599      LDXI16 RP0,[RP3+4]
.org 0x443A
    INC16 RP0 ; dungeon_quest.c:5600      INC16 RP0
.org 0x443C
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5601      STXI16 [RP3+4],RP0
.org 0x443F
    JMP 0x440E ; dungeon_quest.c:5602      JMP L_608
.org 0x4442
    LDI16 RP0,0xF200 ; dungeon_quest.c:5605      LDI16 RP0,0xF200
.org 0x4446
    PUSH16 RP0 ; dungeon_quest.c:5606      PUSH16 RP0
.org 0x4448
    LDI16 RP0,0x0001 ; dungeon_quest.c:5607      LDI16 RP0,0x0001
.org 0x444C
    LDI R1,0x00 ; dungeon_quest.c:5608      LDI R1,0
.org 0x444F
    POP16 RP1 ; dungeon_quest.c:5609      POP16 RP1
.org 0x4451
    STX [RP1],R0 ; dungeon_quest.c:5610      STX [RP1],R0
.org 0x4453
    LDI16 RP0,0xF201 ; dungeon_quest.c:5611      LDI16 RP0,0xF201
.org 0x4457
    PUSH16 RP0 ; dungeon_quest.c:5612      PUSH16 RP0
.org 0x4459
    LDI16 RP0,0x00B4 ; dungeon_quest.c:5613      LDI16 RP0,0x00B4
.org 0x445D
    LDI R1,0x00 ; dungeon_quest.c:5614      LDI R1,0
.org 0x4460
    POP16 RP1 ; dungeon_quest.c:5615      POP16 RP1
.org 0x4462
    STX [RP1],R0 ; dungeon_quest.c:5616      STX [RP1],R0
.org 0x4464
    LDI16 RP0,0x0000 ; dungeon_quest.c:5617      LDI16 RP0,0x0000
.org 0x4468
    LDI R1,0x00 ; dungeon_quest.c:5618      LDI R1,0
.org 0x446B
    PUSH16 RP0 ; dungeon_quest.c:5619      PUSH16 RP0
.org 0x446D
    LDI16 RP0,0x0064 ; dungeon_quest.c:5620      LDI16 RP0,0x0064
.org 0x4471
    LDI R1,0x00 ; dungeon_quest.c:5621      LDI R1,0
.org 0x4474
    PUSH16 RP0 ; dungeon_quest.c:5622      PUSH16 RP0
.org 0x4476
    LDI16 RP0,0x005C ; dungeon_quest.c:5623      LDI16 RP0,0x005C
.org 0x447A
    LDI R1,0x00 ; dungeon_quest.c:5624      LDI R1,0
.org 0x447D
    PUSH16 RP0 ; dungeon_quest.c:5625      PUSH16 RP0
.org 0x447F
    LDI16 RP0,0x0010 ; dungeon_quest.c:5626      LDI16 RP0,0x0010
.org 0x4483
    LDI R1,0x00 ; dungeon_quest.c:5627      LDI R1,0
.org 0x4486
    PUSH16 RP0 ; dungeon_quest.c:5628      PUSH16 RP0
.org 0x4488
    LDI16 RP0,0x001E ; dungeon_quest.c:5629      LDI16 RP0,0x001E
.org 0x448C
    LDI R1,0x00 ; dungeon_quest.c:5630      LDI R1,0
.org 0x448F
    PUSH16 RP0 ; dungeon_quest.c:5631      PUSH16 RP0
.org 0x4491
    CALL 0x1B0F ; dungeon_quest.c:5632      CALL c_766F696365
.org 0x4494
    ADJSP +10 ; dungeon_quest.c:5633      ADJSP +10
.org 0x4496
    LDI16 RP0,0x0001 ; dungeon_quest.c:5634      LDI16 RP0,0x0001
.org 0x449A
    LDI R1,0x00 ; dungeon_quest.c:5635      LDI R1,0
.org 0x449D
    PUSH16 RP0 ; dungeon_quest.c:5636      PUSH16 RP0
.org 0x449F
    LDI16 RP0,0x005A ; dungeon_quest.c:5637      LDI16 RP0,0x005A
.org 0x44A3
    LDI R1,0x00 ; dungeon_quest.c:5638      LDI R1,0
.org 0x44A6
    PUSH16 RP0 ; dungeon_quest.c:5639      PUSH16 RP0
.org 0x44A8
    LDI16 RP0,0x00AC ; dungeon_quest.c:5640      LDI16 RP0,0x00AC
.org 0x44AC
    LDI R1,0x00 ; dungeon_quest.c:5641      LDI R1,0
.org 0x44AF
    PUSH16 RP0 ; dungeon_quest.c:5642      PUSH16 RP0
.org 0x44B1
    LDI16 RP0,0x0020 ; dungeon_quest.c:5643      LDI16 RP0,0x0020
.org 0x44B5
    LDI R1,0x00 ; dungeon_quest.c:5644      LDI R1,0
.org 0x44B8
    PUSH16 RP0 ; dungeon_quest.c:5645      PUSH16 RP0
.org 0x44BA
    LDI16 RP0,0x002D ; dungeon_quest.c:5646      LDI16 RP0,0x002D
.org 0x44BE
    LDI R1,0x00 ; dungeon_quest.c:5647      LDI R1,0
.org 0x44C1
    PUSH16 RP0 ; dungeon_quest.c:5648      PUSH16 RP0
.org 0x44C3
    CALL 0x1B0F ; dungeon_quest.c:5649      CALL c_766F696365
.org 0x44C6
    ADJSP +10 ; dungeon_quest.c:5650      ADJSP +10
.org 0x44C8
    LDI16 RP0,0x0002 ; dungeon_quest.c:5651      LDI16 RP0,0x0002
.org 0x44CC
    LDI R1,0x00 ; dungeon_quest.c:5652      LDI R1,0
.org 0x44CF
    PUSH16 RP0 ; dungeon_quest.c:5653      PUSH16 RP0
.org 0x44D1
    LDI16 RP0,0x009B ; dungeon_quest.c:5654      LDI16 RP0,0x009B
.org 0x44D5
    LDI R1,0x00 ; dungeon_quest.c:5655      LDI R1,0
.org 0x44D8
    PUSH16 RP0 ; dungeon_quest.c:5656      PUSH16 RP0
.org 0x44DA
    LDI16 RP0,0x0080 ; dungeon_quest.c:5657      LDI16 RP0,0x0080
.org 0x44DE
    LDI R1,0x00 ; dungeon_quest.c:5658      LDI R1,0
.org 0x44E1
    PUSH16 RP0 ; dungeon_quest.c:5659      PUSH16 RP0
.org 0x44E3
    LDI16 RP0,0x0030 ; dungeon_quest.c:5660      LDI16 RP0,0x0030
.org 0x44E7
    LDI R1,0x00 ; dungeon_quest.c:5661      LDI R1,0
.org 0x44EA
    PUSH16 RP0 ; dungeon_quest.c:5662      PUSH16 RP0
.org 0x44EC
    LDI16 RP0,0x0041 ; dungeon_quest.c:5663      LDI16 RP0,0x0041
.org 0x44F0
    LDI R1,0x00 ; dungeon_quest.c:5664      LDI R1,0
.org 0x44F3
    PUSH16 RP0 ; dungeon_quest.c:5665      PUSH16 RP0
.org 0x44F5
    CALL 0x1B0F ; dungeon_quest.c:5666      CALL c_766F696365
.org 0x44F8
    ADJSP +10 ; dungeon_quest.c:5667      ADJSP +10
.org 0x44FA
    LDI16 RP0,0x0003 ; dungeon_quest.c:5668      LDI16 RP0,0x0003
.org 0x44FE
    LDI R1,0x00 ; dungeon_quest.c:5669      LDI R1,0
.org 0x4501
    PUSH16 RP0 ; dungeon_quest.c:5670      PUSH16 RP0
.org 0x4503
    LDI16 RP0,0x0041 ; dungeon_quest.c:5671      LDI16 RP0,0x0041
.org 0x4507
    LDI R1,0x00 ; dungeon_quest.c:5672      LDI R1,0
.org 0x450A
    PUSH16 RP0 ; dungeon_quest.c:5673      PUSH16 RP0
.org 0x450C
    LDI16 RP0,0x0037 ; dungeon_quest.c:5674      LDI16 RP0,0x0037
.org 0x4510
    LDI R1,0x00 ; dungeon_quest.c:5675      LDI R1,0
.org 0x4513
    PUSH16 RP0 ; dungeon_quest.c:5676      PUSH16 RP0
.org 0x4515
    LDI16 RP0,0x0020 ; dungeon_quest.c:5677      LDI16 RP0,0x0020
.org 0x4519
    LDI R1,0x00 ; dungeon_quest.c:5678      LDI R1,0
.org 0x451C
    PUSH16 RP0 ; dungeon_quest.c:5679      PUSH16 RP0
.org 0x451E
    LDI16 RP0,0x001C ; dungeon_quest.c:5680      LDI16 RP0,0x001C
.org 0x4522
    LDI R1,0x00 ; dungeon_quest.c:5681      LDI R1,0
.org 0x4525
    PUSH16 RP0 ; dungeon_quest.c:5682      PUSH16 RP0
.org 0x4527
    CALL 0x1B0F ; dungeon_quest.c:5683      CALL c_766F696365
.org 0x452A
    ADJSP +10 ; dungeon_quest.c:5684      ADJSP +10
.org 0x452C
    LDI16 RP0,0x0004 ; dungeon_quest.c:5685      LDI16 RP0,0x0004
.org 0x4530
    LDI R1,0x00 ; dungeon_quest.c:5686      LDI R1,0
.org 0x4533
    PUSH16 RP0 ; dungeon_quest.c:5687      PUSH16 RP0
.org 0x4535
    LDI16 RP0,0x0037 ; dungeon_quest.c:5688      LDI16 RP0,0x0037
.org 0x4539
    LDI R1,0x00 ; dungeon_quest.c:5689      LDI R1,0
.org 0x453C
    PUSH16 RP0 ; dungeon_quest.c:5690      PUSH16 RP0
.org 0x453E
    LDI16 RP0,0x00B9 ; dungeon_quest.c:5691      LDI16 RP0,0x00B9
.org 0x4542
    LDI R1,0x00 ; dungeon_quest.c:5692      LDI R1,0
.org 0x4545
    PUSH16 RP0 ; dungeon_quest.c:5693      PUSH16 RP0
.org 0x4547
    LDI16 RP0,0x0010 ; dungeon_quest.c:5694      LDI16 RP0,0x0010
.org 0x454B
    LDI R1,0x00 ; dungeon_quest.c:5695      LDI R1,0
.org 0x454E
    PUSH16 RP0 ; dungeon_quest.c:5696      PUSH16 RP0
.org 0x4550
    LDI16 RP0,0x000C ; dungeon_quest.c:5697      LDI16 RP0,0x000C
.org 0x4554
    LDI R1,0x00 ; dungeon_quest.c:5698      LDI R1,0
.org 0x4557
    PUSH16 RP0 ; dungeon_quest.c:5699      PUSH16 RP0
.org 0x4559
    CALL 0x1B0F ; dungeon_quest.c:5700      CALL c_766F696365
.org 0x455C
    ADJSP +10 ; dungeon_quest.c:5701      ADJSP +10
.org 0x455E
    LDI16 RP0,0x0005 ; dungeon_quest.c:5702      LDI16 RP0,0x0005
.org 0x4562
    LDI R1,0x00 ; dungeon_quest.c:5703      LDI R1,0
.org 0x4565
    PUSH16 RP0 ; dungeon_quest.c:5704      PUSH16 RP0
.org 0x4567
    LDI16 RP0,0x0030 ; dungeon_quest.c:5705      LDI16 RP0,0x0030
.org 0x456B
    LDI R1,0x00 ; dungeon_quest.c:5706      LDI R1,0
.org 0x456E
    PUSH16 RP0 ; dungeon_quest.c:5707      PUSH16 RP0
.org 0x4570
    LDI16 RP0,0x00DC ; dungeon_quest.c:5708      LDI16 RP0,0x00DC
.org 0x4574
    LDI R1,0x00 ; dungeon_quest.c:5709      LDI R1,0
.org 0x4577
    PUSH16 RP0 ; dungeon_quest.c:5710      PUSH16 RP0
.org 0x4579
    LDI16 RP0,0x0010 ; dungeon_quest.c:5711      LDI16 RP0,0x0010
.org 0x457D
    LDI R1,0x00 ; dungeon_quest.c:5712      LDI R1,0
.org 0x4580
    PUSH16 RP0 ; dungeon_quest.c:5713      PUSH16 RP0
.org 0x4582
    LDI16 RP0,0x0012 ; dungeon_quest.c:5714      LDI16 RP0,0x0012
.org 0x4586
    LDI R1,0x00 ; dungeon_quest.c:5715      LDI R1,0
.org 0x4589
    PUSH16 RP0 ; dungeon_quest.c:5716      PUSH16 RP0
.org 0x458B
    CALL 0x1B0F ; dungeon_quest.c:5717      CALL c_766F696365
.org 0x458E
    ADJSP +10 ; dungeon_quest.c:5718      ADJSP +10
.org 0x4590
    LDI16 RP0,0x0006 ; dungeon_quest.c:5719      LDI16 RP0,0x0006
.org 0x4594
    LDI R1,0x00 ; dungeon_quest.c:5720      LDI R1,0
.org 0x4597
    PUSH16 RP0 ; dungeon_quest.c:5721      PUSH16 RP0
.org 0x4599
    LDI16 RP0,0x0096 ; dungeon_quest.c:5722      LDI16 RP0,0x0096
.org 0x459D
    LDI R1,0x00 ; dungeon_quest.c:5723      LDI R1,0
.org 0x45A0
    PUSH16 RP0 ; dungeon_quest.c:5724      PUSH16 RP0
.org 0x45A2
    LDI16 RP0,0x0080 ; dungeon_quest.c:5725      LDI16 RP0,0x0080
.org 0x45A6
    LDI R1,0x00 ; dungeon_quest.c:5726      LDI R1,0
.org 0x45A9
    PUSH16 RP0 ; dungeon_quest.c:5727      PUSH16 RP0
.org 0x45AB
    LDI16 RP0,0x0030 ; dungeon_quest.c:5728      LDI16 RP0,0x0030
.org 0x45AF
    LDI R1,0x00 ; dungeon_quest.c:5729      LDI R1,0
.org 0x45B2
    PUSH16 RP0 ; dungeon_quest.c:5730      PUSH16 RP0
.org 0x45B4
    LDI16 RP0,0x0090 ; dungeon_quest.c:5731      LDI16 RP0,0x0090
.org 0x45B8
    LDI R1,0x00 ; dungeon_quest.c:5732      LDI R1,0
.org 0x45BB
    PUSH16 RP0 ; dungeon_quest.c:5733      PUSH16 RP0
.org 0x45BD
    CALL 0x1B0F ; dungeon_quest.c:5734      CALL c_766F696365
.org 0x45C0
    ADJSP +10 ; dungeon_quest.c:5735      ADJSP +10
.org 0x45C2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5736      LDI16 RP0,0x0000
.org 0x45C6
    LDI R1,0x00 ; dungeon_quest.c:5737      LDI R1,0
.org 0x45C9
    PUSH16 RP0 ; dungeon_quest.c:5738      PUSH16 RP0
.org 0x45CB
    CALL 0x2B9D ; dungeon_quest.c:5739      CALL c_73637265656E
.org 0x45CE
    ADJSP +2 ; dungeon_quest.c:5740      ADJSP +2
.org 0x45D0
    LDI16 RP0,0x0001 ; dungeon_quest.c:5742      LDI16 RP0,0x0001
.org 0x45D4
    OR R0,R1 ; dungeon_quest.c:5743      OR R0,R1
.org 0x45D6
    BNE +3 ; dungeon_quest.c:5744      BNE +3
.org 0x45D8
    JMP 0x493C ; dungeon_quest.c:5745      JMP L_614
.org 0x45DB
    LDI16 RP0,0xF101 ; dungeon_quest.c:5747      LDI16 RP0,0xF101
.org 0x45DF
    LDX R0,[RP0] ; dungeon_quest.c:5748      LDX R0,[RP0]
.org 0x45E1
    LDI R1,0x00 ; dungeon_quest.c:5749      LDI R1,0
.org 0x45E4
    LDI16 RP1,0x0001 ; dungeon_quest.c:5750      LDI16 RP1,0x0001
.org 0x45E8
    AND R0,R2 ; dungeon_quest.c:5751      AND R0,R2
.org 0x45EA
    AND R1,R3 ; dungeon_quest.c:5752      AND R1,R3
.org 0x45EC
    OR R0,R1 ; dungeon_quest.c:5753      OR R0,R1
.org 0x45EE
    BNE +3 ; dungeon_quest.c:5754      BNE +3
.org 0x45F0
    JMP 0x45F6 ; dungeon_quest.c:5755      JMP L_619
.org 0x45F3
    JMP 0x45DB ; dungeon_quest.c:5758      JMP L_617
.org 0x45F6
    LDI16 RP0,0xF101 ; dungeon_quest.c:5762      LDI16 RP0,0xF101
.org 0x45FA
    LDX R0,[RP0] ; dungeon_quest.c:5763      LDX R0,[RP0]
.org 0x45FC
    LDI R1,0x00 ; dungeon_quest.c:5764      LDI R1,0
.org 0x45FF
    LDI16 RP1,0x0001 ; dungeon_quest.c:5765      LDI16 RP1,0x0001
.org 0x4603
    AND R0,R2 ; dungeon_quest.c:5766      AND R0,R2
.org 0x4605
    AND R1,R3 ; dungeon_quest.c:5767      AND R1,R3
.org 0x4607
    OR R0,R1 ; dungeon_quest.c:5768      OR R0,R1
.org 0x4609
    LDI16 RP0,0x0000 ; dungeon_quest.c:5769      LDI16 RP0,0
.org 0x460D
    BNE +2 ; dungeon_quest.c:5770      BNE +2
.org 0x460F
    INC16 RP0 ; dungeon_quest.c:5771      INC16 RP0
.org 0x4611
    OR R0,R1 ; dungeon_quest.c:5772      OR R0,R1
.org 0x4613
    BNE +3 ; dungeon_quest.c:5773      BNE +3
.org 0x4615
    JMP 0x461B ; dungeon_quest.c:5774      JMP L_624
.org 0x4618
    JMP 0x45F6 ; dungeon_quest.c:5777      JMP L_622
.org 0x461B
    CALL 0x2735 ; dungeon_quest.c:5780      CALL c_6D75736963
.org 0x461E
    CALL 0x27FC ; dungeon_quest.c:5781      CALL c_6B6579626F617264
.org 0x4621
    LD R0,[0x8F27] ; dungeon_quest.c:5782      LD R0,[c_7374617465]
.org 0x4625
    LDI R1,0x00 ; dungeon_quest.c:5783      LDI R1,0
.org 0x4628
    LDI16 RP1,0x0000 ; dungeon_quest.c:5784      LDI16 RP1,0x0000
.org 0x462C
    CMP16 RP0,RP1 ; dungeon_quest.c:5785      CMP16 RP0,RP1
.org 0x462E
    BEQ +3 ; dungeon_quest.c:5786      BEQ +3
.org 0x4630
    JMP 0x4636 ; dungeon_quest.c:5787      JMP L_626
.org 0x4633
    CALL 0x28FF ; dungeon_quest.c:5788      CALL c_696E74726F5F616E696D6174696F6E
.org 0x4636
    LDI16 RP0,0xF410 ; dungeon_quest.c:5790      LDI16 RP0,0xF410
.org 0x463A
    LDX R0,[RP0] ; dungeon_quest.c:5791      LDX R0,[RP0]
.org 0x463C
    LDI R1,0x00 ; dungeon_quest.c:5792      LDI R1,0
.org 0x463F
    LDI R1,0x00 ; dungeon_quest.c:5793      LDI R1,0
.org 0x4642
    STXI [RP3+0],R0 ; dungeon_quest.c:5794      STXI [RP3+0],R0
.org 0x4645
    LDI16 RP0,0xF411 ; dungeon_quest.c:5795      LDI16 RP0,0xF411
.org 0x4649
    LDX R0,[RP0] ; dungeon_quest.c:5796      LDX R0,[RP0]
.org 0x464B
    LDI R1,0x00 ; dungeon_quest.c:5797      LDI R1,0
.org 0x464E
    LDI R1,0x00 ; dungeon_quest.c:5798      LDI R1,0
.org 0x4651
    STXI [RP3+1],R0 ; dungeon_quest.c:5799      STXI [RP3+1],R0
.org 0x4654
    LDXI R0,[RP3+0] ; dungeon_quest.c:5800      LDXI R0,[RP3+0]
.org 0x4657
    LDI R1,0x00 ; dungeon_quest.c:5801      LDI R1,0
.org 0x465A
    LDI16 RP1,0x0004 ; dungeon_quest.c:5802      LDI16 RP1,0x0004
.org 0x465E
    AND R0,R2 ; dungeon_quest.c:5803      AND R0,R2
.org 0x4660
    AND R1,R3 ; dungeon_quest.c:5804      AND R1,R3
.org 0x4662
    OR R0,R1 ; dungeon_quest.c:5805      OR R0,R1
.org 0x4664
    BNE +3 ; dungeon_quest.c:5806      BNE +3
.org 0x4666
    JMP 0x4684 ; dungeon_quest.c:5807      JMP L_628
.org 0x4669
    CALL 0x2053 ; dungeon_quest.c:5808      CALL c_73696C656E6365
.org 0x466C
    LDI16 RP0,0xF200 ; dungeon_quest.c:5809      LDI16 RP0,0xF200
.org 0x4670
    PUSH16 RP0 ; dungeon_quest.c:5810      PUSH16 RP0
.org 0x4672
    LDI16 RP0,0x0000 ; dungeon_quest.c:5811      LDI16 RP0,0x0000
.org 0x4676
    LDI R1,0x00 ; dungeon_quest.c:5812      LDI R1,0
.org 0x4679
    POP16 RP1 ; dungeon_quest.c:5813      POP16 RP1
.org 0x467B
    STX [RP1],R0 ; dungeon_quest.c:5814      STX [RP1],R0
.org 0x467D
    LDI16 RP0,0x0000 ; dungeon_quest.c:5815      LDI16 RP0,0x0000
.org 0x4681
    JMP 0x4947 ; dungeon_quest.c:5816      JMP L_595
.org 0x4684
    LDXI R0,[RP3+0] ; dungeon_quest.c:5819      LDXI R0,[RP3+0]
.org 0x4687
    LDI R1,0x00 ; dungeon_quest.c:5820      LDI R1,0
.org 0x468A
    LDI16 RP1,0x0008 ; dungeon_quest.c:5821      LDI16 RP1,0x0008
.org 0x468E
    AND R0,R2 ; dungeon_quest.c:5822      AND R0,R2
.org 0x4690
    AND R1,R3 ; dungeon_quest.c:5823      AND R1,R3
.org 0x4692
    LDI R1,0x00 ; dungeon_quest.c:5824      LDI R1,0
.org 0x4695
    LDI R1,0x00 ; dungeon_quest.c:5825      LDI R1,0
.org 0x4698
    STXI [RP3+2],R0 ; dungeon_quest.c:5826      STXI [RP3+2],R0
.org 0x469B
    LDXI R0,[RP3+0] ; dungeon_quest.c:5827      LDXI R0,[RP3+0]
.org 0x469E
    LDI R1,0x00 ; dungeon_quest.c:5828      LDI R1,0
.org 0x46A1
    LDI16 RP1,0x00F0 ; dungeon_quest.c:5829      LDI16 RP1,0x00F0
.org 0x46A5
    AND R0,R2 ; dungeon_quest.c:5830      AND R0,R2
.org 0x46A7
    AND R1,R3 ; dungeon_quest.c:5831      AND R1,R3
.org 0x46A9
    LDI R1,0x00 ; dungeon_quest.c:5832      LDI R1,0
.org 0x46AC
    LDI R1,0x00 ; dungeon_quest.c:5833      LDI R1,0
.org 0x46AF
    STXI [RP3+3],R0 ; dungeon_quest.c:5834      STXI [RP3+3],R0
.org 0x46B2
    LD R0,[0x8F27] ; dungeon_quest.c:5835      LD R0,[c_7374617465]
.org 0x46B6
    LDI R1,0x00 ; dungeon_quest.c:5836      LDI R1,0
.org 0x46B9
    LDI16 RP1,0x0001 ; dungeon_quest.c:5837      LDI16 RP1,0x0001
.org 0x46BD
    CMP16 RP0,RP1 ; dungeon_quest.c:5838      CMP16 RP0,RP1
.org 0x46BF
    BNE +3 ; dungeon_quest.c:5839      BNE +3
.org 0x46C1
    JMP 0x4765 ; dungeon_quest.c:5840      JMP L_631
.org 0x46C4
    LD R0,[0x8F27] ; dungeon_quest.c:5841      LD R0,[c_7374617465]
.org 0x46C8
    LDI R1,0x00 ; dungeon_quest.c:5842      LDI R1,0
.org 0x46CB
    LDI16 RP1,0x0004 ; dungeon_quest.c:5843      LDI16 RP1,0x0004
.org 0x46CF
    CMP16 RP0,RP1 ; dungeon_quest.c:5844      CMP16 RP0,RP1
.org 0x46D1
    BNE +3 ; dungeon_quest.c:5845      BNE +3
.org 0x46D3
    JMP 0x46E9 ; dungeon_quest.c:5846      JMP L_638
.org 0x46D6
    LDXI R0,[RP3+2] ; dungeon_quest.c:5847      LDXI R0,[RP3+2]
.org 0x46D9
    LDI R1,0x00 ; dungeon_quest.c:5848      LDI R1,0
.org 0x46DC
    OR R0,R1 ; dungeon_quest.c:5849      OR R0,R1
.org 0x46DE
    LDI16 RP0,0x0000 ; dungeon_quest.c:5850      LDI16 RP0,0
.org 0x46E2
    BEQ +2 ; dungeon_quest.c:5851      BEQ +2
.org 0x46E4
    INC16 RP0 ; dungeon_quest.c:5852      INC16 RP0
.org 0x46E6
    JMP 0x46ED ; dungeon_quest.c:5853      JMP L_639
.org 0x46E9
    LDI16 RP0,0x0000 ; dungeon_quest.c:5855      LDI16 RP0,0
.org 0x46ED
    OR R0,R1 ; dungeon_quest.c:5857      OR R0,R1
.org 0x46EF
    BNE +3 ; dungeon_quest.c:5858      BNE +3
.org 0x46F1
    JMP 0x471A ; dungeon_quest.c:5859      JMP L_636
.org 0x46F4
    LD R0,[0x8F2C] ; dungeon_quest.c:5860      LD R0,[c_70726576]
.org 0x46F8
    LDI R1,0x00 ; dungeon_quest.c:5861      LDI R1,0
.org 0x46FB
    LDI16 RP1,0x0008 ; dungeon_quest.c:5862      LDI16 RP1,0x0008
.org 0x46FF
    AND R0,R2 ; dungeon_quest.c:5863      AND R0,R2
.org 0x4701
    AND R1,R3 ; dungeon_quest.c:5864      AND R1,R3
.org 0x4703
    OR R0,R1 ; dungeon_quest.c:5865      OR R0,R1
.org 0x4705
    LDI16 RP0,0x0000 ; dungeon_quest.c:5866      LDI16 RP0,0
.org 0x4709
    BNE +2 ; dungeon_quest.c:5867      BNE +2
.org 0x470B
    INC16 RP0 ; dungeon_quest.c:5868      INC16 RP0
.org 0x470D
    OR R0,R1 ; dungeon_quest.c:5869      OR R0,R1
.org 0x470F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5870      LDI16 RP0,0
.org 0x4713
    BEQ +2 ; dungeon_quest.c:5871      BEQ +2
.org 0x4715
    INC16 RP0 ; dungeon_quest.c:5872      INC16 RP0
.org 0x4717
    JMP 0x471E ; dungeon_quest.c:5873      JMP L_637
.org 0x471A
    LDI16 RP0,0x0000 ; dungeon_quest.c:5875      LDI16 RP0,0
.org 0x471E
    OR R0,R1 ; dungeon_quest.c:5877      OR R0,R1
.org 0x4720
    BNE +3 ; dungeon_quest.c:5878      BNE +3
.org 0x4722
    JMP 0x4762 ; dungeon_quest.c:5879      JMP L_634
.org 0x4725
    CALL 0x2053 ; dungeon_quest.c:5880      CALL c_73696C656E6365
.org 0x4728
    LDI16 RP0,0x0000 ; dungeon_quest.c:5881      LDI16 RP0,0x0000
.org 0x472C
    LDI R1,0x00 ; dungeon_quest.c:5882      LDI R1,0
.org 0x472F
    ST [0x8F23],R0 ; dungeon_quest.c:5883      ST [c_6C6576656C+0],R0
.org 0x4733
    LDI16 RP0,0x000C ; dungeon_quest.c:5884      LDI16 RP0,0x000C
.org 0x4737
    LDI R1,0x00 ; dungeon_quest.c:5885      LDI R1,0
.org 0x473A
    ST [0x8F24],R0 ; dungeon_quest.c:5886      ST [c_6870+0],R0
.org 0x473E
    LDI16 RP0,0x0000 ; dungeon_quest.c:5887      LDI16 RP0,0x0000
.org 0x4742
    LDI R1,0x00 ; dungeon_quest.c:5888      LDI R1,0
.org 0x4745
    ST [0x8F25],R0 ; dungeon_quest.c:5889      ST [c_67656D73+0],R0
.org 0x4749
    LDI16 RP0,0x0000 ; dungeon_quest.c:5890      LDI16 RP0,0x0000
.org 0x474D
    LDI R1,0x00 ; dungeon_quest.c:5891      LDI R1,0
.org 0x4750
    ST [0x8F59],R0 ; dungeon_quest.c:5892      ST [c_6B696C6C73+0],R0
.org 0x4754
    LDI16 RP0,0x0001 ; dungeon_quest.c:5893      LDI16 RP0,0x0001
.org 0x4758
    LDI R1,0x00 ; dungeon_quest.c:5894      LDI R1,0
.org 0x475B
    ST [0x8F27],R0 ; dungeon_quest.c:5895      ST [c_7374617465+0],R0
.org 0x475F
    CALL 0x2360 ; dungeon_quest.c:5896      CALL c_7365747570
.org 0x4762
    JMP 0x492C ; dungeon_quest.c:5900      JMP L_632
.org 0x4765
    LD R0,[0x8F2D] ; dungeon_quest.c:5902      LD R0,[c_64656C6179]
.org 0x4769
    LDI R1,0x00 ; dungeon_quest.c:5903      LDI R1,0
.org 0x476C
    OR R0,R1 ; dungeon_quest.c:5904      OR R0,R1
.org 0x476E
    BNE +3 ; dungeon_quest.c:5905      BNE +3
.org 0x4770
    JMP 0x4783 ; dungeon_quest.c:5906      JMP L_642
.org 0x4773
    LD R0,[0x8F2D] ; dungeon_quest.c:5907      LD R0,[c_64656C6179]
.org 0x4777
    LDI R1,0x00 ; dungeon_quest.c:5908      LDI R1,0
.org 0x477A
    DEC16 RP0 ; dungeon_quest.c:5909      DEC16 RP0
.org 0x477C
    LDI R1,0x00 ; dungeon_quest.c:5910      LDI R1,0
.org 0x477F
    ST [0x8F2D],R0 ; dungeon_quest.c:5911      ST [c_64656C6179+0],R0
.org 0x4783
    LDXI R0,[RP3+3] ; dungeon_quest.c:5913      LDXI R0,[RP3+3]
.org 0x4786
    LDI R1,0x00 ; dungeon_quest.c:5914      LDI R1,0
.org 0x4789
    OR R0,R1 ; dungeon_quest.c:5915      OR R0,R1
.org 0x478B
    BNE +3 ; dungeon_quest.c:5916      BNE +3
.org 0x478D
    JMP 0x47ED ; dungeon_quest.c:5917      JMP L_646
.org 0x4790
    LD R0,[0x8F2D] ; dungeon_quest.c:5918      LD R0,[c_64656C6179]
.org 0x4794
    LDI R1,0x00 ; dungeon_quest.c:5919      LDI R1,0
.org 0x4797
    OR R0,R1 ; dungeon_quest.c:5920      OR R0,R1
.org 0x4799
    LDI16 RP0,0x0000 ; dungeon_quest.c:5921      LDI16 RP0,0
.org 0x479D
    BNE +2 ; dungeon_quest.c:5922      BNE +2
.org 0x479F
    INC16 RP0 ; dungeon_quest.c:5923      INC16 RP0
.org 0x47A1
    OR R0,R1 ; dungeon_quest.c:5924      OR R0,R1
.org 0x47A3
    BEQ +3 ; dungeon_quest.c:5925      BEQ +3
.org 0x47A5
    JMP 0x47DC ; dungeon_quest.c:5926      JMP L_648
.org 0x47A8
    LDXI R0,[RP3+3] ; dungeon_quest.c:5927      LDXI R0,[RP3+3]
.org 0x47AB
    LDI R1,0x00 ; dungeon_quest.c:5928      LDI R1,0
.org 0x47AE
    PUSH16 RP0 ; dungeon_quest.c:5929      PUSH16 RP0
.org 0x47B0
    LD R0,[0x8F2C] ; dungeon_quest.c:5930      LD R0,[c_70726576]
.org 0x47B4
    LDI R1,0x00 ; dungeon_quest.c:5931      LDI R1,0
.org 0x47B7
    LDI16 RP1,0x00F0 ; dungeon_quest.c:5932      LDI16 RP1,0x00F0
.org 0x47BB
    AND R0,R2 ; dungeon_quest.c:5933      AND R0,R2
.org 0x47BD
    AND R1,R3 ; dungeon_quest.c:5934      AND R1,R3
.org 0x47BF
    MOV16 RP1,RP0 ; dungeon_quest.c:5935      MOV16 RP1,RP0
.org 0x47C1
    POP16 RP0 ; dungeon_quest.c:5936      POP16 RP0
.org 0x47C3
    CMP16 RP0,RP1 ; dungeon_quest.c:5937      CMP16 RP0,RP1
.org 0x47C5
    LDI16 RP0,0x0001 ; dungeon_quest.c:5938      LDI16 RP0,1
.org 0x47C9
    BNE +4 ; dungeon_quest.c:5939      BNE +4
.org 0x47CB
    LDI16 RP0,0x0000 ; dungeon_quest.c:5940      LDI16 RP0,0
.org 0x47CF
    OR R0,R1 ; dungeon_quest.c:5941      OR R0,R1
.org 0x47D1
    LDI16 RP0,0x0000 ; dungeon_quest.c:5942      LDI16 RP0,0
.org 0x47D5
    BEQ +2 ; dungeon_quest.c:5943      BEQ +2
.org 0x47D7
    INC16 RP0 ; dungeon_quest.c:5944      INC16 RP0
.org 0x47D9
    JMP 0x47E0 ; dungeon_quest.c:5945      JMP L_649
.org 0x47DC
    LDI16 RP0,0x0001 ; dungeon_quest.c:5947      LDI16 RP0,1
.org 0x47E0
    OR R0,R1 ; dungeon_quest.c:5949      OR R0,R1
.org 0x47E2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5950      LDI16 RP0,0
.org 0x47E6
    BEQ +2 ; dungeon_quest.c:5951      BEQ +2
.org 0x47E8
    INC16 RP0 ; dungeon_quest.c:5952      INC16 RP0
.org 0x47EA
    JMP 0x47F1 ; dungeon_quest.c:5953      JMP L_647
.org 0x47ED
    LDI16 RP0,0x0000 ; dungeon_quest.c:5955      LDI16 RP0,0
.org 0x47F1
    OR R0,R1 ; dungeon_quest.c:5957      OR R0,R1
.org 0x47F3
    BNE +3 ; dungeon_quest.c:5958      BNE +3
.org 0x47F5
    JMP 0x4813 ; dungeon_quest.c:5959      JMP L_644
.org 0x47F8
    LDI16 RP0,0x0006 ; dungeon_quest.c:5960      LDI16 RP0,0x0006
.org 0x47FC
    LDI R1,0x00 ; dungeon_quest.c:5961      LDI R1,0
.org 0x47FF
    ST [0x8F2D],R0 ; dungeon_quest.c:5962      ST [c_64656C6179+0],R0
.org 0x4803
    LDXI R0,[RP3+3] ; dungeon_quest.c:5963      LDXI R0,[RP3+3]
.org 0x4806
    LDI R1,0x00 ; dungeon_quest.c:5964      LDI R1,0
.org 0x4809
    LDI R1,0x00 ; dungeon_quest.c:5965      LDI R1,0
.org 0x480C
    PUSH16 RP0 ; dungeon_quest.c:5966      PUSH16 RP0
.org 0x480E
    CALL 0x3FA1 ; dungeon_quest.c:5967      CALL c_6D6F7665
.org 0x4811
    ADJSP +2 ; dungeon_quest.c:5968      ADJSP +2
.org 0x4813
    LD R0,[0x8F27] ; dungeon_quest.c:5971      LD R0,[c_7374617465]
.org 0x4817
    LDI R1,0x00 ; dungeon_quest.c:5972      LDI R1,0
.org 0x481A
    LDI16 RP1,0x0001 ; dungeon_quest.c:5973      LDI16 RP1,0x0001
.org 0x481E
    CMP16 RP0,RP1 ; dungeon_quest.c:5974      CMP16 RP0,RP1
.org 0x4820
    BEQ +3 ; dungeon_quest.c:5975      BEQ +3
.org 0x4822
    JMP 0x492C ; dungeon_quest.c:5976      JMP L_651
.org 0x4825
    LD R0,[0x8F58] ; dungeon_quest.c:5977      LD R0,[c_696E76756C]
.org 0x4829
    LDI R1,0x00 ; dungeon_quest.c:5978      LDI R1,0
.org 0x482C
    OR R0,R1 ; dungeon_quest.c:5979      OR R0,R1
.org 0x482E
    BNE +3 ; dungeon_quest.c:5980      BNE +3
.org 0x4830
    JMP 0x4843 ; dungeon_quest.c:5981      JMP L_654
.org 0x4833
    LD R0,[0x8F58] ; dungeon_quest.c:5982      LD R0,[c_696E76756C]
.org 0x4837
    LDI R1,0x00 ; dungeon_quest.c:5983      LDI R1,0
.org 0x483A
    DEC16 RP0 ; dungeon_quest.c:5984      DEC16 RP0
.org 0x483C
    LDI R1,0x00 ; dungeon_quest.c:5985      LDI R1,0
.org 0x483F
    ST [0x8F58],R0 ; dungeon_quest.c:5986      ST [c_696E76756C+0],R0
.org 0x4843
    LD R0,[0x8F55] ; dungeon_quest.c:5988      LD R0,[c_666972655F64656C6179]
.org 0x4847
    LDI R1,0x00 ; dungeon_quest.c:5989      LDI R1,0
.org 0x484A
    OR R0,R1 ; dungeon_quest.c:5990      OR R0,R1
.org 0x484C
    BNE +3 ; dungeon_quest.c:5991      BNE +3
.org 0x484E
    JMP 0x4861 ; dungeon_quest.c:5992      JMP L_656
.org 0x4851
    LD R0,[0x8F55] ; dungeon_quest.c:5993      LD R0,[c_666972655F64656C6179]
.org 0x4855
    LDI R1,0x00 ; dungeon_quest.c:5994      LDI R1,0
.org 0x4858
    DEC16 RP0 ; dungeon_quest.c:5995      DEC16 RP0
.org 0x485A
    LDI R1,0x00 ; dungeon_quest.c:5996      LDI R1,0
.org 0x485D
    ST [0x8F55],R0 ; dungeon_quest.c:5997      ST [c_666972655F64656C6179+0],R0
.org 0x4861
    LD R0,[0x8F5E] ; dungeon_quest.c:5999      LD R0,[c_73706163655F646F776E]
.org 0x4865
    LDI R1,0x00 ; dungeon_quest.c:6000      LDI R1,0
.org 0x4868
    OR R0,R1 ; dungeon_quest.c:6001      OR R0,R1
.org 0x486A
    BEQ +3 ; dungeon_quest.c:6002      BEQ +3
.org 0x486C
    JMP 0x488A ; dungeon_quest.c:6003      JMP L_662
.org 0x486F
    LDXI R0,[RP3+0] ; dungeon_quest.c:6004      LDXI R0,[RP3+0]
.org 0x4872
    LDI R1,0x00 ; dungeon_quest.c:6005      LDI R1,0
.org 0x4875
    LDI16 RP1,0x0001 ; dungeon_quest.c:6006      LDI16 RP1,0x0001
.org 0x4879
    AND R0,R2 ; dungeon_quest.c:6007      AND R0,R2
.org 0x487B
    AND R1,R3 ; dungeon_quest.c:6008      AND R1,R3
.org 0x487D
    OR R0,R1 ; dungeon_quest.c:6009      OR R0,R1
.org 0x487F
    LDI16 RP0,0x0000 ; dungeon_quest.c:6010      LDI16 RP0,0
.org 0x4883
    BEQ +2 ; dungeon_quest.c:6011      BEQ +2
.org 0x4885
    INC16 RP0 ; dungeon_quest.c:6012      INC16 RP0
.org 0x4887
    JMP 0x488E ; dungeon_quest.c:6013      JMP L_663
.org 0x488A
    LDI16 RP0,0x0001 ; dungeon_quest.c:6015      LDI16 RP0,1
.org 0x488E
    OR R0,R1 ; dungeon_quest.c:6017      OR R0,R1
.org 0x4890
    BEQ +3 ; dungeon_quest.c:6018      BEQ +3
.org 0x4892
    JMP 0x48B0 ; dungeon_quest.c:6019      JMP L_660
.org 0x4895
    LDXI R0,[RP3+1] ; dungeon_quest.c:6020      LDXI R0,[RP3+1]
.org 0x4898
    LDI R1,0x00 ; dungeon_quest.c:6021      LDI R1,0
.org 0x489B
    LDI16 RP1,0x0001 ; dungeon_quest.c:6022      LDI16 RP1,0x0001
.org 0x489F
    AND R0,R2 ; dungeon_quest.c:6023      AND R0,R2
.org 0x48A1
    AND R1,R3 ; dungeon_quest.c:6024      AND R1,R3
.org 0x48A3
    OR R0,R1 ; dungeon_quest.c:6025      OR R0,R1
.org 0x48A5
    LDI16 RP0,0x0000 ; dungeon_quest.c:6026      LDI16 RP0,0
.org 0x48A9
    BEQ +2 ; dungeon_quest.c:6027      BEQ +2
.org 0x48AB
    INC16 RP0 ; dungeon_quest.c:6028      INC16 RP0
.org 0x48AD
    JMP 0x48B4 ; dungeon_quest.c:6029      JMP L_661
.org 0x48B0
    LDI16 RP0,0x0001 ; dungeon_quest.c:6031      LDI16 RP0,1
.org 0x48B4
    OR R0,R1 ; dungeon_quest.c:6033      OR R0,R1
.org 0x48B6
    BNE +3 ; dungeon_quest.c:6034      BNE +3
.org 0x48B8
    JMP 0x48BE ; dungeon_quest.c:6035      JMP L_658
.org 0x48BB
    CALL 0x380D ; dungeon_quest.c:6036      CALL c_73686F6F74
.org 0x48BE
    LD R0,[0x8F57] ; dungeon_quest.c:6038      LD R0,[c_62756C6C65745F636C6F636B]
.org 0x48C2
    LDI R1,0x00 ; dungeon_quest.c:6039      LDI R1,0
.org 0x48C5
    INC16 RP0 ; dungeon_quest.c:6040      INC16 RP0
.org 0x48C7
    LDI R1,0x00 ; dungeon_quest.c:6041      LDI R1,0
.org 0x48CA
    ST [0x8F57],R0 ; dungeon_quest.c:6042      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x48CE
    LDI16 RP1,0x0002 ; dungeon_quest.c:6043      LDI16 RP1,0x0002
.org 0x48D2
    CMP16 RP0,RP1 ; dungeon_quest.c:6044      CMP16 RP0,RP1
.org 0x48D4
    BGE +3 ; dungeon_quest.c:6045      BGE +3
.org 0x48D6
    JMP 0x48E7 ; dungeon_quest.c:6046      JMP L_664
.org 0x48D9
    LDI16 RP0,0x0000 ; dungeon_quest.c:6047      LDI16 RP0,0x0000
.org 0x48DD
    LDI R1,0x00 ; dungeon_quest.c:6048      LDI R1,0
.org 0x48E0
    ST [0x8F57],R0 ; dungeon_quest.c:6049      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x48E4
    CALL 0x3926 ; dungeon_quest.c:6050      CALL c_62756C6C657473
.org 0x48E7
    LD R0,[0x8F56] ; dungeon_quest.c:6053      LD R0,[c_656E656D795F636C6F636B]
.org 0x48EB
    LDI R1,0x00 ; dungeon_quest.c:6054      LDI R1,0
.org 0x48EE
    INC16 RP0 ; dungeon_quest.c:6055      INC16 RP0
.org 0x48F0
    LDI R1,0x00 ; dungeon_quest.c:6056      LDI R1,0
.org 0x48F3
    ST [0x8F56],R0 ; dungeon_quest.c:6057      ST [c_656E656D795F636C6F636B+0],R0
.org 0x48F7
    PUSH16 RP0 ; dungeon_quest.c:6058      PUSH16 RP0
.org 0x48F9
    LDI16 RP0,0x0012 ; dungeon_quest.c:6059      LDI16 RP0,0x0012
.org 0x48FD
    PUSH16 RP0 ; dungeon_quest.c:6060      PUSH16 RP0
.org 0x48FF
    LD R0,[0x8F23] ; dungeon_quest.c:6061      LD R0,[c_6C6576656C]
.org 0x4903
    LDI R1,0x00 ; dungeon_quest.c:6062      LDI R1,0
.org 0x4906
    LDI16 RP1,0x0003 ; dungeon_quest.c:6063      LDI16 RP1,0x0003
.org 0x490A
    CALL 0x4951 ; dungeon_quest.c:6064      CALL __mul
.org 0x490D
    MOV16 RP1,RP0 ; dungeon_quest.c:6065      MOV16 RP1,RP0
.org 0x490F
    POP16 RP0 ; dungeon_quest.c:6066      POP16 RP0
.org 0x4911
    SUB16 RP0,RP1 ; dungeon_quest.c:6067      SUB16 RP0,RP1
.org 0x4913
    MOV16 RP1,RP0 ; dungeon_quest.c:6068      MOV16 RP1,RP0
.org 0x4915
    POP16 RP0 ; dungeon_quest.c:6069      POP16 RP0
.org 0x4917
    CMP16 RP0,RP1 ; dungeon_quest.c:6070      CMP16 RP0,RP1
.org 0x4919
    BGE +3 ; dungeon_quest.c:6071      BGE +3
.org 0x491B
    JMP 0x492C ; dungeon_quest.c:6072      JMP L_667
.org 0x491E
    LDI16 RP0,0x0000 ; dungeon_quest.c:6073      LDI16 RP0,0x0000
.org 0x4922
    LDI R1,0x00 ; dungeon_quest.c:6074      LDI R1,0
.org 0x4925
    ST [0x8F56],R0 ; dungeon_quest.c:6075      ST [c_656E656D795F636C6F636B+0],R0
.org 0x4929
    CALL 0x3115 ; dungeon_quest.c:6076      CALL c_656E656D696573
.org 0x492C
    LDXI R0,[RP3+0] ; dungeon_quest.c:6083      LDXI R0,[RP3+0]
.org 0x492F
    LDI R1,0x00 ; dungeon_quest.c:6084      LDI R1,0
.org 0x4932
    LDI R1,0x00 ; dungeon_quest.c:6085      LDI R1,0
.org 0x4935
    ST [0x8F2C],R0 ; dungeon_quest.c:6086      ST [c_70726576+0],R0
.org 0x4939
    JMP 0x45D0 ; dungeon_quest.c:6089      JMP L_612
.org 0x493C
    LDI16 RP0,0x0000 ; dungeon_quest.c:6092      LDI16 RP0,0x0000
.org 0x4940
    JMP 0x4947 ; dungeon_quest.c:6093      JMP L_595
.org 0x4943
    LDI16 RP0,0x0000 ; dungeon_quest.c:6095      LDI16 RP0,0
.org 0x4947
    LDI16 RP1,0x0010 ; dungeon_quest.c:6097      LDI16 RP1,16
.org 0x494B
    ADD16 RP3,RP1 ; dungeon_quest.c:6098      ADD16 RP3,RP1
.org 0x494D
    RET ; dungeon_quest.c:6099      RET
.org 0x494E
    HALT ; dungeon_quest.c:6101      HALT
.org 0x494F
    JR -3 ; dungeon_quest.c:6102      JR __frame_fault
.org 0x4951
    LDI16 RP2,0x0000 ; dungeon_quest.c:6105      LDI16 RP2,0
.org 0x4955
    SHR R3 ; dungeon_quest.c:6107      SHR R3
.org 0x4957
    RCR R2 ; dungeon_quest.c:6108      RCR R2
.org 0x4959
    BCC +2 ; dungeon_quest.c:6109      BCC __mul_next
.org 0x495B
    ADD16 RP2,RP0 ; dungeon_quest.c:6110      ADD16 RP2,RP0
.org 0x495D
    ADD16 RP0,RP0 ; dungeon_quest.c:6112      ADD16 RP0,RP0
.org 0x495F
    TEST R3,R3 ; dungeon_quest.c:6113      TEST R3,R3
.org 0x4961
    BNE -14 ; dungeon_quest.c:6114      BNE __mul_loop
.org 0x4963
    TEST R2,R2 ; dungeon_quest.c:6115      TEST R2,R2
.org 0x4965
    BNE -18 ; dungeon_quest.c:6116      BNE __mul_loop
.org 0x4967
    MOV16 RP0,RP2 ; dungeon_quest.c:6117      MOV16 RP0,RP2
.org 0x4969
    RET ; dungeon_quest.c:6118      RET
.org 0x496A
    PUSH16 RP3 ; dungeon_quest.c:6123      PUSH16 RP3
.org 0x496C
    LDI R7,0x00 ; dungeon_quest.c:6124      LDI R7,0
.org 0x496F
    TEST R1,R1 ; dungeon_quest.c:6125      TEST R1,R1
.org 0x4971
    BPL +9 ; dungeon_quest.c:6126      BPL __div_rhs
.org 0x4973
    NOT R0 ; dungeon_quest.c:6127      NOT R0
.org 0x4975
    NOT R1 ; dungeon_quest.c:6128      NOT R1
.org 0x4977
    INC16 RP0 ; dungeon_quest.c:6129      INC16 RP0
.org 0x4979
    LDI R7,0x03 ; dungeon_quest.c:6130      LDI R7,3
.org 0x497C
    TEST R3,R3 ; dungeon_quest.c:6132      TEST R3,R3
.org 0x497E
    BPL +16 ; dungeon_quest.c:6133      BPL __div_run
.org 0x4980
    NOT R2 ; dungeon_quest.c:6134      NOT R2
.org 0x4982
    NOT R3 ; dungeon_quest.c:6135      NOT R3
.org 0x4984
    INC16 RP1 ; dungeon_quest.c:6136      INC16 RP1
.org 0x4986
    XORI R7,0x01 ; dungeon_quest.c:6137      XORI R7,1
.org 0x4989
    JR +5 ; dungeon_quest.c:6138      JR __div_run
.org 0x498B
    PUSH16 RP3 ; dungeon_quest.c:6140      PUSH16 RP3
.org 0x498D
    LDI R7,0x00 ; dungeon_quest.c:6141      LDI R7,0
.org 0x4990
    MOV R6,R2 ; dungeon_quest.c:6143      MOV R6,R2
.org 0x4992
    OR R6,R3 ; dungeon_quest.c:6144      OR R6,R3
.org 0x4994
    BEQ +46 ; dungeon_quest.c:6145      BEQ __div_zero
.org 0x4996
    LDI R6,0x10 ; dungeon_quest.c:6146      LDI R6,16
.org 0x4999
    LDI16 RP2,0x0000 ; dungeon_quest.c:6147      LDI16 RP2,0
.org 0x499D
    ADD16 RP0,RP0 ; dungeon_quest.c:6149      ADD16 RP0,RP0
.org 0x499F
    ADC16 RP2,RP2 ; dungeon_quest.c:6150      ADC16 RP2,RP2
.org 0x49A1
    CMP16 RP2,RP1 ; dungeon_quest.c:6151      CMP16 RP2,RP1
.org 0x49A3
    BLO +4 ; dungeon_quest.c:6152      BLO __div_next
.org 0x49A5
    SUB16 RP2,RP1 ; dungeon_quest.c:6153      SUB16 RP2,RP1
.org 0x49A7
    INC16 RP0 ; dungeon_quest.c:6154      INC16 RP0
.org 0x49A9
    DEC R6 ; dungeon_quest.c:6156      DEC R6
.org 0x49AB
    BNE -16 ; dungeon_quest.c:6157      BNE __div_loop
.org 0x49AD
    SHR R7 ; dungeon_quest.c:6158      SHR R7
.org 0x49AF
    BCC +6 ; dungeon_quest.c:6159      BCC __div_sign_r
.org 0x49B1
    NOT R0 ; dungeon_quest.c:6160      NOT R0
.org 0x49B3
    NOT R1 ; dungeon_quest.c:6161      NOT R1
.org 0x49B5
    INC16 RP0 ; dungeon_quest.c:6162      INC16 RP0
.org 0x49B7
    SHR R7 ; dungeon_quest.c:6164      SHR R7
.org 0x49B9
    BCC +6 ; dungeon_quest.c:6165      BCC __div_done
.org 0x49BB
    NOT R4 ; dungeon_quest.c:6166      NOT R4
.org 0x49BD
    NOT R5 ; dungeon_quest.c:6167      NOT R5
.org 0x49BF
    INC16 RP2 ; dungeon_quest.c:6168      INC16 RP2
.org 0x49C1
    POP16 RP3 ; dungeon_quest.c:6170      POP16 RP3
.org 0x49C3
    RET ; dungeon_quest.c:6171      RET
.org 0x49C4
    HALT ; dungeon_quest.c:6173      HALT
.org 0x49C5
    JR -3 ; dungeon_quest.c:6174      JR __div_zero
.org 0x49C7
    .byte 0x44,0x45,0x50,0x54,0x48,0x00
.org 0x49CD
    .byte 0x48,0x50,0x00
.org 0x49D0
    .byte 0x47,0x45,0x4D,0x53,0x00
.org 0x49D5
    .byte 0x4B,0x45,0x59,0x00
.org 0x49D9
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x53,0x50,0x41
.org 0x49E9
    .byte 0x43,0x45,0x20,0x46,0x49,0x52,0x45,0x00
.org 0x49F1
    .byte 0x44,0x55,0x4E,0x47,0x45,0x4F,0x4E,0x20,0x51,0x55,0x45,0x53,0x54,0x00
.org 0x49FF
    .byte 0x54,0x48,0x45,0x20,0x54,0x48,0x52,0x45,0x45,0x20,0x56,0x41,0x55,0x4C,0x54,0x53
.org 0x4A0F
    .byte 0x20,0x4F,0x46,0x20,0x41,0x53,0x48,0x00
.org 0x4A17
    .byte 0x46,0x49,0x4E,0x44,0x20,0x54,0x48,0x45,0x20,0x4B,0x45,0x59,0x20,0x4F,0x4E,0x20
.org 0x4A27
    .byte 0x45,0x41,0x43,0x48,0x20,0x46,0x4C,0x4F,0x4F,0x52,0x00
.org 0x4A32
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x54,0x4F,0x20,0x41,0x55,0x54,0x4F,0x20,0x41,0x49
.org 0x4A42
    .byte 0x4D,0x20,0x41,0x4E,0x44,0x20,0x46,0x49,0x52,0x45,0x00
.org 0x4A4D
    .byte 0x47,0x45,0x4D,0x53,0x20,0x53,0x43,0x4F,0x52,0x45,0x20,0x20,0x50,0x4F,0x54,0x49
.org 0x4A5D
    .byte 0x4F,0x4E,0x53,0x20,0x48,0x45,0x41,0x4C,0x00
.org 0x4A66
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x4A76
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x4A7B
    .byte 0x54,0x48,0x45,0x20,0x56,0x41,0x55,0x4C,0x54,0x53,0x20,0x41,0x52,0x45,0x20,0x43
.org 0x4A8B
    .byte 0x4F,0x4E,0x51,0x55,0x45,0x52,0x45,0x44,0x00
.org 0x4A94
    .byte 0x4C,0x4F,0x53,0x54,0x20,0x49,0x4E,0x20,0x54,0x48,0x45,0x20,0x44,0x41,0x52,0x4B
.org 0x4AA4
    .byte 0x00
.org 0x4AA5
    .byte 0x47,0x45,0x4D,0x53,0x20,0x46,0x4F,0x55,0x4E,0x44,0x00
.org 0x4AB0
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52
.org 0x4AC0
    .byte 0x45,0x54,0x52,0x59,0x00
.org 0x4AC5
    .byte 0x56,0x41,0x55,0x4C,0x54,0x20,0x43,0x4C,0x45,0x41,0x52,0x45,0x44,0x00
.org 0x4AD3
    .byte 0x45,0x4E,0x54,0x45,0x52,0x49,0x4E,0x47,0x20,0x44,0x45,0x50,0x54,0x48,0x00
.org 0x4AE2
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x4AF2
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x4B02
    .byte 0x44,0x44,0x44,0x44,0x45,0x55,0x45,0x55,0x45,0x55,0x45,0x55,0x44,0x44,0x44,0x44
.org 0x4B12
    .byte 0x55,0x45,0x55,0x45,0x55,0x45,0x55,0x45,0x44,0x44,0x44,0x44,0x33,0x33,0x33,0x33
.org 0x4B22
    .byte 0x33,0x33,0x33,0x33,0x36,0x66,0x66,0x63,0x36,0x77,0x77,0x63,0x36,0x76,0x76,0x63
.org 0x4B32
    .byte 0x36,0x77,0x77,0x63,0x36,0x76,0x76,0x63,0x36,0x66,0x66,0x63,0x33,0x33,0x33,0x33
.org 0x4B42
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x19,0x11,0x11,0x11,0x99,0x91,0x11
.org 0x4B52
    .byte 0x11,0x19,0x11,0x11,0x11,0x19,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x4B62
    .byte 0x11,0x11,0x11,0x11,0x11,0x1A,0xA1,0x11,0x11,0xAA,0xAA,0x11,0x11,0xAF,0xAA,0x11
.org 0x4B72
    .byte 0x11,0x1A,0xA1,0x11,0x11,0x1A,0xA1,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x4B82
    .byte 0x11,0x11,0x11,0x11,0x11,0x1C,0xC1,0x11,0x11,0x1C,0xC1,0x11,0x1C,0xCC,0xCC,0xC1
.org 0x4B92
    .byte 0x1C,0xCC,0xCC,0xC1,0x11,0x1C,0xC1,0x11,0x11,0x1C,0xC1,0x11,0x11,0x11,0x11,0x11
.org 0x4BA2
    .byte 0x11,0x11,0x11,0x11,0x11,0x88,0x88,0x11,0x18,0xFF,0xFF,0x81,0x18,0xF8,0x8F,0x81
.org 0x4BB2
    .byte 0x18,0x88,0x88,0x81,0x11,0x88,0x88,0x11,0x11,0x81,0x18,0x11,0x11,0x11,0x11,0x11
.org 0x4BC2
    .byte 0x11,0x11,0x11,0x11,0x11,0x1B,0xB1,0x11,0x11,0xBB,0xBB,0x11,0x1B,0xFB,0xFB,0xB1
.org 0x4BD2
    .byte 0x1B,0xBB,0xBB,0xB1,0x11,0xBB,0xBB,0x11,0x1B,0x1B,0xB1,0xB1,0x11,0x11,0x11,0x11
.org 0x4BE2
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x1F,0xF1,0x11,0x11,0xFF,0xFF,0x11
.org 0x4BF2
    .byte 0x11,0xFF,0xFF,0x11,0x11,0x1F,0xF1,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x4C02
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x4C12
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x4C22
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x4C32
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x4C42
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x4C52
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x4C62
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x4C72
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x4C82
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x4C92
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x4CA2
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x4CB2
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x4CC2
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x4CD2
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x4CE2
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x4CF2
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x4CFE
    .byte 0x00,0x00,0x00,0x9A,0xB2,0x00,0x7A,0xC8,0x00,0x07,0xE1,0x00,0x9A,0x0B,0x01,0x35
.org 0x4D0E
    .byte 0x65,0x01,0x34,0x17,0x02,0x51,0xA2,0x02,0x6A,0xCA,0x02,0xE7,0x21,0x03,0x1A,0x84
.org 0x4D1E
    .byte 0x03,0xA0,0xB9,0x03,0x69,0x2E,0x04,0x7E,0xB1,0x04,0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x4D2E
    .byte 0x00,0x00,0x12,0x01,0x23,0x02,0x34,0x03,0x45,0x04,0x67,0x06,0x89,0x08,0xAB,0x0A
.org 0x4D3E
    .byte 0xCD,0x0C,0xEF,0x0E,0xCF,0x0C,0x8E,0x03,0x4F,0x02,0xAF,0x05,0xFF,0x0A,0xFF,0x0F
.org 0x4D4E
    .byte 0x03,0x00,0x06,0x08,0x05,0x00,0x08,0x0A,0x03,0x06,0x08,0x00,0x02,0x05,0x07,0x00
.org 0x4D5E
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4D6E
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4D7E
    .byte 0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4D8E
    .byte 0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x23
.org 0x4D9E
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4DAE
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4DBE
    .byte 0x23,0x2E,0x23,0x23,0x23,0x4B,0x23,0x2E,0x23,0x23,0x2E,0x23,0x47,0x2E,0x2E,0x2E
.org 0x4DCE
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x45,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4DDE
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x4DEE
    .byte 0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E
.org 0x4DFE
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4E0E
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4E1E
    .byte 0x48,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4E2E
    .byte 0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E3E
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4E4E
    .byte 0x2E,0x2E,0x23,0x4D,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4E5E
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x48,0x2E,0x47,0x2E,0x23
.org 0x4E6E
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E7E
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E8E
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4E9E
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4EAE
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23
.org 0x4EBE
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4ECE
    .byte 0x23,0x4D,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4EDE
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4EEE
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4EFE
    .byte 0x2E,0x2E,0x2E,0x23,0x23,0x48,0x2E,0x2E,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x23
.org 0x4F0E
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4F1E
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4F2E
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4F3E
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4F4E
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4F5E
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x4D,0x23,0x2E,0x23,0x23,0x2E,0x2E
.org 0x4F6E
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4F7E
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4F8E
    .byte 0x23,0x47,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x4D
.org 0x4F9E
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x4FAE
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4FBE
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4FCE
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4FDE
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4FEE
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4FFE
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x500E
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x47,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x501E
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x502E
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x503E
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x504E
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x505E
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x506E
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x507E
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x5084
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5094
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x50A4
    .byte 0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x50B4
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x50C4
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x50D4
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x50E4
    .byte 0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x50F4
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x48,0x23
.org 0x5104
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x45,0x23,0x23,0x2E,0x23,0x2E
.org 0x5114
    .byte 0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x47
.org 0x5124
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5134
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5144
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x4B,0x2E
.org 0x5154
    .byte 0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x5164
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x4D
.org 0x5174
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5184
    .byte 0x2E,0x23,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5194
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23
.org 0x51A4
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x51B4
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x51C4
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x51D4
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x2E
.org 0x51E4
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x51F4
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x23
.org 0x5204
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5214
    .byte 0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x48,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5224
    .byte 0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x5234
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x5244
    .byte 0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5254
    .byte 0x2E,0x23,0x4D,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5264
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x5274
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5284
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23
.org 0x5294
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x52A4
    .byte 0x2E,0x4D,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x52B4
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x52C4
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x52D4
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x52E4
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x47,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x52F4
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x5304
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5314
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5324
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x4D,0x2E
.org 0x5334
    .byte 0x2E,0x23,0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x5344
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5354
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5364
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x48,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5374
    .byte 0x2E,0x2E,0x2E,0x47,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5384
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5394
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x53A4
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x53AA
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x53BA
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x53CA
    .byte 0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x53DA
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x53EA
    .byte 0x2E,0x2E,0x47,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x53FA
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x540A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x4D,0x48,0x2E,0x2E
.org 0x541A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E
.org 0x542A
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23
.org 0x543A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x544A
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x4D,0x2E,0x23,0x23
.org 0x545A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x546A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x547A
    .byte 0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x548A
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x549A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x54AA
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x47,0x2E,0x23,0x2E,0x2E
.org 0x54BA
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x54CA
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x54DA
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E
.org 0x54EA
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x54FA
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E
.org 0x550A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x551A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x552A
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x553A
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x47,0x2E,0x23
.org 0x554A
    .byte 0x2E,0x2E,0x45,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x555A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x556A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x557A
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x558A
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x559A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x48,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x55AA
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E
.org 0x55BA
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x55CA
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x55DA
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x55EA
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x4D
.org 0x55FA
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x560A
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x4D,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x561A
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x562A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x563A
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x48,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x564A
    .byte 0x4D,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x47,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x565A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x566A
    .byte 0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x567A
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x4D,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x568A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x4B,0x2E,0x2E,0x23
.org 0x569A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x56AA
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x56BA
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x56CA
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x56D0
    .byte 0x00,0x00,0x09,0x00,0x00,0x06,0x00,0x00,0x04,0x00,0x80,0x02,0x00,0x80,0x01,0x00
.org 0x56E0
    .byte 0xC0,0x00
.org 0x56E2
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x56F2
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x5702
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x5712
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x5722
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x5732
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x5742
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x5752
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x5762
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x5772
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x5778
    .byte 0x22,0x00,0x25,0x27,0x29,0x27,0x25,0x22,0x1E,0x00,0x22,0x23,0x25,0x23,0x22,0x1E
.org 0x5788
    .byte 0x22,0x25,0x2A,0x00,0x29,0x25,0x22,0x00,0x20,0x22,0x25,0x29,0x27,0x25,0x20,0x00
.org 0x5798
    .byte 0x27,0x29,0x2A,0x2E,0x2C,0x2A,0x29,0x27,0x23,0x27,0x2C,0x00,0x2A,0x27,0x23,0x00
.org 0x57A8
    .byte 0x22,0x26,0x29,0x2E,0x2C,0x29,0x26,0x22,0x27,0x00,0x22,0x1E,0x1B,0x00,0x00,0x00
.org 0x57B8
    .byte 0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00,0x00,0x00,0x0B,0x00,0x00,0x00,0x0B,0x00
.org 0x57C8
    .byte 0x06,0x00,0x12,0x00,0x06,0x00,0x12,0x00,0x01,0x00,0x0D,0x00,0x01,0x00,0x0D,0x00
.org 0x57D8
    .byte 0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00,0x08,0x00,0x14,0x00,0x08,0x00,0x14,0x00
.org 0x57E8
    .byte 0x00,0x00,0x0A,0x00,0x00,0x00,0x0A,0x00,0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00
.org 0x57F8
    .byte 0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12,0x0B,0x0F,0x12,0x0F,0x0B,0x0F,0x12,0x0F
.org 0x5808
    .byte 0x12,0x16,0x19,0x16,0x12,0x16,0x19,0x16,0x0D,0x11,0x14,0x11,0x0D,0x11,0x14,0x11
.org 0x5818
    .byte 0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12,0x14,0x17,0x1B,0x17,0x14,0x17,0x1B,0x17
.org 0x5828
    .byte 0x0A,0x0E,0x11,0x0E,0x0A,0x0E,0x11,0x0E,0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12
.org 0x5838
    .byte 0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x0F,0x00,0x00,0x00,0x12,0x00,0x00,0x00
.org 0x5848
    .byte 0x16,0x00,0x00,0x00,0x19,0x00,0x00,0x00,0x11,0x00,0x00,0x00,0x14,0x00,0x00,0x00
.org 0x5858
    .byte 0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x17,0x00,0x00,0x00,0x1B,0x00,0x00,0x00
.org 0x5868
    .byte 0x0E,0x00,0x00,0x00,0x11,0x00,0x00,0x00,0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00
.org 0x5878
    .byte 0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x12,0x00,0x00,0x00,0x17,0x00,0x00,0x00
.org 0x5888
    .byte 0x19,0x00,0x00,0x00,0x1E,0x00,0x00,0x00,0x14,0x00,0x00,0x00,0x19,0x00,0x00,0x00
.org 0x5898
    .byte 0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x20,0x00,0x00,0x00
.org 0x58A8
    .byte 0x11,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00
.org 0x58B8
    .byte 0x22,0x26,0x29,0x2E,0x29,0x2E,0x30,0x2E,0x2E,0x00,0x00,0x00,0x16,0x16,0x1D,0x22
.org 0x58C8
    .byte 0x1D,0x22,0x24,0x22,0x22,0x00,0x00,0x00,0x0F,0x00,0x16,0x00,0x11,0x00,0x16,0x00
.org 0x58D8
    .byte 0x0F,0x00,0x00,0x00,0x1A,0x1D,0x22,0x26,0x22,0x26,0x29,0x26,0x26,0x00,0x00,0x00
