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
    CALL 0x3014 ; CALL 12308
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; blocktris.c:133      LDI16 RP0,c_736861706573
.org 0x106A
    LDI16 RP1,0x3826 ; blocktris.c:134      LDI16 RP1,init_0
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
    LDI16 RP1,0x385E ; blocktris.c:147      LDI16 RP1,init_1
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
    LDI16 RP1,0x395A ; blocktris.c:160      LDI16 RP1,init_2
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
    LDI16 RP1,0x39F0 ; blocktris.c:173      LDI16 RP1,init_3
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
    LDI16 RP1,0x3A70 ; blocktris.c:186      LDI16 RP1,init_4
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
    LDI16 RP1,0x3AF0 ; blocktris.c:199      LDI16 RP1,init_5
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
    LDI16 RP1,0x3B70 ; blocktris.c:216      LDI16 RP1,init_6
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
    JMP 0x36E3 ; blocktris.c:236      JMP __frame_fault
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
    LDI16 RP1,0x0008 ; blocktris.c:250      LDI16 RP1,0x0008
.org 0x116D
    ANDI R2,0x0F ; blocktris.c:251      ANDI R2,15
.org 0x1170
    BEQ +8 ; blocktris.c:252      BEQ L_12
.org 0x1172
    SHR R1 ; blocktris.c:254      SHR R1
.org 0x1174
    RCR R0 ; blocktris.c:255      RCR R0
.org 0x1176
    DEC R2 ; blocktris.c:256      DEC R2
.org 0x1178
    BNE -8 ; blocktris.c:257      BNE L_11
.org 0x117A
    LDI R1,0x00 ; blocktris.c:259      LDI R1,0
.org 0x117D
    LDI R1,0x00 ; blocktris.c:260      LDI R1,0
.org 0x1180
    POP16 RP1 ; blocktris.c:261      POP16 RP1
.org 0x1182
    STX [RP1],R0 ; blocktris.c:262      STX [RP1],R0
.org 0x1184
    LDI16 RP0,0x0000 ; blocktris.c:264      LDI16 RP0,0
.org 0x1188
    LDI16 RP1,0x0008 ; blocktris.c:266      LDI16 RP1,8
.org 0x118C
    ADD16 RP3,RP1 ; blocktris.c:267      ADD16 RP3,RP1
.org 0x118E
    RET ; blocktris.c:268      RET
.org 0x118F
    LDI16 RP1,0x0008 ; blocktris.c:272      LDI16 RP1,8
.org 0x1193
    SUB16 RP3,RP1 ; blocktris.c:273      SUB16 RP3,RP1
.org 0x1195
    LDI16 RP1,0xA000 ; blocktris.c:274      LDI16 RP1,0xA000
.org 0x1199
    CMP16 RP3,RP1 ; blocktris.c:275      CMP16 RP3,RP1
.org 0x119B
    BHS +3 ; blocktris.c:276      BHS +3
.org 0x119D
    JMP 0x36E3 ; blocktris.c:277      JMP __frame_fault
.org 0x11A0
    LDS16 RP0,[SP+2] ; blocktris.c:278      LDS16 RP0,[SP+2]
.org 0x11A3
    STXI [RP3+0],R0 ; blocktris.c:279      STXI [RP3+0],R0
.org 0x11A6
    LDI16 RP0,0xF106 ; blocktris.c:281      LDI16 RP0,0xF106
.org 0x11AA
    PUSH16 RP0 ; blocktris.c:282      PUSH16 RP0
.org 0x11AC
    LDXI R0,[RP3+0] ; blocktris.c:283      LDXI R0,[RP3+0]
.org 0x11AF
    LDI R1,0x00 ; blocktris.c:284      LDI R1,0
.org 0x11B2
    LDI R1,0x00 ; blocktris.c:285      LDI R1,0
.org 0x11B5
    POP16 RP1 ; blocktris.c:286      POP16 RP1
.org 0x11B7
    STX [RP1],R0 ; blocktris.c:287      STX [RP1],R0
.org 0x11B9
    LDI16 RP0,0xF106 ; blocktris.c:288      LDI16 RP0,0xF106
.org 0x11BD
    PUSH16 RP0 ; blocktris.c:289      PUSH16 RP0
.org 0x11BF
    LDI16 RP0,0x0000 ; blocktris.c:290      LDI16 RP0,0x0000
.org 0x11C3
    LDI R1,0x00 ; blocktris.c:291      LDI R1,0
.org 0x11C6
    POP16 RP1 ; blocktris.c:292      POP16 RP1
.org 0x11C8
    STX [RP1],R0 ; blocktris.c:293      STX [RP1],R0
.org 0x11CA
    LDI16 RP0,0x0000 ; blocktris.c:295      LDI16 RP0,0
.org 0x11CE
    LDI16 RP1,0x0008 ; blocktris.c:297      LDI16 RP1,8
.org 0x11D2
    ADD16 RP3,RP1 ; blocktris.c:298      ADD16 RP3,RP1
.org 0x11D4
    RET ; blocktris.c:299      RET
.org 0x11D5
    LDI16 RP1,0x0008 ; blocktris.c:303      LDI16 RP1,8
.org 0x11D9
    SUB16 RP3,RP1 ; blocktris.c:304      SUB16 RP3,RP1
.org 0x11DB
    LDI16 RP1,0xA000 ; blocktris.c:305      LDI16 RP1,0xA000
.org 0x11DF
    CMP16 RP3,RP1 ; blocktris.c:306      CMP16 RP3,RP1
.org 0x11E1
    BHS +3 ; blocktris.c:307      BHS +3
.org 0x11E3
    JMP 0x36E3 ; blocktris.c:308      JMP __frame_fault
.org 0x11E6
    LDS16 RP0,[SP+2] ; blocktris.c:309      LDS16 RP0,[SP+2]
.org 0x11E9
    STXI [RP3+0],R0 ; blocktris.c:310      STXI [RP3+0],R0
.org 0x11EC
    LDXI R0,[RP3+0] ; blocktris.c:312      LDXI R0,[RP3+0]
.org 0x11EF
    LDI R1,0x00 ; blocktris.c:313      LDI R1,0
.org 0x11F2
    LDI16 RP1,0x0041 ; blocktris.c:314      LDI16 RP1,0x0041
.org 0x11F6
    CMP16 RP0,RP1 ; blocktris.c:315      CMP16 RP0,RP1
.org 0x11F8
    BGE +3 ; blocktris.c:316      BGE +3
.org 0x11FA
    JMP 0x1220 ; blocktris.c:317      JMP L_21
.org 0x11FD
    LDXI R0,[RP3+0] ; blocktris.c:318      LDXI R0,[RP3+0]
.org 0x1200
    LDI R1,0x00 ; blocktris.c:319      LDI R1,0
.org 0x1203
    LDI16 RP1,0x005A ; blocktris.c:320      LDI16 RP1,0x005A
.org 0x1207
    CMP16 RP0,RP1 ; blocktris.c:321      CMP16 RP0,RP1
.org 0x1209
    LDI16 RP0,0x0001 ; blocktris.c:322      LDI16 RP0,1
.org 0x120D
    BLE +4 ; blocktris.c:323      BLE +4
.org 0x120F
    LDI16 RP0,0x0000 ; blocktris.c:324      LDI16 RP0,0
.org 0x1213
    OR R0,R1 ; blocktris.c:325      OR R0,R1
.org 0x1215
    LDI16 RP0,0x0000 ; blocktris.c:326      LDI16 RP0,0
.org 0x1219
    BEQ +2 ; blocktris.c:327      BEQ +2
.org 0x121B
    INC16 RP0 ; blocktris.c:328      INC16 RP0
.org 0x121D
    JMP 0x1224 ; blocktris.c:329      JMP L_22
.org 0x1220
    LDI16 RP0,0x0000 ; blocktris.c:331      LDI16 RP0,0
.org 0x1224
    OR R0,R1 ; blocktris.c:333      OR R0,R1
.org 0x1226
    BNE +3 ; blocktris.c:334      BNE +3
.org 0x1228
    JMP 0x1246 ; blocktris.c:335      JMP L_19
.org 0x122B
    LDI16 RP0,0x0020 ; blocktris.c:336      LDI16 RP0,0x0020
.org 0x122F
    LDXI R2,[RP3+0] ; blocktris.c:337      LDXI R2,[RP3+0]
.org 0x1232
    LDI R3,0x00 ; blocktris.c:338      LDI R3,0
.org 0x1235
    ADD16 RP0,RP1 ; blocktris.c:339      ADD16 RP0,RP1
.org 0x1237
    LDI16 RP1,0x0041 ; blocktris.c:340      LDI16 RP1,0x0041
.org 0x123B
    SUB16 RP0,RP1 ; blocktris.c:341      SUB16 RP0,RP1
.org 0x123D
    LDI R1,0x00 ; blocktris.c:342      LDI R1,0
.org 0x1240
    LDI R1,0x00 ; blocktris.c:343      LDI R1,0
.org 0x1243
    JMP 0x12AE ; blocktris.c:344      JMP L_16
.org 0x1246
    LDXI R0,[RP3+0] ; blocktris.c:346      LDXI R0,[RP3+0]
.org 0x1249
    LDI R1,0x00 ; blocktris.c:347      LDI R1,0
.org 0x124C
    LDI16 RP1,0x0030 ; blocktris.c:348      LDI16 RP1,0x0030
.org 0x1250
    CMP16 RP0,RP1 ; blocktris.c:349      CMP16 RP0,RP1
.org 0x1252
    BGE +3 ; blocktris.c:350      BGE +3
.org 0x1254
    JMP 0x127A ; blocktris.c:351      JMP L_25
.org 0x1257
    LDXI R0,[RP3+0] ; blocktris.c:352      LDXI R0,[RP3+0]
.org 0x125A
    LDI R1,0x00 ; blocktris.c:353      LDI R1,0
.org 0x125D
    LDI16 RP1,0x0039 ; blocktris.c:354      LDI16 RP1,0x0039
.org 0x1261
    CMP16 RP0,RP1 ; blocktris.c:355      CMP16 RP0,RP1
.org 0x1263
    LDI16 RP0,0x0001 ; blocktris.c:356      LDI16 RP0,1
.org 0x1267
    BLE +4 ; blocktris.c:357      BLE +4
.org 0x1269
    LDI16 RP0,0x0000 ; blocktris.c:358      LDI16 RP0,0
.org 0x126D
    OR R0,R1 ; blocktris.c:359      OR R0,R1
.org 0x126F
    LDI16 RP0,0x0000 ; blocktris.c:360      LDI16 RP0,0
.org 0x1273
    BEQ +2 ; blocktris.c:361      BEQ +2
.org 0x1275
    INC16 RP0 ; blocktris.c:362      INC16 RP0
.org 0x1277
    JMP 0x127E ; blocktris.c:363      JMP L_26
.org 0x127A
    LDI16 RP0,0x0000 ; blocktris.c:365      LDI16 RP0,0
.org 0x127E
    OR R0,R1 ; blocktris.c:367      OR R0,R1
.org 0x1280
    BNE +3 ; blocktris.c:368      BNE +3
.org 0x1282
    JMP 0x12A0 ; blocktris.c:369      JMP L_23
.org 0x1285
    LDI16 RP0,0x003A ; blocktris.c:370      LDI16 RP0,0x003A
.org 0x1289
    LDXI R2,[RP3+0] ; blocktris.c:371      LDXI R2,[RP3+0]
.org 0x128C
    LDI R3,0x00 ; blocktris.c:372      LDI R3,0
.org 0x128F
    ADD16 RP0,RP1 ; blocktris.c:373      ADD16 RP0,RP1
.org 0x1291
    LDI16 RP1,0x0030 ; blocktris.c:374      LDI16 RP1,0x0030
.org 0x1295
    SUB16 RP0,RP1 ; blocktris.c:375      SUB16 RP0,RP1
.org 0x1297
    LDI R1,0x00 ; blocktris.c:376      LDI R1,0
.org 0x129A
    LDI R1,0x00 ; blocktris.c:377      LDI R1,0
.org 0x129D
    JMP 0x12AE ; blocktris.c:378      JMP L_16
.org 0x12A0
    LDI16 RP0,0x0000 ; blocktris.c:380      LDI16 RP0,0x0000
.org 0x12A4
    LDI R1,0x00 ; blocktris.c:381      LDI R1,0
.org 0x12A7
    JMP 0x12AE ; blocktris.c:382      JMP L_16
.org 0x12AA
    LDI16 RP0,0x0000 ; blocktris.c:384      LDI16 RP0,0
.org 0x12AE
    LDI16 RP1,0x0008 ; blocktris.c:386      LDI16 RP1,8
.org 0x12B2
    ADD16 RP3,RP1 ; blocktris.c:387      ADD16 RP3,RP1
.org 0x12B4
    RET ; blocktris.c:388      RET
.org 0x12B5
    LDI16 RP1,0x0008 ; blocktris.c:392      LDI16 RP1,8
.org 0x12B9
    SUB16 RP3,RP1 ; blocktris.c:393      SUB16 RP3,RP1
.org 0x12BB
    LDI16 RP1,0xA000 ; blocktris.c:394      LDI16 RP1,0xA000
.org 0x12BF
    CMP16 RP3,RP1 ; blocktris.c:395      CMP16 RP3,RP1
.org 0x12C1
    BHS +3 ; blocktris.c:396      BHS +3
.org 0x12C3
    JMP 0x36E3 ; blocktris.c:397      JMP __frame_fault
.org 0x12C6
    LDS16 RP0,[SP+6] ; blocktris.c:398      LDS16 RP0,[SP+6]
.org 0x12C9
    STXI [RP3+0],R0 ; blocktris.c:399      STXI [RP3+0],R0
.org 0x12CC
    LDS16 RP0,[SP+4] ; blocktris.c:400      LDS16 RP0,[SP+4]
.org 0x12CF
    STXI [RP3+1],R0 ; blocktris.c:401      STXI [RP3+1],R0
.org 0x12D2
    LDS16 RP0,[SP+2] ; blocktris.c:402      LDS16 RP0,[SP+2]
.org 0x12D5
    STXI16 [RP3+2],RP0 ; blocktris.c:403      STXI16 [RP3+2],RP0
.org 0x12D8
    LDI16 RP0,0xD600 ; blocktris.c:405      LDI16 RP0,0xD600
.org 0x12DC
    PUSH16 RP0 ; blocktris.c:406      PUSH16 RP0
.org 0x12DE
    LDXI R0,[RP3+1] ; blocktris.c:407      LDXI R0,[RP3+1]
.org 0x12E1
    LDI R1,0x00 ; blocktris.c:408      LDI R1,0
.org 0x12E4
    LDI16 RP1,0x0007 ; blocktris.c:409      LDI16 RP1,0x0007
.org 0x12E8
    ANDI R2,0x0F ; blocktris.c:410      ANDI R2,15
.org 0x12EB
    BEQ +8 ; blocktris.c:411      BEQ L_31
.org 0x12ED
    SHL R0 ; blocktris.c:413      SHL R0
.org 0x12EF
    RCL R1 ; blocktris.c:414      RCL R1
.org 0x12F1
    DEC R2 ; blocktris.c:415      DEC R2
.org 0x12F3
    BNE -8 ; blocktris.c:416      BNE L_30
.org 0x12F5
    MOV16 RP1,RP0 ; blocktris.c:418      MOV16 RP1,RP0
.org 0x12F7
    POP16 RP0 ; blocktris.c:419      POP16 RP0
.org 0x12F9
    ADD16 RP0,RP1 ; blocktris.c:420      ADD16 RP0,RP1
.org 0x12FB
    PUSH16 RP0 ; blocktris.c:421      PUSH16 RP0
.org 0x12FD
    LDXI R0,[RP3+0] ; blocktris.c:422      LDXI R0,[RP3+0]
.org 0x1300
    LDI R1,0x00 ; blocktris.c:423      LDI R1,0
.org 0x1303
    SHL R0 ; blocktris.c:424      SHL R0
.org 0x1305
    RCL R1 ; blocktris.c:425      RCL R1
.org 0x1307
    MOV16 RP1,RP0 ; blocktris.c:426      MOV16 RP1,RP0
.org 0x1309
    POP16 RP0 ; blocktris.c:427      POP16 RP0
.org 0x130B
    ADD16 RP0,RP1 ; blocktris.c:428      ADD16 RP0,RP1
.org 0x130D
    PUSH16 RP0 ; blocktris.c:429      PUSH16 RP0
.org 0x130F
    CALL 0x1136 ; blocktris.c:430      CALL c_61646472657373
.org 0x1312
    ADJSP +2 ; blocktris.c:431      ADJSP +2
.org 0x1314
    LDXI16 RP0,[RP3+2] ; blocktris.c:433      LDXI16 RP0,[RP3+2]
.org 0x1317
    LDX R0,[RP0] ; blocktris.c:434      LDX R0,[RP0]
.org 0x1319
    LDI R1,0x00 ; blocktris.c:435      LDI R1,0
.org 0x131C
    OR R0,R1 ; blocktris.c:436      OR R0,R1
.org 0x131E
    BNE +3 ; blocktris.c:437      BNE +3
.org 0x1320
    JMP 0x134D ; blocktris.c:438      JMP L_35
.org 0x1323
    LDXI16 RP0,[RP3+2] ; blocktris.c:439      LDXI16 RP0,[RP3+2]
.org 0x1326
    LDX R0,[RP0] ; blocktris.c:440      LDX R0,[RP0]
.org 0x1328
    LDI R1,0x00 ; blocktris.c:441      LDI R1,0
.org 0x132B
    LDI R1,0x00 ; blocktris.c:442      LDI R1,0
.org 0x132E
    LDI R1,0x00 ; blocktris.c:443      LDI R1,0
.org 0x1331
    PUSH16 RP0 ; blocktris.c:444      PUSH16 RP0
.org 0x1333
    CALL 0x11D5 ; blocktris.c:445      CALL c_676C797068
.org 0x1336
    ADJSP +2 ; blocktris.c:446      ADJSP +2
.org 0x1338
    LDI R1,0x00 ; blocktris.c:447      LDI R1,0
.org 0x133B
    PUSH16 RP0 ; blocktris.c:448      PUSH16 RP0
.org 0x133D
    CALL 0x118F ; blocktris.c:449      CALL c_74696C65
.org 0x1340
    ADJSP +2 ; blocktris.c:450      ADJSP +2
.org 0x1342
    LDXI16 RP0,[RP3+2] ; blocktris.c:451      LDXI16 RP0,[RP3+2]
.org 0x1345
    INC16 RP0 ; blocktris.c:452      INC16 RP0
.org 0x1347
    STXI16 [RP3+2],RP0 ; blocktris.c:453      STXI16 [RP3+2],RP0
.org 0x134A
    JMP 0x1314 ; blocktris.c:456      JMP L_33
.org 0x134D
    LDI16 RP0,0x0000 ; blocktris.c:460      LDI16 RP0,0
.org 0x1351
    LDI16 RP1,0x0008 ; blocktris.c:462      LDI16 RP1,8
.org 0x1355
    ADD16 RP3,RP1 ; blocktris.c:463      ADD16 RP3,RP1
.org 0x1357
    RET ; blocktris.c:464      RET
.org 0x1358
    LDI16 RP1,0x0008 ; blocktris.c:468      LDI16 RP1,8
.org 0x135C
    SUB16 RP3,RP1 ; blocktris.c:469      SUB16 RP3,RP1
.org 0x135E
    LDI16 RP1,0xA000 ; blocktris.c:470      LDI16 RP1,0xA000
.org 0x1362
    CMP16 RP3,RP1 ; blocktris.c:471      CMP16 RP3,RP1
.org 0x1364
    BHS +3 ; blocktris.c:472      BHS +3
.org 0x1366
    JMP 0x36E3 ; blocktris.c:473      JMP __frame_fault
.org 0x1369
    LDS16 RP0,[SP+10] ; blocktris.c:474      LDS16 RP0,[SP+10]
.org 0x136C
    STXI [RP3+0],R0 ; blocktris.c:475      STXI [RP3+0],R0
.org 0x136F
    LDS16 RP0,[SP+8] ; blocktris.c:476      LDS16 RP0,[SP+8]
.org 0x1372
    STXI [RP3+1],R0 ; blocktris.c:477      STXI [RP3+1],R0
.org 0x1375
    LDS16 RP0,[SP+6] ; blocktris.c:478      LDS16 RP0,[SP+6]
.org 0x1378
    STXI [RP3+2],R0 ; blocktris.c:479      STXI [RP3+2],R0
.org 0x137B
    LDS16 RP0,[SP+4] ; blocktris.c:480      LDS16 RP0,[SP+4]
.org 0x137E
    STXI [RP3+3],R0 ; blocktris.c:481      STXI [RP3+3],R0
.org 0x1381
    LDS16 RP0,[SP+2] ; blocktris.c:482      LDS16 RP0,[SP+2]
.org 0x1384
    STXI [RP3+4],R0 ; blocktris.c:483      STXI [RP3+4],R0
.org 0x1387
    LDI16 RP0,0xF202 ; blocktris.c:486      LDI16 RP0,0xF202
.org 0x138B
    PUSH16 RP0 ; blocktris.c:487      PUSH16 RP0
.org 0x138D
    LDXI R0,[RP3+0] ; blocktris.c:488      LDXI R0,[RP3+0]
.org 0x1390
    LDI R1,0x00 ; blocktris.c:489      LDI R1,0
.org 0x1393
    LDI R1,0x00 ; blocktris.c:490      LDI R1,0
.org 0x1396
    POP16 RP1 ; blocktris.c:491      POP16 RP1
.org 0x1398
    STX [RP1],R0 ; blocktris.c:492      STX [RP1],R0
.org 0x139A
    LDI16 RP0,0xF214 ; blocktris.c:493      LDI16 RP0,0xF214
.org 0x139E
    PUSH16 RP0 ; blocktris.c:494      PUSH16 RP0
.org 0x13A0
    LDI16 RP0,0x0000 ; blocktris.c:495      LDI16 RP0,0x0000
.org 0x13A4
    LDI R1,0x00 ; blocktris.c:496      LDI R1,0
.org 0x13A7
    POP16 RP1 ; blocktris.c:497      POP16 RP1
.org 0x13A9
    STX [RP1],R0 ; blocktris.c:498      STX [RP1],R0
.org 0x13AB
    LDI16 RP0,0xF215 ; blocktris.c:499      LDI16 RP0,0xF215
.org 0x13AF
    PUSH16 RP0 ; blocktris.c:500      PUSH16 RP0
.org 0x13B1
    LDXI R0,[RP3+1] ; blocktris.c:501      LDXI R0,[RP3+1]
.org 0x13B4
    LDI R1,0x00 ; blocktris.c:502      LDI R1,0
.org 0x13B7
    LDI R1,0x00 ; blocktris.c:503      LDI R1,0
.org 0x13BA
    POP16 RP1 ; blocktris.c:504      POP16 RP1
.org 0x13BC
    STX [RP1],R0 ; blocktris.c:505      STX [RP1],R0
.org 0x13BE
    LDI16 RP0,0xF216 ; blocktris.c:506      LDI16 RP0,0xF216
.org 0x13C2
    PUSH16 RP0 ; blocktris.c:507      PUSH16 RP0
.org 0x13C4
    LDXI R0,[RP3+2] ; blocktris.c:508      LDXI R0,[RP3+2]
.org 0x13C7
    LDI R1,0x00 ; blocktris.c:509      LDI R1,0
.org 0x13CA
    LDI R1,0x00 ; blocktris.c:510      LDI R1,0
.org 0x13CD
    POP16 RP1 ; blocktris.c:511      POP16 RP1
.org 0x13CF
    STX [RP1],R0 ; blocktris.c:512      STX [RP1],R0
.org 0x13D1
    LDI16 RP0,0xF217 ; blocktris.c:514      LDI16 RP0,0xF217
.org 0x13D5
    PUSH16 RP0 ; blocktris.c:515      PUSH16 RP0
.org 0x13D7
    LDXI R0,[RP3+3] ; blocktris.c:516      LDXI R0,[RP3+3]
.org 0x13DA
    LDI R1,0x00 ; blocktris.c:517      LDI R1,0
.org 0x13DD
    LDI R1,0x00 ; blocktris.c:518      LDI R1,0
.org 0x13E0
    POP16 RP1 ; blocktris.c:519      POP16 RP1
.org 0x13E2
    STX [RP1],R0 ; blocktris.c:520      STX [RP1],R0
.org 0x13E4
    LDI16 RP0,0xF218 ; blocktris.c:521      LDI16 RP0,0xF218
.org 0x13E8
    PUSH16 RP0 ; blocktris.c:522      PUSH16 RP0
.org 0x13EA
    LDXI R0,[RP3+4] ; blocktris.c:523      LDXI R0,[RP3+4]
.org 0x13ED
    LDI R1,0x00 ; blocktris.c:524      LDI R1,0
.org 0x13F0
    LDI R1,0x00 ; blocktris.c:525      LDI R1,0
.org 0x13F3
    POP16 RP1 ; blocktris.c:526      POP16 RP1
.org 0x13F5
    STX [RP1],R0 ; blocktris.c:527      STX [RP1],R0
.org 0x13F7
    LDI16 RP0,0xF219 ; blocktris.c:528      LDI16 RP0,0xF219
.org 0x13FB
    PUSH16 RP0 ; blocktris.c:529      PUSH16 RP0
.org 0x13FD
    LDI16 RP0,0x00A0 ; blocktris.c:530      LDI16 RP0,0x00A0
.org 0x1401
    LDI R1,0x00 ; blocktris.c:531      LDI R1,0
.org 0x1404
    POP16 RP1 ; blocktris.c:532      POP16 RP1
.org 0x1406
    STX [RP1],R0 ; blocktris.c:533      STX [RP1],R0
.org 0x1408
    LDI16 RP0,0xF21A ; blocktris.c:535      LDI16 RP0,0xF21A
.org 0x140C
    PUSH16 RP0 ; blocktris.c:536      PUSH16 RP0
.org 0x140E
    LDI16 RP0,0x0000 ; blocktris.c:537      LDI16 RP0,0x0000
.org 0x1412
    LDI R1,0x00 ; blocktris.c:538      LDI R1,0
.org 0x1415
    POP16 RP1 ; blocktris.c:539      POP16 RP1
.org 0x1417
    STX [RP1],R0 ; blocktris.c:540      STX [RP1],R0
.org 0x1419
    LDI16 RP0,0xF21B ; blocktris.c:541      LDI16 RP0,0xF21B
.org 0x141D
    PUSH16 RP0 ; blocktris.c:542      PUSH16 RP0
.org 0x141F
    LDI16 RP0,0x000C ; blocktris.c:543      LDI16 RP0,0x000C
.org 0x1423
    LDI R1,0x00 ; blocktris.c:544      LDI R1,0
.org 0x1426
    POP16 RP1 ; blocktris.c:545      POP16 RP1
.org 0x1428
    STX [RP1],R0 ; blocktris.c:546      STX [RP1],R0
.org 0x142A
    LDI16 RP0,0xF21C ; blocktris.c:547      LDI16 RP0,0xF21C
.org 0x142E
    PUSH16 RP0 ; blocktris.c:548      PUSH16 RP0
.org 0x1430
    LDI16 RP0,0x001E ; blocktris.c:549      LDI16 RP0,0x001E
.org 0x1434
    LDI R1,0x00 ; blocktris.c:550      LDI R1,0
.org 0x1437
    POP16 RP1 ; blocktris.c:551      POP16 RP1
.org 0x1439
    STX [RP1],R0 ; blocktris.c:552      STX [RP1],R0
.org 0x143B
    LDI16 RP0,0xF21D ; blocktris.c:553      LDI16 RP0,0xF21D
.org 0x143F
    PUSH16 RP0 ; blocktris.c:554      PUSH16 RP0
.org 0x1441
    LDI16 RP0,0x0004 ; blocktris.c:555      LDI16 RP0,0x0004
.org 0x1445
    LDI R1,0x00 ; blocktris.c:556      LDI R1,0
.org 0x1448
    POP16 RP1 ; blocktris.c:557      POP16 RP1
.org 0x144A
    STX [RP1],R0 ; blocktris.c:558      STX [RP1],R0
.org 0x144C
    LDI16 RP0,0xF21E ; blocktris.c:560      LDI16 RP0,0xF21E
.org 0x1450
    PUSH16 RP0 ; blocktris.c:561      PUSH16 RP0
.org 0x1452
    LDI16 RP0,0x00FF ; blocktris.c:562      LDI16 RP0,0x00FF
.org 0x1456
    LDI R1,0x00 ; blocktris.c:563      LDI R1,0
.org 0x1459
    POP16 RP1 ; blocktris.c:564      POP16 RP1
.org 0x145B
    STX [RP1],R0 ; blocktris.c:565      STX [RP1],R0
.org 0x145D
    LDI16 RP0,0xF21F ; blocktris.c:566      LDI16 RP0,0xF21F
.org 0x1461
    PUSH16 RP0 ; blocktris.c:567      PUSH16 RP0
.org 0x1463
    LDI16 RP0,0x0001 ; blocktris.c:568      LDI16 RP0,0x0001
.org 0x1467
    LDI R1,0x00 ; blocktris.c:569      LDI R1,0
.org 0x146A
    POP16 RP1 ; blocktris.c:570      POP16 RP1
.org 0x146C
    STX [RP1],R0 ; blocktris.c:571      STX [RP1],R0
.org 0x146E
    LDI16 RP0,0xF220 ; blocktris.c:572      LDI16 RP0,0xF220
.org 0x1472
    PUSH16 RP0 ; blocktris.c:573      PUSH16 RP0
.org 0x1474
    LDI16 RP0,0x0012 ; blocktris.c:574      LDI16 RP0,0x0012
.org 0x1478
    LDI R1,0x00 ; blocktris.c:575      LDI R1,0
.org 0x147B
    POP16 RP1 ; blocktris.c:576      POP16 RP1
.org 0x147D
    STX [RP1],R0 ; blocktris.c:577      STX [RP1],R0
.org 0x147F
    LDI16 RP0,0xF221 ; blocktris.c:578      LDI16 RP0,0xF221
.org 0x1483
    PUSH16 RP0 ; blocktris.c:579      PUSH16 RP0
.org 0x1485
    LDI16 RP0,0x0078 ; blocktris.c:580      LDI16 RP0,0x0078
.org 0x1489
    LDI R1,0x00 ; blocktris.c:581      LDI R1,0
.org 0x148C
    POP16 RP1 ; blocktris.c:582      POP16 RP1
.org 0x148E
    STX [RP1],R0 ; blocktris.c:583      STX [RP1],R0
.org 0x1490
    LDI16 RP0,0xF222 ; blocktris.c:584      LDI16 RP0,0xF222
.org 0x1494
    PUSH16 RP0 ; blocktris.c:585      PUSH16 RP0
.org 0x1496
    LDI16 RP0,0x0005 ; blocktris.c:586      LDI16 RP0,0x0005
.org 0x149A
    LDI R1,0x00 ; blocktris.c:587      LDI R1,0
.org 0x149D
    POP16 RP1 ; blocktris.c:588      POP16 RP1
.org 0x149F
    STX [RP1],R0 ; blocktris.c:589      STX [RP1],R0
.org 0x14A1
    LDI16 RP0,0x0000 ; blocktris.c:591      LDI16 RP0,0
.org 0x14A5
    LDI16 RP1,0x0008 ; blocktris.c:593      LDI16 RP1,8
.org 0x14A9
    ADD16 RP3,RP1 ; blocktris.c:594      ADD16 RP3,RP1
.org 0x14AB
    RET ; blocktris.c:595      RET
.org 0x14AC
    LDI16 RP1,0x0008 ; blocktris.c:599      LDI16 RP1,8
.org 0x14B0
    SUB16 RP3,RP1 ; blocktris.c:600      SUB16 RP3,RP1
.org 0x14B2
    LDI16 RP1,0xA000 ; blocktris.c:601      LDI16 RP1,0xA000
.org 0x14B6
    CMP16 RP3,RP1 ; blocktris.c:602      CMP16 RP3,RP1
.org 0x14B8
    BHS +3 ; blocktris.c:603      BHS +3
.org 0x14BA
    JMP 0x36E3 ; blocktris.c:604      JMP __frame_fault
.org 0x14BD
    LDS16 RP0,[SP+2] ; blocktris.c:605      LDS16 RP0,[SP+2]
.org 0x14C0
    STXI [RP3+0],R0 ; blocktris.c:606      STXI [RP3+0],R0
.org 0x14C3
    LDI16 RP0,0xF202 ; blocktris.c:608      LDI16 RP0,0xF202
.org 0x14C7
    PUSH16 RP0 ; blocktris.c:609      PUSH16 RP0
.org 0x14C9
    LDXI R0,[RP3+0] ; blocktris.c:610      LDXI R0,[RP3+0]
.org 0x14CC
    LDI R1,0x00 ; blocktris.c:611      LDI R1,0
.org 0x14CF
    LDI R1,0x00 ; blocktris.c:612      LDI R1,0
.org 0x14D2
    POP16 RP1 ; blocktris.c:613      POP16 RP1
.org 0x14D4
    STX [RP1],R0 ; blocktris.c:614      STX [RP1],R0
.org 0x14D6
    LDI16 RP0,0xF213 ; blocktris.c:615      LDI16 RP0,0xF213
.org 0x14DA
    PUSH16 RP0 ; blocktris.c:616      PUSH16 RP0
.org 0x14DC
    LDI16 RP0,0x0008 ; blocktris.c:617      LDI16 RP0,0x0008
.org 0x14E0
    LDI R1,0x00 ; blocktris.c:618      LDI R1,0
.org 0x14E3
    POP16 RP1 ; blocktris.c:619      POP16 RP1
.org 0x14E5
    STX [RP1],R0 ; blocktris.c:620      STX [RP1],R0
.org 0x14E7
    LDI16 RP0,0x0000 ; blocktris.c:622      LDI16 RP0,0
.org 0x14EB
    LDI16 RP1,0x0008 ; blocktris.c:624      LDI16 RP1,8
.org 0x14EF
    ADD16 RP3,RP1 ; blocktris.c:625      ADD16 RP3,RP1
.org 0x14F1
    RET ; blocktris.c:626      RET
.org 0x14F2
    LDI16 RP1,0x000A ; blocktris.c:630      LDI16 RP1,10
.org 0x14F6
    SUB16 RP3,RP1 ; blocktris.c:631      SUB16 RP3,RP1
.org 0x14F8
    LDI16 RP1,0xA000 ; blocktris.c:632      LDI16 RP1,0xA000
.org 0x14FC
    CMP16 RP3,RP1 ; blocktris.c:633      CMP16 RP3,RP1
.org 0x14FE
    BHS +3 ; blocktris.c:634      BHS +3
.org 0x1500
    JMP 0x36E3 ; blocktris.c:635      JMP __frame_fault
.org 0x1503
    LDS16 RP0,[SP+4] ; blocktris.c:636      LDS16 RP0,[SP+4]
.org 0x1506
    STXI [RP3+0],R0 ; blocktris.c:637      STXI [RP3+0],R0
.org 0x1509
    LDS16 RP0,[SP+2] ; blocktris.c:638      LDS16 RP0,[SP+2]
.org 0x150C
    STXI [RP3+1],R0 ; blocktris.c:639      STXI [RP3+1],R0
.org 0x150F
    LDXI R0,[RP3+1] ; blocktris.c:642      LDXI R0,[RP3+1]
.org 0x1512
    LDI R1,0x00 ; blocktris.c:643      LDI R1,0
.org 0x1515
    OR R0,R1 ; blocktris.c:644      OR R0,R1
.org 0x1517
    LDI16 RP0,0x0000 ; blocktris.c:645      LDI16 RP0,0
.org 0x151B
    BNE +2 ; blocktris.c:646      BNE +2
.org 0x151D
    INC16 RP0 ; blocktris.c:647      INC16 RP0
.org 0x151F
    OR R0,R1 ; blocktris.c:648      OR R0,R1
.org 0x1521
    BNE +3 ; blocktris.c:649      BNE +3
.org 0x1523
    JMP 0x153D ; blocktris.c:650      JMP L_47
.org 0x1526
    LDXI R0,[RP3+0] ; blocktris.c:651      LDXI R0,[RP3+0]
.org 0x1529
    LDI R1,0x00 ; blocktris.c:652      LDI R1,0
.org 0x152C
    LDI R1,0x00 ; blocktris.c:653      LDI R1,0
.org 0x152F
    PUSH16 RP0 ; blocktris.c:654      PUSH16 RP0
.org 0x1531
    CALL 0x14AC ; blocktris.c:655      CALL c_6B696C6C5F766F696365
.org 0x1534
    ADJSP +2 ; blocktris.c:656      ADJSP +2
.org 0x1536
    LDI16 RP0,0x0000 ; blocktris.c:657      LDI16 RP0,0
.org 0x153A
    JMP 0x15D8 ; blocktris.c:658      JMP L_43
.org 0x153D
    LDXI R0,[RP3+1] ; blocktris.c:661      LDXI R0,[RP3+1]
.org 0x1540
    LDI R1,0x00 ; blocktris.c:662      LDI R1,0
.org 0x1543
    LDI16 RP1,0x0003 ; blocktris.c:663      LDI16 RP1,0x0003
.org 0x1547
    CALL 0x36E6 ; blocktris.c:664      CALL __mul
.org 0x154A
    STXI16 [RP3+2],RP0 ; blocktris.c:665      STXI16 [RP3+2],RP0
.org 0x154D
    LDI16 RP0,0xF202 ; blocktris.c:666      LDI16 RP0,0xF202
.org 0x1551
    PUSH16 RP0 ; blocktris.c:667      PUSH16 RP0
.org 0x1553
    LDXI R0,[RP3+0] ; blocktris.c:668      LDXI R0,[RP3+0]
.org 0x1556
    LDI R1,0x00 ; blocktris.c:669      LDI R1,0
.org 0x1559
    LDI R1,0x00 ; blocktris.c:670      LDI R1,0
.org 0x155C
    POP16 RP1 ; blocktris.c:671      POP16 RP1
.org 0x155E
    STX [RP1],R0 ; blocktris.c:672      STX [RP1],R0
.org 0x1560
    LDI16 RP0,0xF210 ; blocktris.c:673      LDI16 RP0,0xF210
.org 0x1564
    PUSH16 RP0 ; blocktris.c:674      PUSH16 RP0
.org 0x1566
    LDI16 RP0,0x8144 ; blocktris.c:675      LDI16 RP0,c_7468656D655F7069746368
.org 0x156A
    LDXI16 RP1,[RP3+2] ; blocktris.c:676      LDXI16 RP1,[RP3+2]
.org 0x156D
    ADD16 RP0,RP1 ; blocktris.c:677      ADD16 RP0,RP1
.org 0x156F
    LDX R0,[RP0] ; blocktris.c:678      LDX R0,[RP0]
.org 0x1571
    LDI R1,0x00 ; blocktris.c:679      LDI R1,0
.org 0x1574
    LDI R1,0x00 ; blocktris.c:680      LDI R1,0
.org 0x1577
    POP16 RP1 ; blocktris.c:681      POP16 RP1
.org 0x1579
    STX [RP1],R0 ; blocktris.c:682      STX [RP1],R0
.org 0x157B
    LDI16 RP0,0xF211 ; blocktris.c:683      LDI16 RP0,0xF211
.org 0x157F
    PUSH16 RP0 ; blocktris.c:684      PUSH16 RP0
.org 0x1581
    LDI16 RP0,0x8144 ; blocktris.c:685      LDI16 RP0,c_7468656D655F7069746368
.org 0x1585
    PUSH16 RP0 ; blocktris.c:686      PUSH16 RP0
.org 0x1587
    LDXI16 RP0,[RP3+2] ; blocktris.c:687      LDXI16 RP0,[RP3+2]
.org 0x158A
    INC16 RP0 ; blocktris.c:688      INC16 RP0
.org 0x158C
    MOV16 RP1,RP0 ; blocktris.c:689      MOV16 RP1,RP0
.org 0x158E
    POP16 RP0 ; blocktris.c:690      POP16 RP0
.org 0x1590
    ADD16 RP0,RP1 ; blocktris.c:691      ADD16 RP0,RP1
.org 0x1592
    LDX R0,[RP0] ; blocktris.c:692      LDX R0,[RP0]
.org 0x1594
    LDI R1,0x00 ; blocktris.c:693      LDI R1,0
.org 0x1597
    LDI R1,0x00 ; blocktris.c:694      LDI R1,0
.org 0x159A
    POP16 RP1 ; blocktris.c:695      POP16 RP1
.org 0x159C
    STX [RP1],R0 ; blocktris.c:696      STX [RP1],R0
.org 0x159E
    LDI16 RP0,0xF212 ; blocktris.c:697      LDI16 RP0,0xF212
.org 0x15A2
    PUSH16 RP0 ; blocktris.c:698      PUSH16 RP0
.org 0x15A4
    LDI16 RP0,0x8144 ; blocktris.c:699      LDI16 RP0,c_7468656D655F7069746368
.org 0x15A8
    PUSH16 RP0 ; blocktris.c:700      PUSH16 RP0
.org 0x15AA
    LDXI16 RP0,[RP3+2] ; blocktris.c:701      LDXI16 RP0,[RP3+2]
.org 0x15AD
    INC16 RP0 ; blocktris.c:702      INC16 RP0
.org 0x15AF
    INC16 RP0 ; blocktris.c:703      INC16 RP0
.org 0x15B1
    MOV16 RP1,RP0 ; blocktris.c:704      MOV16 RP1,RP0
.org 0x15B3
    POP16 RP0 ; blocktris.c:705      POP16 RP0
.org 0x15B5
    ADD16 RP0,RP1 ; blocktris.c:706      ADD16 RP0,RP1
.org 0x15B7
    LDX R0,[RP0] ; blocktris.c:707      LDX R0,[RP0]
.org 0x15B9
    LDI R1,0x00 ; blocktris.c:708      LDI R1,0
.org 0x15BC
    LDI R1,0x00 ; blocktris.c:709      LDI R1,0
.org 0x15BF
    POP16 RP1 ; blocktris.c:710      POP16 RP1
.org 0x15C1
    STX [RP1],R0 ; blocktris.c:711      STX [RP1],R0
.org 0x15C3
    LDI16 RP0,0xF213 ; blocktris.c:712      LDI16 RP0,0xF213
.org 0x15C7
    PUSH16 RP0 ; blocktris.c:713      PUSH16 RP0
.org 0x15C9
    LDI16 RP0,0x0003 ; blocktris.c:714      LDI16 RP0,0x0003
.org 0x15CD
    LDI R1,0x00 ; blocktris.c:715      LDI R1,0
.org 0x15D0
    POP16 RP1 ; blocktris.c:716      POP16 RP1
.org 0x15D2
    STX [RP1],R0 ; blocktris.c:717      STX [RP1],R0
.org 0x15D4
    LDI16 RP0,0x0000 ; blocktris.c:719      LDI16 RP0,0
.org 0x15D8
    LDI16 RP1,0x000A ; blocktris.c:721      LDI16 RP1,10
.org 0x15DC
    ADD16 RP3,RP1 ; blocktris.c:722      ADD16 RP3,RP1
.org 0x15DE
    RET ; blocktris.c:723      RET
.org 0x15DF
    LDI16 RP1,0x0008 ; blocktris.c:727      LDI16 RP1,8
.org 0x15E3
    SUB16 RP3,RP1 ; blocktris.c:728      SUB16 RP3,RP1
.org 0x15E5
    LDI16 RP1,0xA000 ; blocktris.c:729      LDI16 RP1,0xA000
.org 0x15E9
    CMP16 RP3,RP1 ; blocktris.c:730      CMP16 RP3,RP1
.org 0x15EB
    BHS +3 ; blocktris.c:731      BHS +3
.org 0x15ED
    JMP 0x36E3 ; blocktris.c:732      JMP __frame_fault
.org 0x15F0
    LDS16 RP0,[SP+6] ; blocktris.c:733      LDS16 RP0,[SP+6]
.org 0x15F3
    STXI [RP3+0],R0 ; blocktris.c:734      STXI [RP3+0],R0
.org 0x15F6
    LDS16 RP0,[SP+4] ; blocktris.c:735      LDS16 RP0,[SP+4]
.org 0x15F9
    STXI [RP3+1],R0 ; blocktris.c:736      STXI [RP3+1],R0
.org 0x15FC
    LDS16 RP0,[SP+2] ; blocktris.c:737      LDS16 RP0,[SP+2]
.org 0x15FF
    STXI [RP3+2],R0 ; blocktris.c:738      STXI [RP3+2],R0
.org 0x1602
    LDI16 RP0,0xD600 ; blocktris.c:740      LDI16 RP0,0xD600
.org 0x1606
    PUSH16 RP0 ; blocktris.c:741      PUSH16 RP0
.org 0x1608
    LDXI R0,[RP3+1] ; blocktris.c:742      LDXI R0,[RP3+1]
.org 0x160B
    LDI R1,0x00 ; blocktris.c:743      LDI R1,0
.org 0x160E
    LDI16 RP1,0x0007 ; blocktris.c:744      LDI16 RP1,0x0007
.org 0x1612
    ANDI R2,0x0F ; blocktris.c:745      ANDI R2,15
.org 0x1615
    BEQ +8 ; blocktris.c:746      BEQ L_54
.org 0x1617
    SHL R0 ; blocktris.c:748      SHL R0
.org 0x1619
    RCL R1 ; blocktris.c:749      RCL R1
.org 0x161B
    DEC R2 ; blocktris.c:750      DEC R2
.org 0x161D
    BNE -8 ; blocktris.c:751      BNE L_53
.org 0x161F
    MOV16 RP1,RP0 ; blocktris.c:753      MOV16 RP1,RP0
.org 0x1621
    POP16 RP0 ; blocktris.c:754      POP16 RP0
.org 0x1623
    ADD16 RP0,RP1 ; blocktris.c:755      ADD16 RP0,RP1
.org 0x1625
    PUSH16 RP0 ; blocktris.c:756      PUSH16 RP0
.org 0x1627
    LDXI R0,[RP3+0] ; blocktris.c:757      LDXI R0,[RP3+0]
.org 0x162A
    LDI R1,0x00 ; blocktris.c:758      LDI R1,0
.org 0x162D
    SHL R0 ; blocktris.c:759      SHL R0
.org 0x162F
    RCL R1 ; blocktris.c:760      RCL R1
.org 0x1631
    MOV16 RP1,RP0 ; blocktris.c:761      MOV16 RP1,RP0
.org 0x1633
    POP16 RP0 ; blocktris.c:762      POP16 RP0
.org 0x1635
    ADD16 RP0,RP1 ; blocktris.c:763      ADD16 RP0,RP1
.org 0x1637
    PUSH16 RP0 ; blocktris.c:764      PUSH16 RP0
.org 0x1639
    CALL 0x1136 ; blocktris.c:765      CALL c_61646472657373
.org 0x163C
    ADJSP +2 ; blocktris.c:766      ADJSP +2
.org 0x163E
    LDXI R0,[RP3+2] ; blocktris.c:767      LDXI R0,[RP3+2]
.org 0x1641
    LDI R1,0x00 ; blocktris.c:768      LDI R1,0
.org 0x1644
    LDI R1,0x00 ; blocktris.c:769      LDI R1,0
.org 0x1647
    PUSH16 RP0 ; blocktris.c:770      PUSH16 RP0
.org 0x1649
    CALL 0x118F ; blocktris.c:771      CALL c_74696C65
.org 0x164C
    ADJSP +2 ; blocktris.c:772      ADJSP +2
.org 0x164E
    LDI16 RP0,0x0000 ; blocktris.c:774      LDI16 RP0,0
.org 0x1652
    LDI16 RP1,0x0008 ; blocktris.c:776      LDI16 RP1,8
.org 0x1656
    ADD16 RP3,RP1 ; blocktris.c:777      ADD16 RP3,RP1
.org 0x1658
    RET ; blocktris.c:778      RET
.org 0x1659
    LDI16 RP1,0x0008 ; blocktris.c:782      LDI16 RP1,8
.org 0x165D
    SUB16 RP3,RP1 ; blocktris.c:783      SUB16 RP3,RP1
.org 0x165F
    LDI16 RP1,0xA000 ; blocktris.c:784      LDI16 RP1,0xA000
.org 0x1663
    CMP16 RP3,RP1 ; blocktris.c:785      CMP16 RP3,RP1
.org 0x1665
    BHS +3 ; blocktris.c:786      BHS +3
.org 0x1667
    JMP 0x36E3 ; blocktris.c:787      JMP __frame_fault
.org 0x166A
    LDI16 RP0,0xF100 ; blocktris.c:790      LDI16 RP0,0xF100
.org 0x166E
    PUSH16 RP0 ; blocktris.c:791      PUSH16 RP0
.org 0x1670
    LDI16 RP0,0x0000 ; blocktris.c:792      LDI16 RP0,0x0000
.org 0x1674
    LDI R1,0x00 ; blocktris.c:793      LDI R1,0
.org 0x1677
    POP16 RP1 ; blocktris.c:794      POP16 RP1
.org 0x1679
    STX [RP1],R0 ; blocktris.c:795      STX [RP1],R0
.org 0x167B
    LDI16 RP0,0xD600 ; blocktris.c:796      LDI16 RP0,0xD600
.org 0x167F
    PUSH16 RP0 ; blocktris.c:797      PUSH16 RP0
.org 0x1681
    CALL 0x1136 ; blocktris.c:798      CALL c_61646472657373
.org 0x1684
    ADJSP +2 ; blocktris.c:799      ADJSP +2
.org 0x1686
    LDI16 RP0,0x0000 ; blocktris.c:800      LDI16 RP0,0x0000
.org 0x168A
    STXI16 [RP3+0],RP0 ; blocktris.c:801      STXI16 [RP3+0],RP0
.org 0x168D
    LDXI16 RP0,[RP3+0] ; blocktris.c:803      LDXI16 RP0,[RP3+0]
.org 0x1690
    LDI16 RP1,0x0780 ; blocktris.c:804      LDI16 RP1,0x0780
.org 0x1694
    CMP16 RP0,RP1 ; blocktris.c:805      CMP16 RP0,RP1
.org 0x1696
    BLO +3 ; blocktris.c:806      BLO +3
.org 0x1698
    JMP 0x16B4 ; blocktris.c:807      JMP L_62
.org 0x169B
    LDI16 RP0,0x0000 ; blocktris.c:808      LDI16 RP0,0x0000
.org 0x169F
    LDI R1,0x00 ; blocktris.c:809      LDI R1,0
.org 0x16A2
    PUSH16 RP0 ; blocktris.c:810      PUSH16 RP0
.org 0x16A4
    CALL 0x118F ; blocktris.c:811      CALL c_74696C65
.org 0x16A7
    ADJSP +2 ; blocktris.c:812      ADJSP +2
.org 0x16A9
    LDXI16 RP0,[RP3+0] ; blocktris.c:814      LDXI16 RP0,[RP3+0]
.org 0x16AC
    INC16 RP0 ; blocktris.c:815      INC16 RP0
.org 0x16AE
    STXI16 [RP3+0],RP0 ; blocktris.c:816      STXI16 [RP3+0],RP0
.org 0x16B1
    JMP 0x168D ; blocktris.c:817      JMP L_60
.org 0x16B4
    LDI16 RP0,0x0000 ; blocktris.c:821      LDI16 RP0,0
.org 0x16B8
    LDI16 RP1,0x0008 ; blocktris.c:823      LDI16 RP1,8
.org 0x16BC
    ADD16 RP3,RP1 ; blocktris.c:824      ADD16 RP3,RP1
.org 0x16BE
    RET ; blocktris.c:825      RET
.org 0x16BF
    LDI16 RP1,0x0009 ; blocktris.c:829      LDI16 RP1,9
.org 0x16C3
    SUB16 RP3,RP1 ; blocktris.c:830      SUB16 RP3,RP1
.org 0x16C5
    LDI16 RP1,0xA000 ; blocktris.c:831      LDI16 RP1,0xA000
.org 0x16C9
    CMP16 RP3,RP1 ; blocktris.c:832      CMP16 RP3,RP1
.org 0x16CB
    BHS +3 ; blocktris.c:833      BHS +3
.org 0x16CD
    JMP 0x36E3 ; blocktris.c:834      JMP __frame_fault
.org 0x16D0
    LDI16 RP0,0x9600 ; blocktris.c:844      LDI16 RP0,0x9600
.org 0x16D4
    PUSH16 RP0 ; blocktris.c:845      PUSH16 RP0
.org 0x16D6
    CALL 0x1136 ; blocktris.c:846      CALL c_61646472657373
.org 0x16D9
    ADJSP +2 ; blocktris.c:847      ADJSP +2
.org 0x16DB
    LDI16 RP0,0x0000 ; blocktris.c:848      LDI16 RP0,0x0000
.org 0x16DF
    LDI R1,0x00 ; blocktris.c:849      LDI R1,0
.org 0x16E2
    STXI [RP3+0],R0 ; blocktris.c:850      STXI [RP3+0],R0
.org 0x16E5
    LDXI R0,[RP3+0] ; blocktris.c:852      LDXI R0,[RP3+0]
.org 0x16E8
    LDI R1,0x00 ; blocktris.c:853      LDI R1,0
.org 0x16EB
    LDI16 RP1,0x000A ; blocktris.c:854      LDI16 RP1,0x000A
.org 0x16EF
    CMP16 RP0,RP1 ; blocktris.c:855      CMP16 RP0,RP1
.org 0x16F1
    BLT +3 ; blocktris.c:856      BLT +3
.org 0x16F3
    JMP 0x184F ; blocktris.c:857      JMP L_77
.org 0x16F6
    LDI16 RP0,0x0000 ; blocktris.c:858      LDI16 RP0,0x0000
.org 0x16FA
    LDI R1,0x00 ; blocktris.c:859      LDI R1,0
.org 0x16FD
    STXI [RP3+2],R0 ; blocktris.c:860      STXI [RP3+2],R0
.org 0x1700
    LDXI R0,[RP3+2] ; blocktris.c:862      LDXI R0,[RP3+2]
.org 0x1703
    LDI R1,0x00 ; blocktris.c:863      LDI R1,0
.org 0x1706
    LDI16 RP1,0x0008 ; blocktris.c:864      LDI16 RP1,0x0008
.org 0x170A
    CMP16 RP0,RP1 ; blocktris.c:865      CMP16 RP0,RP1
.org 0x170C
    BLT +3 ; blocktris.c:866      BLT +3
.org 0x170E
    JMP 0x183E ; blocktris.c:867      JMP L_81
.org 0x1711
    LDI16 RP0,0x0000 ; blocktris.c:868      LDI16 RP0,0x0000
.org 0x1715
    LDI R1,0x00 ; blocktris.c:869      LDI R1,0
.org 0x1718
    STXI [RP3+1],R0 ; blocktris.c:870      STXI [RP3+1],R0
.org 0x171B
    LDXI R0,[RP3+1] ; blocktris.c:872      LDXI R0,[RP3+1]
.org 0x171E
    LDI R1,0x00 ; blocktris.c:873      LDI R1,0
.org 0x1721
    LDI16 RP1,0x0004 ; blocktris.c:874      LDI16 RP1,0x0004
.org 0x1725
    CMP16 RP0,RP1 ; blocktris.c:875      CMP16 RP0,RP1
.org 0x1727
    BLT +3 ; blocktris.c:876      BLT +3
.org 0x1729
    JMP 0x182D ; blocktris.c:877      JMP L_85
.org 0x172C
    LDI16 RP0,0x0000 ; blocktris.c:878      LDI16 RP0,0x0000
.org 0x1730
    LDI R1,0x00 ; blocktris.c:879      LDI R1,0
.org 0x1733
    STXI [RP3+5],R0 ; blocktris.c:880      STXI [RP3+5],R0
.org 0x1736
    LDI16 RP0,0x0000 ; blocktris.c:881      LDI16 RP0,0x0000
.org 0x173A
    LDI R1,0x00 ; blocktris.c:882      LDI R1,0
.org 0x173D
    STXI [RP3+6],R0 ; blocktris.c:883      STXI [RP3+6],R0
.org 0x1740
    LDXI R0,[RP3+0] ; blocktris.c:884      LDXI R0,[RP3+0]
.org 0x1743
    LDI R1,0x00 ; blocktris.c:885      LDI R1,0
.org 0x1746
    OR R0,R1 ; blocktris.c:886      OR R0,R1
.org 0x1748
    BNE +3 ; blocktris.c:887      BNE +3
.org 0x174A
    JMP 0x17EB ; blocktris.c:888      JMP L_87
.org 0x174D
    LDXI R0,[RP3+0] ; blocktris.c:889      LDXI R0,[RP3+0]
.org 0x1750
    LDI R1,0x00 ; blocktris.c:890      LDI R1,0
.org 0x1753
    LDI R1,0x00 ; blocktris.c:891      LDI R1,0
.org 0x1756
    STXI [RP3+5],R0 ; blocktris.c:892      STXI [RP3+5],R0
.org 0x1759
    LDXI R0,[RP3+0] ; blocktris.c:893      LDXI R0,[RP3+0]
.org 0x175C
    LDI R1,0x00 ; blocktris.c:894      LDI R1,0
.org 0x175F
    LDI R1,0x00 ; blocktris.c:895      LDI R1,0
.org 0x1762
    STXI [RP3+6],R0 ; blocktris.c:896      STXI [RP3+6],R0
.org 0x1765
    LDXI R0,[RP3+2] ; blocktris.c:897      LDXI R0,[RP3+2]
.org 0x1768
    LDI R1,0x00 ; blocktris.c:898      LDI R1,0
.org 0x176B
    LDI16 RP1,0x0000 ; blocktris.c:899      LDI16 RP1,0x0000
.org 0x176F
    CMP16 RP0,RP1 ; blocktris.c:900      CMP16 RP0,RP1
.org 0x1771
    BEQ +3 ; blocktris.c:901      BEQ +3
.org 0x1773
    JMP 0x178D ; blocktris.c:902      JMP L_90
.org 0x1776
    LDI16 RP0,0x000F ; blocktris.c:903      LDI16 RP0,0x000F
.org 0x177A
    LDI R1,0x00 ; blocktris.c:904      LDI R1,0
.org 0x177D
    STXI [RP3+5],R0 ; blocktris.c:905      STXI [RP3+5],R0
.org 0x1780
    LDI16 RP0,0x000F ; blocktris.c:906      LDI16 RP0,0x000F
.org 0x1784
    LDI R1,0x00 ; blocktris.c:907      LDI R1,0
.org 0x1787
    STXI [RP3+6],R0 ; blocktris.c:908      STXI [RP3+6],R0
.org 0x178A
    JMP 0x17EB ; blocktris.c:910      JMP L_91
.org 0x178D
    LDXI R0,[RP3+2] ; blocktris.c:912      LDXI R0,[RP3+2]
.org 0x1790
    LDI R1,0x00 ; blocktris.c:913      LDI R1,0
.org 0x1793
    LDI16 RP1,0x0007 ; blocktris.c:914      LDI16 RP1,0x0007
.org 0x1797
    CMP16 RP0,RP1 ; blocktris.c:915      CMP16 RP0,RP1
.org 0x1799
    BEQ +3 ; blocktris.c:916      BEQ +3
.org 0x179B
    JMP 0x17B5 ; blocktris.c:917      JMP L_93
.org 0x179E
    LDI16 RP0,0x0001 ; blocktris.c:918      LDI16 RP0,0x0001
.org 0x17A2
    LDI R1,0x00 ; blocktris.c:919      LDI R1,0
.org 0x17A5
    STXI [RP3+5],R0 ; blocktris.c:920      STXI [RP3+5],R0
.org 0x17A8
    LDI16 RP0,0x0001 ; blocktris.c:921      LDI16 RP0,0x0001
.org 0x17AC
    LDI R1,0x00 ; blocktris.c:922      LDI R1,0
.org 0x17AF
    STXI [RP3+6],R0 ; blocktris.c:923      STXI [RP3+6],R0
.org 0x17B2
    JMP 0x17EB ; blocktris.c:925      JMP L_94
.org 0x17B5
    LDXI R0,[RP3+1] ; blocktris.c:927      LDXI R0,[RP3+1]
.org 0x17B8
    LDI R1,0x00 ; blocktris.c:928      LDI R1,0
.org 0x17BB
    LDI16 RP1,0x0000 ; blocktris.c:929      LDI16 RP1,0x0000
.org 0x17BF
    CMP16 RP0,RP1 ; blocktris.c:930      CMP16 RP0,RP1
.org 0x17C1
    BEQ +3 ; blocktris.c:931      BEQ +3
.org 0x17C3
    JMP 0x17D0 ; blocktris.c:932      JMP L_97
.org 0x17C6
    LDI16 RP0,0x000F ; blocktris.c:933      LDI16 RP0,0x000F
.org 0x17CA
    LDI R1,0x00 ; blocktris.c:934      LDI R1,0
.org 0x17CD
    STXI [RP3+5],R0 ; blocktris.c:935      STXI [RP3+5],R0
.org 0x17D0
    LDXI R0,[RP3+1] ; blocktris.c:937      LDXI R0,[RP3+1]
.org 0x17D3
    LDI R1,0x00 ; blocktris.c:938      LDI R1,0
.org 0x17D6
    LDI16 RP1,0x0003 ; blocktris.c:939      LDI16 RP1,0x0003
.org 0x17DA
    CMP16 RP0,RP1 ; blocktris.c:940      CMP16 RP0,RP1
.org 0x17DC
    BEQ +3 ; blocktris.c:941      BEQ +3
.org 0x17DE
    JMP 0x17EB ; blocktris.c:942      JMP L_99
.org 0x17E1
    LDI16 RP0,0x0001 ; blocktris.c:943      LDI16 RP0,0x0001
.org 0x17E5
    LDI R1,0x00 ; blocktris.c:944      LDI R1,0
.org 0x17E8
    STXI [RP3+6],R0 ; blocktris.c:945      STXI [RP3+6],R0
.org 0x17EB
    LDI16 RP0,0xF106 ; blocktris.c:952      LDI16 RP0,0xF106
.org 0x17EF
    PUSH16 RP0 ; blocktris.c:953      PUSH16 RP0
.org 0x17F1
    LDXI R0,[RP3+5] ; blocktris.c:954      LDXI R0,[RP3+5]
.org 0x17F4
    LDI R1,0x00 ; blocktris.c:955      LDI R1,0
.org 0x17F7
    LDI16 RP1,0x0004 ; blocktris.c:956      LDI16 RP1,0x0004
.org 0x17FB
    ANDI R2,0x0F ; blocktris.c:957      ANDI R2,15
.org 0x17FE
    BEQ +8 ; blocktris.c:958      BEQ L_102
.org 0x1800
    SHL R0 ; blocktris.c:960      SHL R0
.org 0x1802
    RCL R1 ; blocktris.c:961      RCL R1
.org 0x1804
    DEC R2 ; blocktris.c:962      DEC R2
.org 0x1806
    BNE -8 ; blocktris.c:963      BNE L_101
.org 0x1808
    LDXI R2,[RP3+6] ; blocktris.c:965      LDXI R2,[RP3+6]
.org 0x180B
    LDI R3,0x00 ; blocktris.c:966      LDI R3,0
.org 0x180E
    OR R0,R2 ; blocktris.c:967      OR R0,R2
.org 0x1810
    OR R1,R3 ; blocktris.c:968      OR R1,R3
.org 0x1812
    LDI R1,0x00 ; blocktris.c:969      LDI R1,0
.org 0x1815
    LDI R1,0x00 ; blocktris.c:970      LDI R1,0
.org 0x1818
    POP16 RP1 ; blocktris.c:971      POP16 RP1
.org 0x181A
    STX [RP1],R0 ; blocktris.c:972      STX [RP1],R0
.org 0x181C
    LDXI R0,[RP3+1] ; blocktris.c:975      LDXI R0,[RP3+1]
.org 0x181F
    LDI R1,0x00 ; blocktris.c:976      LDI R1,0
.org 0x1822
    INC16 RP0 ; blocktris.c:977      INC16 RP0
.org 0x1824
    LDI R1,0x00 ; blocktris.c:978      LDI R1,0
.org 0x1827
    STXI [RP3+1],R0 ; blocktris.c:979      STXI [RP3+1],R0
.org 0x182A
    JMP 0x171B ; blocktris.c:980      JMP L_83
.org 0x182D
    LDXI R0,[RP3+2] ; blocktris.c:984      LDXI R0,[RP3+2]
.org 0x1830
    LDI R1,0x00 ; blocktris.c:985      LDI R1,0
.org 0x1833
    INC16 RP0 ; blocktris.c:986      INC16 RP0
.org 0x1835
    LDI R1,0x00 ; blocktris.c:987      LDI R1,0
.org 0x1838
    STXI [RP3+2],R0 ; blocktris.c:988      STXI [RP3+2],R0
.org 0x183B
    JMP 0x1700 ; blocktris.c:989      JMP L_79
.org 0x183E
    LDXI R0,[RP3+0] ; blocktris.c:993      LDXI R0,[RP3+0]
.org 0x1841
    LDI R1,0x00 ; blocktris.c:994      LDI R1,0
.org 0x1844
    INC16 RP0 ; blocktris.c:995      INC16 RP0
.org 0x1846
    LDI R1,0x00 ; blocktris.c:996      LDI R1,0
.org 0x1849
    STXI [RP3+0],R0 ; blocktris.c:997      STXI [RP3+0],R0
.org 0x184C
    JMP 0x16E5 ; blocktris.c:998      JMP L_75
.org 0x184F
    LDI16 RP0,0x9A00 ; blocktris.c:1001      LDI16 RP0,0x9A00
.org 0x1853
    PUSH16 RP0 ; blocktris.c:1002      PUSH16 RP0
.org 0x1855
    CALL 0x1136 ; blocktris.c:1003      CALL c_61646472657373
.org 0x1858
    ADJSP +2 ; blocktris.c:1004      ADJSP +2
.org 0x185A
    LDI16 RP0,0x0000 ; blocktris.c:1005      LDI16 RP0,0x0000
.org 0x185E
    STXI16 [RP3+7],RP0 ; blocktris.c:1006      STXI16 [RP3+7],RP0
.org 0x1861
    LDI16 RP0,0x0000 ; blocktris.c:1007      LDI16 RP0,0x0000
.org 0x1865
    LDI R1,0x00 ; blocktris.c:1008      LDI R1,0
.org 0x1868
    STXI [RP3+0],R0 ; blocktris.c:1009      STXI [RP3+0],R0
.org 0x186B
    LDXI R0,[RP3+0] ; blocktris.c:1011      LDXI R0,[RP3+0]
.org 0x186E
    LDI R1,0x00 ; blocktris.c:1012      LDI R1,0
.org 0x1871
    LDI16 RP1,0x0024 ; blocktris.c:1013      LDI16 RP1,0x0024
.org 0x1875
    CMP16 RP0,RP1 ; blocktris.c:1014      CMP16 RP0,RP1
.org 0x1877
    BLT +3 ; blocktris.c:1015      BLT +3
.org 0x1879
    JMP 0x19B6 ; blocktris.c:1016      JMP L_106
.org 0x187C
    LDI16 RP0,0x0000 ; blocktris.c:1017      LDI16 RP0,0x0000
.org 0x1880
    LDI R1,0x00 ; blocktris.c:1018      LDI R1,0
.org 0x1883
    STXI [RP3+2],R0 ; blocktris.c:1019      STXI [RP3+2],R0
.org 0x1886
    LDXI R0,[RP3+2] ; blocktris.c:1021      LDXI R0,[RP3+2]
.org 0x1889
    LDI R1,0x00 ; blocktris.c:1022      LDI R1,0
.org 0x188C
    LDI16 RP1,0x0008 ; blocktris.c:1023      LDI16 RP1,0x0008
.org 0x1890
    CMP16 RP0,RP1 ; blocktris.c:1024      CMP16 RP0,RP1
.org 0x1892
    BLT +3 ; blocktris.c:1025      BLT +3
.org 0x1894
    JMP 0x19A5 ; blocktris.c:1026      JMP L_110
.org 0x1897
    LDI16 RP0,0x0000 ; blocktris.c:1027      LDI16 RP0,0x0000
.org 0x189B
    LDI R1,0x00 ; blocktris.c:1028      LDI R1,0
.org 0x189E
    STXI [RP3+4],R0 ; blocktris.c:1029      STXI [RP3+4],R0
.org 0x18A1
    LDXI R0,[RP3+2] ; blocktris.c:1030      LDXI R0,[RP3+2]
.org 0x18A4
    LDI R1,0x00 ; blocktris.c:1031      LDI R1,0
.org 0x18A7
    LDI16 RP1,0x0007 ; blocktris.c:1032      LDI16 RP1,0x0007
.org 0x18AB
    CMP16 RP0,RP1 ; blocktris.c:1033      CMP16 RP0,RP1
.org 0x18AD
    BLT +3 ; blocktris.c:1034      BLT +3
.org 0x18AF
    JMP 0x18D5 ; blocktris.c:1035      JMP L_112
.org 0x18B2
    LDI16 RP0,0x8048 ; blocktris.c:1036      LDI16 RP0,c_666F6E745F726F7773
.org 0x18B6
    PUSH16 RP0 ; blocktris.c:1037      PUSH16 RP0
.org 0x18B8
    LDXI16 RP0,[RP3+7] ; blocktris.c:1038      LDXI16 RP0,[RP3+7]
.org 0x18BB
    MOV16 RP2,RP0 ; blocktris.c:1039      MOV16 RP2,RP0
.org 0x18BD
    INC16 RP0 ; blocktris.c:1040      INC16 RP0
.org 0x18BF
    STXI16 [RP3+7],RP0 ; blocktris.c:1041      STXI16 [RP3+7],RP0
.org 0x18C2
    MOV16 RP0,RP2 ; blocktris.c:1042      MOV16 RP0,RP2
.org 0x18C4
    MOV16 RP1,RP0 ; blocktris.c:1043      MOV16 RP1,RP0
.org 0x18C6
    POP16 RP0 ; blocktris.c:1044      POP16 RP0
.org 0x18C8
    ADD16 RP0,RP1 ; blocktris.c:1045      ADD16 RP0,RP1
.org 0x18CA
    LDX R0,[RP0] ; blocktris.c:1046      LDX R0,[RP0]
.org 0x18CC
    LDI R1,0x00 ; blocktris.c:1047      LDI R1,0
.org 0x18CF
    LDI R1,0x00 ; blocktris.c:1048      LDI R1,0
.org 0x18D2
    STXI [RP3+4],R0 ; blocktris.c:1049      STXI [RP3+4],R0
.org 0x18D5
    LDXI R0,[RP3+4] ; blocktris.c:1051      LDXI R0,[RP3+4]
.org 0x18D8
    LDI R1,0x00 ; blocktris.c:1052      LDI R1,0
.org 0x18DB
    SHL R0 ; blocktris.c:1053      SHL R0
.org 0x18DD
    RCL R1 ; blocktris.c:1054      RCL R1
.org 0x18DF
    SHL R0 ; blocktris.c:1055      SHL R0
.org 0x18E1
    RCL R1 ; blocktris.c:1056      RCL R1
.org 0x18E3
    LDI R1,0x00 ; blocktris.c:1057      LDI R1,0
.org 0x18E6
    LDI R1,0x00 ; blocktris.c:1058      LDI R1,0
.org 0x18E9
    STXI [RP3+4],R0 ; blocktris.c:1059      STXI [RP3+4],R0
.org 0x18EC
    LDI16 RP0,0x0000 ; blocktris.c:1060      LDI16 RP0,0x0000
.org 0x18F0
    LDI R1,0x00 ; blocktris.c:1061      LDI R1,0
.org 0x18F3
    STXI [RP3+3],R0 ; blocktris.c:1062      STXI [RP3+3],R0
.org 0x18F6
    LDXI R0,[RP3+3] ; blocktris.c:1064      LDXI R0,[RP3+3]
.org 0x18F9
    LDI R1,0x00 ; blocktris.c:1065      LDI R1,0
.org 0x18FC
    LDI16 RP1,0x0004 ; blocktris.c:1066      LDI16 RP1,0x0004
.org 0x1900
    CMP16 RP0,RP1 ; blocktris.c:1067      CMP16 RP0,RP1
.org 0x1902
    BLT +3 ; blocktris.c:1068      BLT +3
.org 0x1904
    JMP 0x1994 ; blocktris.c:1069      JMP L_117
.org 0x1907
    LDI16 RP0,0x0000 ; blocktris.c:1070      LDI16 RP0,0x0000
.org 0x190B
    LDI R1,0x00 ; blocktris.c:1071      LDI R1,0
.org 0x190E
    STXI [RP3+5],R0 ; blocktris.c:1072      STXI [RP3+5],R0
.org 0x1911
    LDXI R0,[RP3+4] ; blocktris.c:1073      LDXI R0,[RP3+4]
.org 0x1914
    LDI R1,0x00 ; blocktris.c:1074      LDI R1,0
.org 0x1917
    LDI16 RP1,0x0080 ; blocktris.c:1075      LDI16 RP1,0x0080
.org 0x191B
    AND R0,R2 ; blocktris.c:1076      AND R0,R2
.org 0x191D
    AND R1,R3 ; blocktris.c:1077      AND R1,R3
.org 0x191F
    OR R0,R1 ; blocktris.c:1078      OR R0,R1
.org 0x1921
    BNE +3 ; blocktris.c:1079      BNE +3
.org 0x1923
    JMP 0x1930 ; blocktris.c:1080      JMP L_119
.org 0x1926
    LDI16 RP0,0x00F0 ; blocktris.c:1081      LDI16 RP0,0x00F0
.org 0x192A
    LDI R1,0x00 ; blocktris.c:1082      LDI R1,0
.org 0x192D
    STXI [RP3+5],R0 ; blocktris.c:1083      STXI [RP3+5],R0
.org 0x1930
    LDXI R0,[RP3+4] ; blocktris.c:1085      LDXI R0,[RP3+4]
.org 0x1933
    LDI R1,0x00 ; blocktris.c:1086      LDI R1,0
.org 0x1936
    LDI16 RP1,0x0040 ; blocktris.c:1087      LDI16 RP1,0x0040
.org 0x193A
    AND R0,R2 ; blocktris.c:1088      AND R0,R2
.org 0x193C
    AND R1,R3 ; blocktris.c:1089      AND R1,R3
.org 0x193E
    OR R0,R1 ; blocktris.c:1090      OR R0,R1
.org 0x1940
    BNE +3 ; blocktris.c:1091      BNE +3
.org 0x1942
    JMP 0x1959 ; blocktris.c:1092      JMP L_121
.org 0x1945
    LDXI R0,[RP3+5] ; blocktris.c:1093      LDXI R0,[RP3+5]
.org 0x1948
    LDI R1,0x00 ; blocktris.c:1094      LDI R1,0
.org 0x194B
    LDI16 RP1,0x000F ; blocktris.c:1095      LDI16 RP1,0x000F
.org 0x194F
    OR R0,R2 ; blocktris.c:1096      OR R0,R2
.org 0x1951
    OR R1,R3 ; blocktris.c:1097      OR R1,R3
.org 0x1953
    LDI R1,0x00 ; blocktris.c:1098      LDI R1,0
.org 0x1956
    STXI [RP3+5],R0 ; blocktris.c:1099      STXI [RP3+5],R0
.org 0x1959
    LDI16 RP0,0xF106 ; blocktris.c:1101      LDI16 RP0,0xF106
.org 0x195D
    PUSH16 RP0 ; blocktris.c:1102      PUSH16 RP0
.org 0x195F
    LDXI R0,[RP3+5] ; blocktris.c:1103      LDXI R0,[RP3+5]
.org 0x1962
    LDI R1,0x00 ; blocktris.c:1104      LDI R1,0
.org 0x1965
    LDI R1,0x00 ; blocktris.c:1105      LDI R1,0
.org 0x1968
    POP16 RP1 ; blocktris.c:1106      POP16 RP1
.org 0x196A
    STX [RP1],R0 ; blocktris.c:1107      STX [RP1],R0
.org 0x196C
    LDXI R0,[RP3+4] ; blocktris.c:1108      LDXI R0,[RP3+4]
.org 0x196F
    LDI R1,0x00 ; blocktris.c:1109      LDI R1,0
.org 0x1972
    SHL R0 ; blocktris.c:1110      SHL R0
.org 0x1974
    RCL R1 ; blocktris.c:1111      RCL R1
.org 0x1976
    SHL R0 ; blocktris.c:1112      SHL R0
.org 0x1978
    RCL R1 ; blocktris.c:1113      RCL R1
.org 0x197A
    LDI R1,0x00 ; blocktris.c:1114      LDI R1,0
.org 0x197D
    LDI R1,0x00 ; blocktris.c:1115      LDI R1,0
.org 0x1980
    STXI [RP3+4],R0 ; blocktris.c:1116      STXI [RP3+4],R0
.org 0x1983
    LDXI R0,[RP3+3] ; blocktris.c:1119      LDXI R0,[RP3+3]
.org 0x1986
    LDI R1,0x00 ; blocktris.c:1120      LDI R1,0
.org 0x1989
    INC16 RP0 ; blocktris.c:1121      INC16 RP0
.org 0x198B
    LDI R1,0x00 ; blocktris.c:1122      LDI R1,0
.org 0x198E
    STXI [RP3+3],R0 ; blocktris.c:1123      STXI [RP3+3],R0
.org 0x1991
    JMP 0x18F6 ; blocktris.c:1124      JMP L_115
.org 0x1994
    LDXI R0,[RP3+2] ; blocktris.c:1129      LDXI R0,[RP3+2]
.org 0x1997
    LDI R1,0x00 ; blocktris.c:1130      LDI R1,0
.org 0x199A
    INC16 RP0 ; blocktris.c:1131      INC16 RP0
.org 0x199C
    LDI R1,0x00 ; blocktris.c:1132      LDI R1,0
.org 0x199F
    STXI [RP3+2],R0 ; blocktris.c:1133      STXI [RP3+2],R0
.org 0x19A2
    JMP 0x1886 ; blocktris.c:1134      JMP L_108
.org 0x19A5
    LDXI R0,[RP3+0] ; blocktris.c:1138      LDXI R0,[RP3+0]
.org 0x19A8
    LDI R1,0x00 ; blocktris.c:1139      LDI R1,0
.org 0x19AB
    INC16 RP0 ; blocktris.c:1140      INC16 RP0
.org 0x19AD
    LDI R1,0x00 ; blocktris.c:1141      LDI R1,0
.org 0x19B0
    STXI [RP3+0],R0 ; blocktris.c:1142      STXI [RP3+0],R0
.org 0x19B3
    JMP 0x186B ; blocktris.c:1143      JMP L_104
.org 0x19B6
    LDI16 RP0,0x0000 ; blocktris.c:1147      LDI16 RP0,0
.org 0x19BA
    LDI16 RP1,0x0009 ; blocktris.c:1149      LDI16 RP1,9
.org 0x19BE
    ADD16 RP3,RP1 ; blocktris.c:1150      ADD16 RP3,RP1
.org 0x19C0
    RET ; blocktris.c:1151      RET
.org 0x19C1
    LDI16 RP1,0x000C ; blocktris.c:1155      LDI16 RP1,12
.org 0x19C5
    SUB16 RP3,RP1 ; blocktris.c:1156      SUB16 RP3,RP1
.org 0x19C7
    LDI16 RP1,0xA000 ; blocktris.c:1157      LDI16 RP1,0xA000
.org 0x19CB
    CMP16 RP3,RP1 ; blocktris.c:1158      CMP16 RP3,RP1
.org 0x19CD
    BHS +3 ; blocktris.c:1159      BHS +3
.org 0x19CF
    JMP 0x36E3 ; blocktris.c:1160      JMP __frame_fault
.org 0x19D2
    LDS16 RP0,[SP+6] ; blocktris.c:1161      LDS16 RP0,[SP+6]
.org 0x19D5
    STXI [RP3+0],R0 ; blocktris.c:1162      STXI [RP3+0],R0
.org 0x19D8
    LDS16 RP0,[SP+4] ; blocktris.c:1163      LDS16 RP0,[SP+4]
.org 0x19DB
    STXI [RP3+1],R0 ; blocktris.c:1164      STXI [RP3+1],R0
.org 0x19DE
    LDS16 RP0,[SP+2] ; blocktris.c:1165      LDS16 RP0,[SP+2]
.org 0x19E1
    STXI16 [RP3+2],RP0 ; blocktris.c:1166      STXI16 [RP3+2],RP0
.org 0x19E4
    LDI16 RP0,0x0000 ; blocktris.c:1169      LDI16 RP0,0x0000
.org 0x19E8
    LDI R1,0x00 ; blocktris.c:1170      LDI R1,0
.org 0x19EB
    STXI [RP3+4],R0 ; blocktris.c:1171      STXI [RP3+4],R0
.org 0x19EE
    LDXI R0,[RP3+4] ; blocktris.c:1173      LDXI R0,[RP3+4]
.org 0x19F1
    LDI R1,0x00 ; blocktris.c:1174      LDI R1,0
.org 0x19F4
    LDI16 RP1,0x0005 ; blocktris.c:1175      LDI16 RP1,0x0005
.org 0x19F8
    CMP16 RP0,RP1 ; blocktris.c:1176      CMP16 RP0,RP1
.org 0x19FA
    BLT +3 ; blocktris.c:1177      BLT +3
.org 0x19FC
    JMP 0x1A69 ; blocktris.c:1178      JMP L_130
.org 0x19FF
    LDXI R0,[RP3+0] ; blocktris.c:1179      LDXI R0,[RP3+0]
.org 0x1A02
    LDI R1,0x00 ; blocktris.c:1180      LDI R1,0
.org 0x1A05
    LDI16 RP1,0x0004 ; blocktris.c:1181      LDI16 RP1,0x0004
.org 0x1A09
    ADD16 RP0,RP1 ; blocktris.c:1182      ADD16 RP0,RP1
.org 0x1A0B
    LDXI R2,[RP3+4] ; blocktris.c:1183      LDXI R2,[RP3+4]
.org 0x1A0E
    LDI R3,0x00 ; blocktris.c:1184      LDI R3,0
.org 0x1A11
    SUB16 RP0,RP1 ; blocktris.c:1185      SUB16 RP0,RP1
.org 0x1A13
    LDI R1,0x00 ; blocktris.c:1186      LDI R1,0
.org 0x1A16
    LDI R1,0x00 ; blocktris.c:1187      LDI R1,0
.org 0x1A19
    PUSH16 RP0 ; blocktris.c:1188      PUSH16 RP0
.org 0x1A1B
    LDXI R0,[RP3+1] ; blocktris.c:1189      LDXI R0,[RP3+1]
.org 0x1A1E
    LDI R1,0x00 ; blocktris.c:1190      LDI R1,0
.org 0x1A21
    LDI R1,0x00 ; blocktris.c:1191      LDI R1,0
.org 0x1A24
    PUSH16 RP0 ; blocktris.c:1192      PUSH16 RP0
.org 0x1A26
    LDI16 RP0,0x003A ; blocktris.c:1193      LDI16 RP0,0x003A
.org 0x1A2A
    PUSH16 RP0 ; blocktris.c:1194      PUSH16 RP0
.org 0x1A2C
    LDXI16 RP0,[RP3+2] ; blocktris.c:1195      LDXI16 RP0,[RP3+2]
.org 0x1A2F
    LDI16 RP1,0x000A ; blocktris.c:1196      LDI16 RP1,0x000A
.org 0x1A33
    CALL 0x3720 ; blocktris.c:1197      CALL __udiv
.org 0x1A36
    MOV16 RP0,RP2 ; blocktris.c:1198      MOV16 RP0,RP2
.org 0x1A38
    MOV16 RP1,RP0 ; blocktris.c:1199      MOV16 RP1,RP0
.org 0x1A3A
    POP16 RP0 ; blocktris.c:1200      POP16 RP0
.org 0x1A3C
    ADD16 RP0,RP1 ; blocktris.c:1201      ADD16 RP0,RP1
.org 0x1A3E
    LDI R1,0x00 ; blocktris.c:1202      LDI R1,0
.org 0x1A41
    LDI R1,0x00 ; blocktris.c:1203      LDI R1,0
.org 0x1A44
    PUSH16 RP0 ; blocktris.c:1204      PUSH16 RP0
.org 0x1A46
    CALL 0x15DF ; blocktris.c:1205      CALL c_707574
.org 0x1A49
    ADJSP +6 ; blocktris.c:1206      ADJSP +6
.org 0x1A4B
    LDXI16 RP0,[RP3+2] ; blocktris.c:1207      LDXI16 RP0,[RP3+2]
.org 0x1A4E
    LDI16 RP1,0x000A ; blocktris.c:1208      LDI16 RP1,0x000A
.org 0x1A52
    CALL 0x3720 ; blocktris.c:1209      CALL __udiv
.org 0x1A55
    STXI16 [RP3+2],RP0 ; blocktris.c:1210      STXI16 [RP3+2],RP0
.org 0x1A58
    LDXI R0,[RP3+4] ; blocktris.c:1213      LDXI R0,[RP3+4]
.org 0x1A5B
    LDI R1,0x00 ; blocktris.c:1214      LDI R1,0
.org 0x1A5E
    INC16 RP0 ; blocktris.c:1215      INC16 RP0
.org 0x1A60
    LDI R1,0x00 ; blocktris.c:1216      LDI R1,0
.org 0x1A63
    STXI [RP3+4],R0 ; blocktris.c:1217      STXI [RP3+4],R0
.org 0x1A66
    JMP 0x19EE ; blocktris.c:1218      JMP L_128
.org 0x1A69
    LDI16 RP0,0x0000 ; blocktris.c:1222      LDI16 RP0,0
.org 0x1A6D
    LDI16 RP1,0x000C ; blocktris.c:1224      LDI16 RP1,12
.org 0x1A71
    ADD16 RP3,RP1 ; blocktris.c:1225      ADD16 RP3,RP1
.org 0x1A73
    RET ; blocktris.c:1226      RET
.org 0x1A74
    LDI16 RP1,0x0008 ; blocktris.c:1230      LDI16 RP1,8
.org 0x1A78
    SUB16 RP3,RP1 ; blocktris.c:1231      SUB16 RP3,RP1
.org 0x1A7A
    LDI16 RP1,0xA000 ; blocktris.c:1232      LDI16 RP1,0xA000
.org 0x1A7E
    CMP16 RP3,RP1 ; blocktris.c:1233      CMP16 RP3,RP1
.org 0x1A80
    BHS +3 ; blocktris.c:1234      BHS +3
.org 0x1A82
    JMP 0x36E3 ; blocktris.c:1235      JMP __frame_fault
.org 0x1A85
    LDI16 RP0,0x0000 ; blocktris.c:1238      LDI16 RP0,0x0000
.org 0x1A89
    LDI R1,0x00 ; blocktris.c:1239      LDI R1,0
.org 0x1A8C
    STXI [RP3+0],R0 ; blocktris.c:1240      STXI [RP3+0],R0
.org 0x1A8F
    LDXI R0,[RP3+0] ; blocktris.c:1242      LDXI R0,[RP3+0]
.org 0x1A92
    LDI R1,0x00 ; blocktris.c:1243      LDI R1,0
.org 0x1A95
    LDI16 RP1,0x0008 ; blocktris.c:1244      LDI16 RP1,0x0008
.org 0x1A99
    CMP16 RP0,RP1 ; blocktris.c:1245      CMP16 RP0,RP1
.org 0x1A9B
    BLT +3 ; blocktris.c:1246      BLT +3
.org 0x1A9D
    JMP 0x1AC1 ; blocktris.c:1247      JMP L_139
.org 0x1AA0
    LDXI R0,[RP3+0] ; blocktris.c:1248      LDXI R0,[RP3+0]
.org 0x1AA3
    LDI R1,0x00 ; blocktris.c:1249      LDI R1,0
.org 0x1AA6
    LDI R1,0x00 ; blocktris.c:1250      LDI R1,0
.org 0x1AA9
    PUSH16 RP0 ; blocktris.c:1251      PUSH16 RP0
.org 0x1AAB
    CALL 0x14AC ; blocktris.c:1252      CALL c_6B696C6C5F766F696365
.org 0x1AAE
    ADJSP +2 ; blocktris.c:1253      ADJSP +2
.org 0x1AB0
    LDXI R0,[RP3+0] ; blocktris.c:1255      LDXI R0,[RP3+0]
.org 0x1AB3
    LDI R1,0x00 ; blocktris.c:1256      LDI R1,0
.org 0x1AB6
    INC16 RP0 ; blocktris.c:1257      INC16 RP0
.org 0x1AB8
    LDI R1,0x00 ; blocktris.c:1258      LDI R1,0
.org 0x1ABB
    STXI [RP3+0],R0 ; blocktris.c:1259      STXI [RP3+0],R0
.org 0x1ABE
    JMP 0x1A8F ; blocktris.c:1260      JMP L_137
.org 0x1AC1
    LDI16 RP0,0x0000 ; blocktris.c:1263      LDI16 RP0,0x0000
.org 0x1AC5
    LDI R1,0x00 ; blocktris.c:1264      LDI R1,0
.org 0x1AC8
    ST [0x84FA],R0 ; blocktris.c:1265      ST [c_6678+0],R0
.org 0x1ACC
    LDI16 RP0,0x0000 ; blocktris.c:1267      LDI16 RP0,0
.org 0x1AD0
    LDI16 RP1,0x0008 ; blocktris.c:1269      LDI16 RP1,8
.org 0x1AD4
    ADD16 RP3,RP1 ; blocktris.c:1270      ADD16 RP3,RP1
.org 0x1AD6
    RET ; blocktris.c:1271      RET
.org 0x1AD7
    LDI16 RP1,0x000A ; blocktris.c:1275      LDI16 RP1,10
.org 0x1ADB
    SUB16 RP3,RP1 ; blocktris.c:1276      SUB16 RP3,RP1
.org 0x1ADD
    LDI16 RP1,0xA000 ; blocktris.c:1277      LDI16 RP1,0xA000
.org 0x1AE1
    CMP16 RP3,RP1 ; blocktris.c:1278      CMP16 RP3,RP1
.org 0x1AE3
    BHS +3 ; blocktris.c:1279      BHS +3
.org 0x1AE5
    JMP 0x36E3 ; blocktris.c:1280      JMP __frame_fault
.org 0x1AE8
    LDS16 RP0,[SP+2] ; blocktris.c:1281      LDS16 RP0,[SP+2]
.org 0x1AEB
    STXI [RP3+0],R0 ; blocktris.c:1282      STXI [RP3+0],R0
.org 0x1AEE
    LDXI R0,[RP3+0] ; blocktris.c:1284      LDXI R0,[RP3+0]
.org 0x1AF1
    LDI R1,0x00 ; blocktris.c:1285      LDI R1,0
.org 0x1AF4
    LDI R1,0x00 ; blocktris.c:1286      LDI R1,0
.org 0x1AF7
    ST [0x84FB],R0 ; blocktris.c:1287      ST [c_66785F6B696E64+0],R0
.org 0x1AFB
    LDI16 RP0,0x0005 ; blocktris.c:1288      LDI16 RP0,0x0005
.org 0x1AFF
    LDI R1,0x00 ; blocktris.c:1289      LDI R1,0
.org 0x1B02
    ST [0x84FA],R0 ; blocktris.c:1290      ST [c_6678+0],R0
.org 0x1B06
    LDI16 RP0,0x0003 ; blocktris.c:1291      LDI16 RP0,0x0003
.org 0x1B0A
    LDI R1,0x00 ; blocktris.c:1292      LDI R1,0
.org 0x1B0D
    PUSH16 RP0 ; blocktris.c:1293      PUSH16 RP0
.org 0x1B0F
    CALL 0x14AC ; blocktris.c:1294      CALL c_6B696C6C5F766F696365
.org 0x1B12
    ADJSP +2 ; blocktris.c:1295      ADJSP +2
.org 0x1B14
    LDI16 RP0,0x0003 ; blocktris.c:1296      LDI16 RP0,0x0003
.org 0x1B18
    LDI R1,0x00 ; blocktris.c:1297      LDI R1,0
.org 0x1B1B
    PUSH16 RP0 ; blocktris.c:1298      PUSH16 RP0
.org 0x1B1D
    LDXI R0,[RP3+0] ; blocktris.c:1299      LDXI R0,[RP3+0]
.org 0x1B20
    LDI R1,0x00 ; blocktris.c:1300      LDI R1,0
.org 0x1B23
    LDI16 RP1,0x0003 ; blocktris.c:1301      LDI16 RP1,0x0003
.org 0x1B27
    CMP16 RP0,RP1 ; blocktris.c:1302      CMP16 RP0,RP1
.org 0x1B29
    BEQ +3 ; blocktris.c:1303      BEQ +3
.org 0x1B2B
    JMP 0x1B35 ; blocktris.c:1304      JMP L_143
.org 0x1B2E
    LDI16 RP0,0x002B ; blocktris.c:1305      LDI16 RP0,0x002B
.org 0x1B32
    JMP 0x1B69 ; blocktris.c:1306      JMP L_144
.org 0x1B35
    LDXI R0,[RP3+0] ; blocktris.c:1308      LDXI R0,[RP3+0]
.org 0x1B38
    LDI R1,0x00 ; blocktris.c:1309      LDI R1,0
.org 0x1B3B
    LDI16 RP1,0x0002 ; blocktris.c:1310      LDI16 RP1,0x0002
.org 0x1B3F
    CMP16 RP0,RP1 ; blocktris.c:1311      CMP16 RP0,RP1
.org 0x1B41
    BEQ +3 ; blocktris.c:1312      BEQ +3
.org 0x1B43
    JMP 0x1B4D ; blocktris.c:1313      JMP L_145
.org 0x1B46
    LDI16 RP0,0x0019 ; blocktris.c:1314      LDI16 RP0,0x0019
.org 0x1B4A
    JMP 0x1B69 ; blocktris.c:1315      JMP L_146
.org 0x1B4D
    LDXI R0,[RP3+0] ; blocktris.c:1317      LDXI R0,[RP3+0]
.org 0x1B50
    LDI R1,0x00 ; blocktris.c:1318      LDI R1,0
.org 0x1B53
    LDI16 RP1,0x0001 ; blocktris.c:1319      LDI16 RP1,0x0001
.org 0x1B57
    CMP16 RP0,RP1 ; blocktris.c:1320      CMP16 RP0,RP1
.org 0x1B59
    BEQ +3 ; blocktris.c:1321      BEQ +3
.org 0x1B5B
    JMP 0x1B65 ; blocktris.c:1322      JMP L_147
.org 0x1B5E
    LDI16 RP0,0x0023 ; blocktris.c:1323      LDI16 RP0,0x0023
.org 0x1B62
    JMP 0x1B69 ; blocktris.c:1324      JMP L_148
.org 0x1B65
    LDI16 RP0,0x0012 ; blocktris.c:1326      LDI16 RP0,0x0012
.org 0x1B69
    LDI R1,0x00 ; blocktris.c:1330      LDI R1,0
.org 0x1B6C
    LDI R1,0x00 ; blocktris.c:1331      LDI R1,0
.org 0x1B6F
    PUSH16 RP0 ; blocktris.c:1332      PUSH16 RP0
.org 0x1B71
    CALL 0x14F2 ; blocktris.c:1333      CALL c_7468656D655F6E6F7465
.org 0x1B74
    ADJSP +4 ; blocktris.c:1334      ADJSP +4
.org 0x1B76
    LDI16 RP0,0x0000 ; blocktris.c:1336      LDI16 RP0,0
.org 0x1B7A
    LDI16 RP1,0x000A ; blocktris.c:1338      LDI16 RP1,10
.org 0x1B7E
    ADD16 RP3,RP1 ; blocktris.c:1339      ADD16 RP3,RP1
.org 0x1B80
    RET ; blocktris.c:1340      RET
.org 0x1B81
    LDI16 RP1,0x000A ; blocktris.c:1344      LDI16 RP1,10
.org 0x1B85
    SUB16 RP3,RP1 ; blocktris.c:1345      SUB16 RP3,RP1
.org 0x1B87
    LDI16 RP1,0xA000 ; blocktris.c:1346      LDI16 RP1,0xA000
.org 0x1B8B
    CMP16 RP3,RP1 ; blocktris.c:1347      CMP16 RP3,RP1
.org 0x1B8D
    BHS +3 ; blocktris.c:1348      BHS +3
.org 0x1B8F
    JMP 0x36E3 ; blocktris.c:1349      JMP __frame_fault
.org 0x1B92
    LD R0,[0x84FA] ; blocktris.c:1351      LD R0,[c_6678]
.org 0x1B96
    LDI R1,0x00 ; blocktris.c:1352      LDI R1,0
.org 0x1B99
    OR R0,R1 ; blocktris.c:1353      OR R0,R1
.org 0x1B9B
    BNE +3 ; blocktris.c:1354      BNE +3
.org 0x1B9D
    JMP 0x1C0E ; blocktris.c:1355      JMP L_152
.org 0x1BA0
    LD R0,[0x84FA] ; blocktris.c:1356      LD R0,[c_6678]
.org 0x1BA4
    LDI R1,0x00 ; blocktris.c:1357      LDI R1,0
.org 0x1BA7
    DEC16 RP0 ; blocktris.c:1358      DEC16 RP0
.org 0x1BA9
    LDI R1,0x00 ; blocktris.c:1359      LDI R1,0
.org 0x1BAC
    ST [0x84FA],R0 ; blocktris.c:1360      ST [c_6678+0],R0
.org 0x1BB0
    LD R0,[0x84FA] ; blocktris.c:1361      LD R0,[c_6678]
.org 0x1BB4
    LDI R1,0x00 ; blocktris.c:1362      LDI R1,0
.org 0x1BB7
    OR R0,R1 ; blocktris.c:1363      OR R0,R1
.org 0x1BB9
    LDI16 RP0,0x0000 ; blocktris.c:1364      LDI16 RP0,0
.org 0x1BBD
    BNE +2 ; blocktris.c:1365      BNE +2
.org 0x1BBF
    INC16 RP0 ; blocktris.c:1366      INC16 RP0
.org 0x1BC1
    OR R0,R1 ; blocktris.c:1367      OR R0,R1
.org 0x1BC3
    BNE +3 ; blocktris.c:1368      BNE +3
.org 0x1BC5
    JMP 0x1BD9 ; blocktris.c:1369      JMP L_155
.org 0x1BC8
    LDI16 RP0,0x0003 ; blocktris.c:1370      LDI16 RP0,0x0003
.org 0x1BCC
    LDI R1,0x00 ; blocktris.c:1371      LDI R1,0
.org 0x1BCF
    PUSH16 RP0 ; blocktris.c:1372      PUSH16 RP0
.org 0x1BD1
    CALL 0x14AC ; blocktris.c:1373      CALL c_6B696C6C5F766F696365
.org 0x1BD4
    ADJSP +2 ; blocktris.c:1374      ADJSP +2
.org 0x1BD6
    JMP 0x1C0E ; blocktris.c:1375      JMP L_156
.org 0x1BD9
    LD R0,[0x84FB] ; blocktris.c:1377      LD R0,[c_66785F6B696E64]
.org 0x1BDD
    LDI R1,0x00 ; blocktris.c:1378      LDI R1,0
.org 0x1BE0
    LDI16 RP1,0x0003 ; blocktris.c:1379      LDI16 RP1,0x0003
.org 0x1BE4
    CMP16 RP0,RP1 ; blocktris.c:1380      CMP16 RP0,RP1
.org 0x1BE6
    BEQ +3 ; blocktris.c:1381      BEQ +3
.org 0x1BE8
    JMP 0x1C0E ; blocktris.c:1382      JMP L_157
.org 0x1BEB
    LDI16 RP0,0x0003 ; blocktris.c:1383      LDI16 RP0,0x0003
.org 0x1BEF
    LDI R1,0x00 ; blocktris.c:1384      LDI R1,0
.org 0x1BF2
    PUSH16 RP0 ; blocktris.c:1385      PUSH16 RP0
.org 0x1BF4
    LDI16 RP0,0x002B ; blocktris.c:1386      LDI16 RP0,0x002B
.org 0x1BF8
    LD R2,[0x84FA] ; blocktris.c:1387      LD R2,[c_6678]
.org 0x1BFC
    LDI R3,0x00 ; blocktris.c:1388      LDI R3,0
.org 0x1BFF
    SUB16 RP0,RP1 ; blocktris.c:1389      SUB16 RP0,RP1
.org 0x1C01
    LDI R1,0x00 ; blocktris.c:1390      LDI R1,0
.org 0x1C04
    LDI R1,0x00 ; blocktris.c:1391      LDI R1,0
.org 0x1C07
    PUSH16 RP0 ; blocktris.c:1392      PUSH16 RP0
.org 0x1C09
    CALL 0x14F2 ; blocktris.c:1393      CALL c_7468656D655F6E6F7465
.org 0x1C0C
    ADJSP +4 ; blocktris.c:1394      ADJSP +4
.org 0x1C0E
    LD R0,[0x84F5] ; blocktris.c:1399      LD R0,[c_7374617465]
.org 0x1C12
    LDI R1,0x00 ; blocktris.c:1400      LDI R1,0
.org 0x1C15
    LDI16 RP1,0x0002 ; blocktris.c:1401      LDI16 RP1,0x0002
.org 0x1C19
    CMP16 RP0,RP1 ; blocktris.c:1402      CMP16 RP0,RP1
.org 0x1C1B
    BNE +3 ; blocktris.c:1403      BNE +3
.org 0x1C1D
    JMP 0x1C44 ; blocktris.c:1404      JMP L_161
.org 0x1C20
    LD R0,[0x84F5] ; blocktris.c:1405      LD R0,[c_7374617465]
.org 0x1C24
    LDI R1,0x00 ; blocktris.c:1406      LDI R1,0
.org 0x1C27
    LDI16 RP1,0x0003 ; blocktris.c:1407      LDI16 RP1,0x0003
.org 0x1C2B
    CMP16 RP0,RP1 ; blocktris.c:1408      CMP16 RP0,RP1
.org 0x1C2D
    LDI16 RP0,0x0001 ; blocktris.c:1409      LDI16 RP0,1
.org 0x1C31
    BEQ +4 ; blocktris.c:1410      BEQ +4
.org 0x1C33
    LDI16 RP0,0x0000 ; blocktris.c:1411      LDI16 RP0,0
.org 0x1C37
    OR R0,R1 ; blocktris.c:1412      OR R0,R1
.org 0x1C39
    LDI16 RP0,0x0000 ; blocktris.c:1413      LDI16 RP0,0
.org 0x1C3D
    BEQ +2 ; blocktris.c:1414      BEQ +2
.org 0x1C3F
    INC16 RP0 ; blocktris.c:1415      INC16 RP0
.org 0x1C41
    JMP 0x1C48 ; blocktris.c:1416      JMP L_162
.org 0x1C44
    LDI16 RP0,0x0001 ; blocktris.c:1418      LDI16 RP0,1
.org 0x1C48
    OR R0,R1 ; blocktris.c:1420      OR R0,R1
.org 0x1C4A
    BNE +3 ; blocktris.c:1421      BNE +3
.org 0x1C4C
    JMP 0x1C56 ; blocktris.c:1422      JMP L_159
.org 0x1C4F
    LDI16 RP0,0x0000 ; blocktris.c:1423      LDI16 RP0,0
.org 0x1C53
    JMP 0x1D14 ; blocktris.c:1424      JMP L_149
.org 0x1C56
    LD R0,[0x84FD] ; blocktris.c:1426      LD R0,[c_6D636C6F636B]
.org 0x1C5A
    LDI R1,0x00 ; blocktris.c:1427      LDI R1,0
.org 0x1C5D
    OR R0,R1 ; blocktris.c:1428      OR R0,R1
.org 0x1C5F
    BNE +3 ; blocktris.c:1429      BNE +3
.org 0x1C61
    JMP 0x1C7B ; blocktris.c:1430      JMP L_163
.org 0x1C64
    LD R0,[0x84FD] ; blocktris.c:1431      LD R0,[c_6D636C6F636B]
.org 0x1C68
    LDI R1,0x00 ; blocktris.c:1432      LDI R1,0
.org 0x1C6B
    DEC16 RP0 ; blocktris.c:1433      DEC16 RP0
.org 0x1C6D
    LDI R1,0x00 ; blocktris.c:1434      LDI R1,0
.org 0x1C70
    ST [0x84FD],R0 ; blocktris.c:1435      ST [c_6D636C6F636B+0],R0
.org 0x1C74
    LDI16 RP0,0x0000 ; blocktris.c:1436      LDI16 RP0,0
.org 0x1C78
    JMP 0x1D14 ; blocktris.c:1437      JMP L_149
.org 0x1C7B
    LDI16 RP0,0x0006 ; blocktris.c:1440      LDI16 RP0,0x0006
.org 0x1C7F
    LDI R1,0x00 ; blocktris.c:1441      LDI R1,0
.org 0x1C82
    ST [0x84FD],R0 ; blocktris.c:1442      ST [c_6D636C6F636B+0],R0
.org 0x1C86
    LDI16 RP0,0x0000 ; blocktris.c:1443      LDI16 RP0,0x0000
.org 0x1C8A
    LDI R1,0x00 ; blocktris.c:1444      LDI R1,0
.org 0x1C8D
    PUSH16 RP0 ; blocktris.c:1445      PUSH16 RP0
.org 0x1C8F
    LDI16 RP0,0x81DA ; blocktris.c:1446      LDI16 RP0,c_6C656164
.org 0x1C93
    LD R2,[0x84FC] ; blocktris.c:1447      LD R2,[c_73746570]
.org 0x1C97
    LDI R3,0x00 ; blocktris.c:1448      LDI R3,0
.org 0x1C9A
    ADD16 RP0,RP1 ; blocktris.c:1449      ADD16 RP0,RP1
.org 0x1C9C
    LDX R0,[RP0] ; blocktris.c:1450      LDX R0,[RP0]
.org 0x1C9E
    LDI R1,0x00 ; blocktris.c:1451      LDI R1,0
.org 0x1CA1
    LDI R1,0x00 ; blocktris.c:1452      LDI R1,0
.org 0x1CA4
    PUSH16 RP0 ; blocktris.c:1453      PUSH16 RP0
.org 0x1CA6
    CALL 0x14F2 ; blocktris.c:1454      CALL c_7468656D655F6E6F7465
.org 0x1CA9
    ADJSP +4 ; blocktris.c:1455      ADJSP +4
.org 0x1CAB
    LDI16 RP0,0x0001 ; blocktris.c:1456      LDI16 RP0,0x0001
.org 0x1CAF
    LDI R1,0x00 ; blocktris.c:1457      LDI R1,0
.org 0x1CB2
    PUSH16 RP0 ; blocktris.c:1458      PUSH16 RP0
.org 0x1CB4
    LDI16 RP0,0x825A ; blocktris.c:1459      LDI16 RP0,c_62617373
.org 0x1CB8
    LD R2,[0x84FC] ; blocktris.c:1460      LD R2,[c_73746570]
.org 0x1CBC
    LDI R3,0x00 ; blocktris.c:1461      LDI R3,0
.org 0x1CBF
    ADD16 RP0,RP1 ; blocktris.c:1462      ADD16 RP0,RP1
.org 0x1CC1
    LDX R0,[RP0] ; blocktris.c:1463      LDX R0,[RP0]
.org 0x1CC3
    LDI R1,0x00 ; blocktris.c:1464      LDI R1,0
.org 0x1CC6
    LDI R1,0x00 ; blocktris.c:1465      LDI R1,0
.org 0x1CC9
    PUSH16 RP0 ; blocktris.c:1466      PUSH16 RP0
.org 0x1CCB
    CALL 0x14F2 ; blocktris.c:1467      CALL c_7468656D655F6E6F7465
.org 0x1CCE
    ADJSP +4 ; blocktris.c:1468      ADJSP +4
.org 0x1CD0
    LDI16 RP0,0x0002 ; blocktris.c:1469      LDI16 RP0,0x0002
.org 0x1CD4
    LDI R1,0x00 ; blocktris.c:1470      LDI R1,0
.org 0x1CD7
    PUSH16 RP0 ; blocktris.c:1471      PUSH16 RP0
.org 0x1CD9
    LDI16 RP0,0x82DA ; blocktris.c:1472      LDI16 RP0,c_617270
.org 0x1CDD
    LD R2,[0x84FC] ; blocktris.c:1473      LD R2,[c_73746570]
.org 0x1CE1
    LDI R3,0x00 ; blocktris.c:1474      LDI R3,0
.org 0x1CE4
    ADD16 RP0,RP1 ; blocktris.c:1475      ADD16 RP0,RP1
.org 0x1CE6
    LDX R0,[RP0] ; blocktris.c:1476      LDX R0,[RP0]
.org 0x1CE8
    LDI R1,0x00 ; blocktris.c:1477      LDI R1,0
.org 0x1CEB
    LDI R1,0x00 ; blocktris.c:1478      LDI R1,0
.org 0x1CEE
    PUSH16 RP0 ; blocktris.c:1479      PUSH16 RP0
.org 0x1CF0
    CALL 0x14F2 ; blocktris.c:1480      CALL c_7468656D655F6E6F7465
.org 0x1CF3
    ADJSP +4 ; blocktris.c:1481      ADJSP +4
.org 0x1CF5
    LD R0,[0x84FC] ; blocktris.c:1482      LD R0,[c_73746570]
.org 0x1CF9
    LDI R1,0x00 ; blocktris.c:1483      LDI R1,0
.org 0x1CFC
    INC16 RP0 ; blocktris.c:1484      INC16 RP0
.org 0x1CFE
    LDI16 RP1,0x007F ; blocktris.c:1485      LDI16 RP1,0x007F
.org 0x1D02
    AND R0,R2 ; blocktris.c:1486      AND R0,R2
.org 0x1D04
    AND R1,R3 ; blocktris.c:1487      AND R1,R3
.org 0x1D06
    LDI R1,0x00 ; blocktris.c:1488      LDI R1,0
.org 0x1D09
    LDI R1,0x00 ; blocktris.c:1489      LDI R1,0
.org 0x1D0C
    ST [0x84FC],R0 ; blocktris.c:1490      ST [c_73746570+0],R0
.org 0x1D10
    LDI16 RP0,0x0000 ; blocktris.c:1492      LDI16 RP0,0
.org 0x1D14
    LDI16 RP1,0x000A ; blocktris.c:1494      LDI16 RP1,10
.org 0x1D18
    ADD16 RP3,RP1 ; blocktris.c:1495      ADD16 RP3,RP1
.org 0x1D1A
    RET ; blocktris.c:1496      RET
.org 0x1D1B
    LDI16 RP1,0x0008 ; blocktris.c:1500      LDI16 RP1,8
.org 0x1D1F
    SUB16 RP3,RP1 ; blocktris.c:1501      SUB16 RP3,RP1
.org 0x1D21
    LDI16 RP1,0xA000 ; blocktris.c:1502      LDI16 RP1,0xA000
.org 0x1D25
    CMP16 RP3,RP1 ; blocktris.c:1503      CMP16 RP3,RP1
.org 0x1D27
    BHS +3 ; blocktris.c:1504      BHS +3
.org 0x1D29
    JMP 0x36E3 ; blocktris.c:1505      JMP __frame_fault
.org 0x1D2C
    LD R0,[0x84FE] ; blocktris.c:1507      LD R0,[c_73656564]
.org 0x1D30
    LDI R1,0x00 ; blocktris.c:1508      LDI R1,0
.org 0x1D33
    SAR R1 ; blocktris.c:1509      SAR R1
.org 0x1D35
    RCR R0 ; blocktris.c:1510      RCR R0
.org 0x1D37
    PUSH16 RP0 ; blocktris.c:1511      PUSH16 RP0
.org 0x1D39
    LD R0,[0x84FE] ; blocktris.c:1512      LD R0,[c_73656564]
.org 0x1D3D
    LDI R1,0x00 ; blocktris.c:1513      LDI R1,0
.org 0x1D40
    LDI16 RP1,0x0001 ; blocktris.c:1514      LDI16 RP1,0x0001
.org 0x1D44
    AND R0,R2 ; blocktris.c:1515      AND R0,R2
.org 0x1D46
    AND R1,R3 ; blocktris.c:1516      AND R1,R3
.org 0x1D48
    OR R0,R1 ; blocktris.c:1517      OR R0,R1
.org 0x1D4A
    BNE +3 ; blocktris.c:1518      BNE +3
.org 0x1D4C
    JMP 0x1D56 ; blocktris.c:1519      JMP L_169
.org 0x1D4F
    LDI16 RP0,0x00B8 ; blocktris.c:1520      LDI16 RP0,0x00B8
.org 0x1D53
    JMP 0x1D5A ; blocktris.c:1521      JMP L_170
.org 0x1D56
    LDI16 RP0,0x0000 ; blocktris.c:1523      LDI16 RP0,0x0000
.org 0x1D5A
    MOV16 RP1,RP0 ; blocktris.c:1525      MOV16 RP1,RP0
.org 0x1D5C
    POP16 RP0 ; blocktris.c:1526      POP16 RP0
.org 0x1D5E
    XOR R0,R2 ; blocktris.c:1527      XOR R0,R2
.org 0x1D60
    XOR R1,R3 ; blocktris.c:1528      XOR R1,R3
.org 0x1D62
    LDI R1,0x00 ; blocktris.c:1529      LDI R1,0
.org 0x1D65
    LDI R1,0x00 ; blocktris.c:1530      LDI R1,0
.org 0x1D68
    ST [0x84FE],R0 ; blocktris.c:1531      ST [c_73656564+0],R0
.org 0x1D6C
    LD R0,[0x84FE] ; blocktris.c:1532      LD R0,[c_73656564]
.org 0x1D70
    LDI R1,0x00 ; blocktris.c:1533      LDI R1,0
.org 0x1D73
    LDI R1,0x00 ; blocktris.c:1534      LDI R1,0
.org 0x1D76
    JMP 0x1D7D ; blocktris.c:1535      JMP L_166
.org 0x1D79
    LDI16 RP0,0x0000 ; blocktris.c:1537      LDI16 RP0,0
.org 0x1D7D
    LDI16 RP1,0x0008 ; blocktris.c:1539      LDI16 RP1,8
.org 0x1D81
    ADD16 RP3,RP1 ; blocktris.c:1540      ADD16 RP3,RP1
.org 0x1D83
    RET ; blocktris.c:1541      RET
.org 0x1D84
    LDI16 RP1,0x0008 ; blocktris.c:1545      LDI16 RP1,8
.org 0x1D88
    SUB16 RP3,RP1 ; blocktris.c:1546      SUB16 RP3,RP1
.org 0x1D8A
    LDI16 RP1,0xA000 ; blocktris.c:1547      LDI16 RP1,0xA000
.org 0x1D8E
    CMP16 RP3,RP1 ; blocktris.c:1548      CMP16 RP3,RP1
.org 0x1D90
    BHS +3 ; blocktris.c:1549      BHS +3
.org 0x1D92
    JMP 0x36E3 ; blocktris.c:1550      JMP __frame_fault
.org 0x1D95
    LD R0,[0x84F4] ; blocktris.c:1555      LD R0,[c_6261675F706F73]
.org 0x1D99
    LDI R1,0x00 ; blocktris.c:1556      LDI R1,0
.org 0x1D9C
    LDI16 RP1,0x0007 ; blocktris.c:1557      LDI16 RP1,0x0007
.org 0x1DA0
    CMP16 RP0,RP1 ; blocktris.c:1558      CMP16 RP0,RP1
.org 0x1DA2
    BGE +3 ; blocktris.c:1559      BGE +3
.org 0x1DA4
    JMP 0x1E9C ; blocktris.c:1560      JMP L_177
.org 0x1DA7
    LDI16 RP0,0x0000 ; blocktris.c:1561      LDI16 RP0,0x0000
.org 0x1DAB
    LDI R1,0x00 ; blocktris.c:1562      LDI R1,0
.org 0x1DAE
    STXI [RP3+0],R0 ; blocktris.c:1563      STXI [RP3+0],R0
.org 0x1DB1
    LDXI R0,[RP3+0] ; blocktris.c:1565      LDXI R0,[RP3+0]
.org 0x1DB4
    LDI R1,0x00 ; blocktris.c:1566      LDI R1,0
.org 0x1DB7
    LDI16 RP1,0x0007 ; blocktris.c:1567      LDI16 RP1,0x0007
.org 0x1DBB
    CMP16 RP0,RP1 ; blocktris.c:1568      CMP16 RP0,RP1
.org 0x1DBD
    BLT +3 ; blocktris.c:1569      BLT +3
.org 0x1DBF
    JMP 0x1DEE ; blocktris.c:1570      JMP L_183
.org 0x1DC2
    LDI16 RP0,0x84EA ; blocktris.c:1571      LDI16 RP0,c_626167
.org 0x1DC6
    LDXI R2,[RP3+0] ; blocktris.c:1572      LDXI R2,[RP3+0]
.org 0x1DC9
    LDI R3,0x00 ; blocktris.c:1573      LDI R3,0
.org 0x1DCC
    ADD16 RP0,RP1 ; blocktris.c:1574      ADD16 RP0,RP1
.org 0x1DCE
    PUSH16 RP0 ; blocktris.c:1575      PUSH16 RP0
.org 0x1DD0
    LDXI R0,[RP3+0] ; blocktris.c:1576      LDXI R0,[RP3+0]
.org 0x1DD3
    LDI R1,0x00 ; blocktris.c:1577      LDI R1,0
.org 0x1DD6
    LDI R1,0x00 ; blocktris.c:1578      LDI R1,0
.org 0x1DD9
    POP16 RP1 ; blocktris.c:1579      POP16 RP1
.org 0x1DDB
    STX [RP1],R0 ; blocktris.c:1580      STX [RP1],R0
.org 0x1DDD
    LDXI R0,[RP3+0] ; blocktris.c:1582      LDXI R0,[RP3+0]
.org 0x1DE0
    LDI R1,0x00 ; blocktris.c:1583      LDI R1,0
.org 0x1DE3
    INC16 RP0 ; blocktris.c:1584      INC16 RP0
.org 0x1DE5
    LDI R1,0x00 ; blocktris.c:1585      LDI R1,0
.org 0x1DE8
    STXI [RP3+0],R0 ; blocktris.c:1586      STXI [RP3+0],R0
.org 0x1DEB
    JMP 0x1DB1 ; blocktris.c:1587      JMP L_181
.org 0x1DEE
    LDI16 RP0,0x0006 ; blocktris.c:1590      LDI16 RP0,0x0006
.org 0x1DF2
    LDI R1,0x00 ; blocktris.c:1591      LDI R1,0
.org 0x1DF5
    STXI [RP3+0],R0 ; blocktris.c:1592      STXI [RP3+0],R0
.org 0x1DF8
    LDXI R0,[RP3+0] ; blocktris.c:1594      LDXI R0,[RP3+0]
.org 0x1DFB
    LDI R1,0x00 ; blocktris.c:1595      LDI R1,0
.org 0x1DFE
    LDI16 RP1,0x0000 ; blocktris.c:1596      LDI16 RP1,0x0000
.org 0x1E02
    CMP16 RP0,RP1 ; blocktris.c:1597      CMP16 RP0,RP1
.org 0x1E04
    BGT +3 ; blocktris.c:1598      BGT +3
.org 0x1E06
    JMP 0x1E91 ; blocktris.c:1599      JMP L_187
.org 0x1E09
    CALL 0x1D1B ; blocktris.c:1600      CALL c_72616E646F6D5F62797465
.org 0x1E0C
    PUSH16 RP0 ; blocktris.c:1601      PUSH16 RP0
.org 0x1E0E
    LDXI R0,[RP3+0] ; blocktris.c:1602      LDXI R0,[RP3+0]
.org 0x1E11
    LDI R1,0x00 ; blocktris.c:1603      LDI R1,0
.org 0x1E14
    INC16 RP0 ; blocktris.c:1604      INC16 RP0
.org 0x1E16
    MOV16 RP1,RP0 ; blocktris.c:1605      MOV16 RP1,RP0
.org 0x1E18
    POP16 RP0 ; blocktris.c:1606      POP16 RP0
.org 0x1E1A
    CALL 0x36FF ; blocktris.c:1607      CALL __sdiv
.org 0x1E1D
    MOV16 RP0,RP2 ; blocktris.c:1608      MOV16 RP0,RP2
.org 0x1E1F
    LDI R1,0x00 ; blocktris.c:1609      LDI R1,0
.org 0x1E22
    LDI R1,0x00 ; blocktris.c:1610      LDI R1,0
.org 0x1E25
    STXI [RP3+1],R0 ; blocktris.c:1611      STXI [RP3+1],R0
.org 0x1E28
    LDI16 RP0,0x84EA ; blocktris.c:1612      LDI16 RP0,c_626167
.org 0x1E2C
    LDXI R2,[RP3+0] ; blocktris.c:1613      LDXI R2,[RP3+0]
.org 0x1E2F
    LDI R3,0x00 ; blocktris.c:1614      LDI R3,0
.org 0x1E32
    ADD16 RP0,RP1 ; blocktris.c:1615      ADD16 RP0,RP1
.org 0x1E34
    LDX R0,[RP0] ; blocktris.c:1616      LDX R0,[RP0]
.org 0x1E36
    LDI R1,0x00 ; blocktris.c:1617      LDI R1,0
.org 0x1E39
    LDI R1,0x00 ; blocktris.c:1618      LDI R1,0
.org 0x1E3C
    STXI [RP3+2],R0 ; blocktris.c:1619      STXI [RP3+2],R0
.org 0x1E3F
    LDI16 RP0,0x84EA ; blocktris.c:1620      LDI16 RP0,c_626167
.org 0x1E43
    LDXI R2,[RP3+0] ; blocktris.c:1621      LDXI R2,[RP3+0]
.org 0x1E46
    LDI R3,0x00 ; blocktris.c:1622      LDI R3,0
.org 0x1E49
    ADD16 RP0,RP1 ; blocktris.c:1623      ADD16 RP0,RP1
.org 0x1E4B
    PUSH16 RP0 ; blocktris.c:1624      PUSH16 RP0
.org 0x1E4D
    LDI16 RP0,0x84EA ; blocktris.c:1625      LDI16 RP0,c_626167
.org 0x1E51
    LDXI R2,[RP3+1] ; blocktris.c:1626      LDXI R2,[RP3+1]
.org 0x1E54
    LDI R3,0x00 ; blocktris.c:1627      LDI R3,0
.org 0x1E57
    ADD16 RP0,RP1 ; blocktris.c:1628      ADD16 RP0,RP1
.org 0x1E59
    LDX R0,[RP0] ; blocktris.c:1629      LDX R0,[RP0]
.org 0x1E5B
    LDI R1,0x00 ; blocktris.c:1630      LDI R1,0
.org 0x1E5E
    LDI R1,0x00 ; blocktris.c:1631      LDI R1,0
.org 0x1E61
    POP16 RP1 ; blocktris.c:1632      POP16 RP1
.org 0x1E63
    STX [RP1],R0 ; blocktris.c:1633      STX [RP1],R0
.org 0x1E65
    LDI16 RP0,0x84EA ; blocktris.c:1634      LDI16 RP0,c_626167
.org 0x1E69
    LDXI R2,[RP3+1] ; blocktris.c:1635      LDXI R2,[RP3+1]
.org 0x1E6C
    LDI R3,0x00 ; blocktris.c:1636      LDI R3,0
.org 0x1E6F
    ADD16 RP0,RP1 ; blocktris.c:1637      ADD16 RP0,RP1
.org 0x1E71
    PUSH16 RP0 ; blocktris.c:1638      PUSH16 RP0
.org 0x1E73
    LDXI R0,[RP3+2] ; blocktris.c:1639      LDXI R0,[RP3+2]
.org 0x1E76
    LDI R1,0x00 ; blocktris.c:1640      LDI R1,0
.org 0x1E79
    LDI R1,0x00 ; blocktris.c:1641      LDI R1,0
.org 0x1E7C
    POP16 RP1 ; blocktris.c:1642      POP16 RP1
.org 0x1E7E
    STX [RP1],R0 ; blocktris.c:1643      STX [RP1],R0
.org 0x1E80
    LDXI R0,[RP3+0] ; blocktris.c:1646      LDXI R0,[RP3+0]
.org 0x1E83
    LDI R1,0x00 ; blocktris.c:1647      LDI R1,0
.org 0x1E86
    DEC16 RP0 ; blocktris.c:1648      DEC16 RP0
.org 0x1E88
    LDI R1,0x00 ; blocktris.c:1649      LDI R1,0
.org 0x1E8B
    STXI [RP3+0],R0 ; blocktris.c:1650      STXI [RP3+0],R0
.org 0x1E8E
    JMP 0x1DF8 ; blocktris.c:1651      JMP L_185
.org 0x1E91
    LDI16 RP0,0x0000 ; blocktris.c:1654      LDI16 RP0,0x0000
.org 0x1E95
    LDI R1,0x00 ; blocktris.c:1655      LDI R1,0
.org 0x1E98
    ST [0x84F4],R0 ; blocktris.c:1656      ST [c_6261675F706F73+0],R0
.org 0x1E9C
    LDI16 RP0,0x84EA ; blocktris.c:1659      LDI16 RP0,c_626167
.org 0x1EA0
    PUSH16 RP0 ; blocktris.c:1660      PUSH16 RP0
.org 0x1EA2
    LD R0,[0x84F4] ; blocktris.c:1661      LD R0,[c_6261675F706F73]
.org 0x1EA6
    LDI R1,0x00 ; blocktris.c:1662      LDI R1,0
.org 0x1EA9
    MOV16 RP2,RP0 ; blocktris.c:1663      MOV16 RP2,RP0
.org 0x1EAB
    INC16 RP0 ; blocktris.c:1664      INC16 RP0
.org 0x1EAD
    LDI R1,0x00 ; blocktris.c:1665      LDI R1,0
.org 0x1EB0
    ST [0x84F4],R0 ; blocktris.c:1666      ST [c_6261675F706F73+0],R0
.org 0x1EB4
    MOV16 RP0,RP2 ; blocktris.c:1667      MOV16 RP0,RP2
.org 0x1EB6
    MOV16 RP1,RP0 ; blocktris.c:1668      MOV16 RP1,RP0
.org 0x1EB8
    POP16 RP0 ; blocktris.c:1669      POP16 RP0
.org 0x1EBA
    ADD16 RP0,RP1 ; blocktris.c:1670      ADD16 RP0,RP1
.org 0x1EBC
    LDX R0,[RP0] ; blocktris.c:1671      LDX R0,[RP0]
.org 0x1EBE
    LDI R1,0x00 ; blocktris.c:1672      LDI R1,0
.org 0x1EC1
    LDI R1,0x00 ; blocktris.c:1673      LDI R1,0
.org 0x1EC4
    JMP 0x1ECB ; blocktris.c:1674      JMP L_171
.org 0x1EC7
    LDI16 RP0,0x0000 ; blocktris.c:1676      LDI16 RP0,0
.org 0x1ECB
    LDI16 RP1,0x0008 ; blocktris.c:1678      LDI16 RP1,8
.org 0x1ECF
    ADD16 RP3,RP1 ; blocktris.c:1679      ADD16 RP3,RP1
.org 0x1ED1
    RET ; blocktris.c:1680      RET
.org 0x1ED2
    LDI16 RP1,0x0008 ; blocktris.c:1684      LDI16 RP1,8
.org 0x1ED6
    SUB16 RP3,RP1 ; blocktris.c:1685      SUB16 RP3,RP1
.org 0x1ED8
    LDI16 RP1,0xA000 ; blocktris.c:1686      LDI16 RP1,0xA000
.org 0x1EDC
    CMP16 RP3,RP1 ; blocktris.c:1687      CMP16 RP3,RP1
.org 0x1EDE
    BHS +3 ; blocktris.c:1688      BHS +3
.org 0x1EE0
    JMP 0x36E3 ; blocktris.c:1689      JMP __frame_fault
.org 0x1EE3
    LDS16 RP0,[SP+8] ; blocktris.c:1690      LDS16 RP0,[SP+8]
.org 0x1EE6
    STXI [RP3+0],R0 ; blocktris.c:1691      STXI [RP3+0],R0
.org 0x1EE9
    LDS16 RP0,[SP+6] ; blocktris.c:1692      LDS16 RP0,[SP+6]
.org 0x1EEC
    STXI [RP3+1],R0 ; blocktris.c:1693      STXI [RP3+1],R0
.org 0x1EEF
    LDS16 RP0,[SP+4] ; blocktris.c:1694      LDS16 RP0,[SP+4]
.org 0x1EF2
    STXI [RP3+2],R0 ; blocktris.c:1695      STXI [RP3+2],R0
.org 0x1EF5
    LDS16 RP0,[SP+2] ; blocktris.c:1696      LDS16 RP0,[SP+2]
.org 0x1EF8
    STXI [RP3+3],R0 ; blocktris.c:1697      STXI [RP3+3],R0
.org 0x1EFB
    LDI16 RP0,0x8010 ; blocktris.c:1699      LDI16 RP0,c_736861706573
.org 0x1EFF
    PUSH16 RP0 ; blocktris.c:1700      PUSH16 RP0
.org 0x1F01
    LDXI R0,[RP3+0] ; blocktris.c:1701      LDXI R0,[RP3+0]
.org 0x1F04
    LDI R1,0x00 ; blocktris.c:1702      LDI R1,0
.org 0x1F07
    ADD16 RP0,RP0 ; blocktris.c:1703      ADD16 RP0,RP0
.org 0x1F09
    ADD16 RP0,RP0 ; blocktris.c:1704      ADD16 RP0,RP0
.org 0x1F0B
    LDXI R2,[RP3+1] ; blocktris.c:1705      LDXI R2,[RP3+1]
.org 0x1F0E
    LDI R3,0x00 ; blocktris.c:1706      LDI R3,0
.org 0x1F11
    ADD16 RP0,RP1 ; blocktris.c:1707      ADD16 RP0,RP1
.org 0x1F13
    MOV16 RP1,RP0 ; blocktris.c:1708      MOV16 RP1,RP0
.org 0x1F15
    POP16 RP0 ; blocktris.c:1709      POP16 RP0
.org 0x1F17
    ADD16 RP1,RP1 ; blocktris.c:1710      ADD16 RP1,RP1
.org 0x1F19
    ADD16 RP0,RP1 ; blocktris.c:1711      ADD16 RP0,RP1
.org 0x1F1B
    LDX16 RP0,[RP0] ; blocktris.c:1712      LDX16 RP0,[RP0]
.org 0x1F1D
    PUSH16 RP0 ; blocktris.c:1713      PUSH16 RP0
.org 0x1F1F
    LDXI R0,[RP3+3] ; blocktris.c:1714      LDXI R0,[RP3+3]
.org 0x1F22
    LDI R1,0x00 ; blocktris.c:1715      LDI R1,0
.org 0x1F25
    ADD16 RP0,RP0 ; blocktris.c:1716      ADD16 RP0,RP0
.org 0x1F27
    ADD16 RP0,RP0 ; blocktris.c:1717      ADD16 RP0,RP0
.org 0x1F29
    LDXI R2,[RP3+2] ; blocktris.c:1718      LDXI R2,[RP3+2]
.org 0x1F2C
    LDI R3,0x00 ; blocktris.c:1719      LDI R3,0
.org 0x1F2F
    ADD16 RP0,RP1 ; blocktris.c:1720      ADD16 RP0,RP1
.org 0x1F31
    MOV16 RP1,RP0 ; blocktris.c:1721      MOV16 RP1,RP0
.org 0x1F33
    POP16 RP0 ; blocktris.c:1722      POP16 RP0
.org 0x1F35
    ANDI R2,0x0F ; blocktris.c:1723      ANDI R2,15
.org 0x1F38
    BEQ +8 ; blocktris.c:1724      BEQ L_193
.org 0x1F3A
    SHR R1 ; blocktris.c:1726      SHR R1
.org 0x1F3C
    RCR R0 ; blocktris.c:1727      RCR R0
.org 0x1F3E
    DEC R2 ; blocktris.c:1728      DEC R2
.org 0x1F40
    BNE -8 ; blocktris.c:1729      BNE L_192
.org 0x1F42
    LDI16 RP1,0x0001 ; blocktris.c:1731      LDI16 RP1,0x0001
.org 0x1F46
    AND R0,R2 ; blocktris.c:1732      AND R0,R2
.org 0x1F48
    AND R1,R3 ; blocktris.c:1733      AND R1,R3
.org 0x1F4A
    LDI R1,0x00 ; blocktris.c:1734      LDI R1,0
.org 0x1F4D
    LDI R1,0x00 ; blocktris.c:1735      LDI R1,0
.org 0x1F50
    JMP 0x1F57 ; blocktris.c:1736      JMP L_189
.org 0x1F53
    LDI16 RP0,0x0000 ; blocktris.c:1738      LDI16 RP0,0
.org 0x1F57
    LDI16 RP1,0x0008 ; blocktris.c:1740      LDI16 RP1,8
.org 0x1F5B
    ADD16 RP3,RP1 ; blocktris.c:1741      ADD16 RP3,RP1
.org 0x1F5D
    RET ; blocktris.c:1742      RET
.org 0x1F5E
    LDI16 RP1,0x000E ; blocktris.c:1746      LDI16 RP1,14
.org 0x1F62
    SUB16 RP3,RP1 ; blocktris.c:1747      SUB16 RP3,RP1
.org 0x1F64
    LDI16 RP1,0xA000 ; blocktris.c:1748      LDI16 RP1,0xA000
.org 0x1F68
    CMP16 RP3,RP1 ; blocktris.c:1749      CMP16 RP3,RP1
.org 0x1F6A
    BHS +3 ; blocktris.c:1750      BHS +3
.org 0x1F6C
    JMP 0x36E3 ; blocktris.c:1751      JMP __frame_fault
.org 0x1F6F
    LDS16 RP0,[SP+6] ; blocktris.c:1752      LDS16 RP0,[SP+6]
.org 0x1F72
    STXI16 [RP3+0],RP0 ; blocktris.c:1753      STXI16 [RP3+0],RP0
.org 0x1F75
    LDS16 RP0,[SP+4] ; blocktris.c:1754      LDS16 RP0,[SP+4]
.org 0x1F78
    STXI16 [RP3+2],RP0 ; blocktris.c:1755      STXI16 [RP3+2],RP0
.org 0x1F7B
    LDS16 RP0,[SP+2] ; blocktris.c:1756      LDS16 RP0,[SP+2]
.org 0x1F7E
    STXI [RP3+4],R0 ; blocktris.c:1757      STXI [RP3+4],R0
.org 0x1F81
    LDI16 RP0,0x0000 ; blocktris.c:1763      LDI16 RP0,0x0000
.org 0x1F85
    LDI R1,0x00 ; blocktris.c:1764      LDI R1,0
.org 0x1F88
    STXI [RP3+6],R0 ; blocktris.c:1765      STXI [RP3+6],R0
.org 0x1F8B
    LDXI R0,[RP3+6] ; blocktris.c:1767      LDXI R0,[RP3+6]
.org 0x1F8E
    LDI R1,0x00 ; blocktris.c:1768      LDI R1,0
.org 0x1F91
    LDI16 RP1,0x0004 ; blocktris.c:1769      LDI16 RP1,0x0004
.org 0x1F95
    CMP16 RP0,RP1 ; blocktris.c:1770      CMP16 RP0,RP1
.org 0x1F97
    BLT +3 ; blocktris.c:1771      BLT +3
.org 0x1F99
    JMP 0x20EC ; blocktris.c:1772      JMP L_204
.org 0x1F9C
    LDI16 RP0,0x0000 ; blocktris.c:1773      LDI16 RP0,0x0000
.org 0x1FA0
    LDI R1,0x00 ; blocktris.c:1774      LDI R1,0
.org 0x1FA3
    STXI [RP3+5],R0 ; blocktris.c:1775      STXI [RP3+5],R0
.org 0x1FA6
    LDXI R0,[RP3+5] ; blocktris.c:1777      LDXI R0,[RP3+5]
.org 0x1FA9
    LDI R1,0x00 ; blocktris.c:1778      LDI R1,0
.org 0x1FAC
    LDI16 RP1,0x0004 ; blocktris.c:1779      LDI16 RP1,0x0004
.org 0x1FB0
    CMP16 RP0,RP1 ; blocktris.c:1780      CMP16 RP0,RP1
.org 0x1FB2
    BLT +3 ; blocktris.c:1781      BLT +3
.org 0x1FB4
    JMP 0x20DB ; blocktris.c:1782      JMP L_208
.org 0x1FB7
    LD R0,[0x84F1] ; blocktris.c:1783      LD R0,[c_6B696E64]
.org 0x1FBB
    LDI R1,0x00 ; blocktris.c:1784      LDI R1,0
.org 0x1FBE
    LDI R1,0x00 ; blocktris.c:1785      LDI R1,0
.org 0x1FC1
    PUSH16 RP0 ; blocktris.c:1786      PUSH16 RP0
.org 0x1FC3
    LDXI R0,[RP3+4] ; blocktris.c:1787      LDXI R0,[RP3+4]
.org 0x1FC6
    LDI R1,0x00 ; blocktris.c:1788      LDI R1,0
.org 0x1FC9
    LDI R1,0x00 ; blocktris.c:1789      LDI R1,0
.org 0x1FCC
    PUSH16 RP0 ; blocktris.c:1790      PUSH16 RP0
.org 0x1FCE
    LDXI R0,[RP3+5] ; blocktris.c:1791      LDXI R0,[RP3+5]
.org 0x1FD1
    LDI R1,0x00 ; blocktris.c:1792      LDI R1,0
.org 0x1FD4
    LDI R1,0x00 ; blocktris.c:1793      LDI R1,0
.org 0x1FD7
    PUSH16 RP0 ; blocktris.c:1794      PUSH16 RP0
.org 0x1FD9
    LDXI R0,[RP3+6] ; blocktris.c:1795      LDXI R0,[RP3+6]
.org 0x1FDC
    LDI R1,0x00 ; blocktris.c:1796      LDI R1,0
.org 0x1FDF
    LDI R1,0x00 ; blocktris.c:1797      LDI R1,0
.org 0x1FE2
    PUSH16 RP0 ; blocktris.c:1798      PUSH16 RP0
.org 0x1FE4
    CALL 0x1ED2 ; blocktris.c:1799      CALL c_6269745F6174
.org 0x1FE7
    ADJSP +8 ; blocktris.c:1800      ADJSP +8
.org 0x1FE9
    OR R0,R1 ; blocktris.c:1801      OR R0,R1
.org 0x1FEB
    BNE +3 ; blocktris.c:1802      BNE +3
.org 0x1FED
    JMP 0x20CA ; blocktris.c:1803      JMP L_209
.org 0x1FF0
    LDXI16 RP0,[RP3+0] ; blocktris.c:1804      LDXI16 RP0,[RP3+0]
.org 0x1FF3
    LDXI R2,[RP3+5] ; blocktris.c:1805      LDXI R2,[RP3+5]
.org 0x1FF6
    LDI R3,0x00 ; blocktris.c:1806      LDI R3,0
.org 0x1FF9
    ADD16 RP0,RP1 ; blocktris.c:1807      ADD16 RP0,RP1
.org 0x1FFB
    STXI16 [RP3+7],RP0 ; blocktris.c:1808      STXI16 [RP3+7],RP0
.org 0x1FFE
    LDXI16 RP0,[RP3+2] ; blocktris.c:1809      LDXI16 RP0,[RP3+2]
.org 0x2001
    LDXI R2,[RP3+6] ; blocktris.c:1810      LDXI R2,[RP3+6]
.org 0x2004
    LDI R3,0x00 ; blocktris.c:1811      LDI R3,0
.org 0x2007
    ADD16 RP0,RP1 ; blocktris.c:1812      ADD16 RP0,RP1
.org 0x2009
    STXI16 [RP3+9],RP0 ; blocktris.c:1813      STXI16 [RP3+9],RP0
.org 0x200C
    LDXI16 RP0,[RP3+7] ; blocktris.c:1814      LDXI16 RP0,[RP3+7]
.org 0x200F
    LDI16 RP1,0x0000 ; blocktris.c:1815      LDI16 RP1,0x0000
.org 0x2013
    CMP16 RP0,RP1 ; blocktris.c:1816      CMP16 RP0,RP1
.org 0x2015
    BGE +3 ; blocktris.c:1817      BGE +3
.org 0x2017
    JMP 0x203A ; blocktris.c:1818      JMP L_216
.org 0x201A
    LDXI16 RP0,[RP3+7] ; blocktris.c:1819      LDXI16 RP0,[RP3+7]
.org 0x201D
    LDI16 RP1,0x000A ; blocktris.c:1820      LDI16 RP1,0x000A
.org 0x2021
    CMP16 RP0,RP1 ; blocktris.c:1821      CMP16 RP0,RP1
.org 0x2023
    LDI16 RP0,0x0001 ; blocktris.c:1822      LDI16 RP0,1
.org 0x2027
    BGE +4 ; blocktris.c:1823      BGE +4
.org 0x2029
    LDI16 RP0,0x0000 ; blocktris.c:1824      LDI16 RP0,0
.org 0x202D
    OR R0,R1 ; blocktris.c:1825      OR R0,R1
.org 0x202F
    LDI16 RP0,0x0000 ; blocktris.c:1826      LDI16 RP0,0
.org 0x2033
    BEQ +2 ; blocktris.c:1827      BEQ +2
.org 0x2035
    INC16 RP0 ; blocktris.c:1828      INC16 RP0
.org 0x2037
    JMP 0x203E ; blocktris.c:1829      JMP L_217
.org 0x203A
    LDI16 RP0,0x0001 ; blocktris.c:1831      LDI16 RP0,1
.org 0x203E
    OR R0,R1 ; blocktris.c:1833      OR R0,R1
.org 0x2040
    BEQ +3 ; blocktris.c:1834      BEQ +3
.org 0x2042
    JMP 0x2065 ; blocktris.c:1835      JMP L_214
.org 0x2045
    LDXI16 RP0,[RP3+9] ; blocktris.c:1836      LDXI16 RP0,[RP3+9]
.org 0x2048
    LDI16 RP1,0x0014 ; blocktris.c:1837      LDI16 RP1,0x0014
.org 0x204C
    CMP16 RP0,RP1 ; blocktris.c:1838      CMP16 RP0,RP1
.org 0x204E
    LDI16 RP0,0x0001 ; blocktris.c:1839      LDI16 RP0,1
.org 0x2052
    BGE +4 ; blocktris.c:1840      BGE +4
.org 0x2054
    LDI16 RP0,0x0000 ; blocktris.c:1841      LDI16 RP0,0
.org 0x2058
    OR R0,R1 ; blocktris.c:1842      OR R0,R1
.org 0x205A
    LDI16 RP0,0x0000 ; blocktris.c:1843      LDI16 RP0,0
.org 0x205E
    BEQ +2 ; blocktris.c:1844      BEQ +2
.org 0x2060
    INC16 RP0 ; blocktris.c:1845      INC16 RP0
.org 0x2062
    JMP 0x2069 ; blocktris.c:1846      JMP L_215
.org 0x2065
    LDI16 RP0,0x0001 ; blocktris.c:1848      LDI16 RP0,1
.org 0x2069
    OR R0,R1 ; blocktris.c:1850      OR R0,R1
.org 0x206B
    BNE +3 ; blocktris.c:1851      BNE +3
.org 0x206D
    JMP 0x207A ; blocktris.c:1852      JMP L_212
.org 0x2070
    LDI16 RP0,0x0000 ; blocktris.c:1853      LDI16 RP0,0x0000
.org 0x2074
    LDI R1,0x00 ; blocktris.c:1854      LDI R1,0
.org 0x2077
    JMP 0x20FA ; blocktris.c:1855      JMP L_194
.org 0x207A
    LDXI16 RP0,[RP3+9] ; blocktris.c:1857      LDXI16 RP0,[RP3+9]
.org 0x207D
    LDI16 RP1,0x0000 ; blocktris.c:1858      LDI16 RP1,0x0000
.org 0x2081
    CMP16 RP0,RP1 ; blocktris.c:1859      CMP16 RP0,RP1
.org 0x2083
    BGE +3 ; blocktris.c:1860      BGE +3
.org 0x2085
    JMP 0x20B5 ; blocktris.c:1861      JMP L_220
.org 0x2088
    LDI16 RP0,0x835A ; blocktris.c:1862      LDI16 RP0,c_626F617264
.org 0x208C
    PUSH16 RP0 ; blocktris.c:1863      PUSH16 RP0
.org 0x208E
    LDXI16 RP0,[RP3+9] ; blocktris.c:1864      LDXI16 RP0,[RP3+9]
.org 0x2091
    LDI16 RP1,0x000A ; blocktris.c:1865      LDI16 RP1,0x000A
.org 0x2095
    CALL 0x36E6 ; blocktris.c:1866      CALL __mul
.org 0x2098
    LDXI16 RP1,[RP3+7] ; blocktris.c:1867      LDXI16 RP1,[RP3+7]
.org 0x209B
    ADD16 RP0,RP1 ; blocktris.c:1868      ADD16 RP0,RP1
.org 0x209D
    MOV16 RP1,RP0 ; blocktris.c:1869      MOV16 RP1,RP0
.org 0x209F
    POP16 RP0 ; blocktris.c:1870      POP16 RP0
.org 0x20A1
    ADD16 RP0,RP1 ; blocktris.c:1871      ADD16 RP0,RP1
.org 0x20A3
    LDX R0,[RP0] ; blocktris.c:1872      LDX R0,[RP0]
.org 0x20A5
    LDI R1,0x00 ; blocktris.c:1873      LDI R1,0
.org 0x20A8
    OR R0,R1 ; blocktris.c:1874      OR R0,R1
.org 0x20AA
    LDI16 RP0,0x0000 ; blocktris.c:1875      LDI16 RP0,0
.org 0x20AE
    BEQ +2 ; blocktris.c:1876      BEQ +2
.org 0x20B0
    INC16 RP0 ; blocktris.c:1877      INC16 RP0
.org 0x20B2
    JMP 0x20B9 ; blocktris.c:1878      JMP L_221
.org 0x20B5
    LDI16 RP0,0x0000 ; blocktris.c:1880      LDI16 RP0,0
.org 0x20B9
    OR R0,R1 ; blocktris.c:1882      OR R0,R1
.org 0x20BB
    BNE +3 ; blocktris.c:1883      BNE +3
.org 0x20BD
    JMP 0x20CA ; blocktris.c:1884      JMP L_218
.org 0x20C0
    LDI16 RP0,0x0000 ; blocktris.c:1885      LDI16 RP0,0x0000
.org 0x20C4
    LDI R1,0x00 ; blocktris.c:1886      LDI R1,0
.org 0x20C7
    JMP 0x20FA ; blocktris.c:1887      JMP L_194
.org 0x20CA
    LDXI R0,[RP3+5] ; blocktris.c:1892      LDXI R0,[RP3+5]
.org 0x20CD
    LDI R1,0x00 ; blocktris.c:1893      LDI R1,0
.org 0x20D0
    INC16 RP0 ; blocktris.c:1894      INC16 RP0
.org 0x20D2
    LDI R1,0x00 ; blocktris.c:1895      LDI R1,0
.org 0x20D5
    STXI [RP3+5],R0 ; blocktris.c:1896      STXI [RP3+5],R0
.org 0x20D8
    JMP 0x1FA6 ; blocktris.c:1897      JMP L_206
.org 0x20DB
    LDXI R0,[RP3+6] ; blocktris.c:1901      LDXI R0,[RP3+6]
.org 0x20DE
    LDI R1,0x00 ; blocktris.c:1902      LDI R1,0
.org 0x20E1
    INC16 RP0 ; blocktris.c:1903      INC16 RP0
.org 0x20E3
    LDI R1,0x00 ; blocktris.c:1904      LDI R1,0
.org 0x20E6
    STXI [RP3+6],R0 ; blocktris.c:1905      STXI [RP3+6],R0
.org 0x20E9
    JMP 0x1F8B ; blocktris.c:1906      JMP L_202
.org 0x20EC
    LDI16 RP0,0x0001 ; blocktris.c:1909      LDI16 RP0,0x0001
.org 0x20F0
    LDI R1,0x00 ; blocktris.c:1910      LDI R1,0
.org 0x20F3
    JMP 0x20FA ; blocktris.c:1911      JMP L_194
.org 0x20F6
    LDI16 RP0,0x0000 ; blocktris.c:1913      LDI16 RP0,0
.org 0x20FA
    LDI16 RP1,0x000E ; blocktris.c:1915      LDI16 RP1,14
.org 0x20FE
    ADD16 RP3,RP1 ; blocktris.c:1916      ADD16 RP3,RP1
.org 0x2100
    RET ; blocktris.c:1917      RET
.org 0x2101
    LDI16 RP1,0x000C ; blocktris.c:1921      LDI16 RP1,12
.org 0x2105
    SUB16 RP3,RP1 ; blocktris.c:1922      SUB16 RP3,RP1
.org 0x2107
    LDI16 RP1,0xA000 ; blocktris.c:1923      LDI16 RP1,0xA000
.org 0x210B
    CMP16 RP3,RP1 ; blocktris.c:1924      CMP16 RP3,RP1
.org 0x210D
    BHS +3 ; blocktris.c:1925      BHS +3
.org 0x210F
    JMP 0x36E3 ; blocktris.c:1926      JMP __frame_fault
.org 0x2112
    LDI16 RP0,0x0017 ; blocktris.c:1928      LDI16 RP0,0x0017
.org 0x2116
    LDI R1,0x00 ; blocktris.c:1929      LDI R1,0
.org 0x2119
    PUSH16 RP0 ; blocktris.c:1930      PUSH16 RP0
.org 0x211B
    LDI16 RP0,0x0005 ; blocktris.c:1931      LDI16 RP0,0x0005
.org 0x211F
    LDI R1,0x00 ; blocktris.c:1932      LDI R1,0
.org 0x2122
    PUSH16 RP0 ; blocktris.c:1933      PUSH16 RP0
.org 0x2124
    LD16 RP0,[0x84FF] ; blocktris.c:1934      LD16 RP0,[c_73636F7265]
.org 0x2128
    PUSH16 RP0 ; blocktris.c:1935      PUSH16 RP0
.org 0x212A
    CALL 0x19C1 ; blocktris.c:1936      CALL c_6E756D626572
.org 0x212D
    ADJSP +6 ; blocktris.c:1937      ADJSP +6
.org 0x212F
    LDI16 RP0,0x0017 ; blocktris.c:1938      LDI16 RP0,0x0017
.org 0x2133
    LDI R1,0x00 ; blocktris.c:1939      LDI R1,0
.org 0x2136
    PUSH16 RP0 ; blocktris.c:1940      PUSH16 RP0
.org 0x2138
    LDI16 RP0,0x0009 ; blocktris.c:1941      LDI16 RP0,0x0009
.org 0x213C
    LDI R1,0x00 ; blocktris.c:1942      LDI R1,0
.org 0x213F
    PUSH16 RP0 ; blocktris.c:1943      PUSH16 RP0
.org 0x2141
    LD16 RP0,[0x8501] ; blocktris.c:1944      LD16 RP0,[c_6C696E6573]
.org 0x2145
    PUSH16 RP0 ; blocktris.c:1945      PUSH16 RP0
.org 0x2147
    CALL 0x19C1 ; blocktris.c:1946      CALL c_6E756D626572
.org 0x214A
    ADJSP +6 ; blocktris.c:1947      ADJSP +6
.org 0x214C
    LDI16 RP0,0x0017 ; blocktris.c:1948      LDI16 RP0,0x0017
.org 0x2150
    LDI R1,0x00 ; blocktris.c:1949      LDI R1,0
.org 0x2153
    PUSH16 RP0 ; blocktris.c:1950      PUSH16 RP0
.org 0x2155
    LDI16 RP0,0x000D ; blocktris.c:1951      LDI16 RP0,0x000D
.org 0x2159
    LDI R1,0x00 ; blocktris.c:1952      LDI R1,0
.org 0x215C
    PUSH16 RP0 ; blocktris.c:1953      PUSH16 RP0
.org 0x215E
    LD R0,[0x84F6] ; blocktris.c:1954      LD R0,[c_6C6576656C]
.org 0x2162
    LDI R1,0x00 ; blocktris.c:1955      LDI R1,0
.org 0x2165
    PUSH16 RP0 ; blocktris.c:1956      PUSH16 RP0
.org 0x2167
    CALL 0x19C1 ; blocktris.c:1957      CALL c_6E756D626572
.org 0x216A
    ADJSP +6 ; blocktris.c:1958      ADJSP +6
.org 0x216C
    LDI16 RP0,0x0017 ; blocktris.c:1959      LDI16 RP0,0x0017
.org 0x2170
    LDI R1,0x00 ; blocktris.c:1960      LDI R1,0
.org 0x2173
    PUSH16 RP0 ; blocktris.c:1961      PUSH16 RP0
.org 0x2175
    LDI16 RP0,0x0011 ; blocktris.c:1962      LDI16 RP0,0x0011
.org 0x2179
    LDI R1,0x00 ; blocktris.c:1963      LDI R1,0
.org 0x217C
    PUSH16 RP0 ; blocktris.c:1964      PUSH16 RP0
.org 0x217E
    LD16 RP0,[0x8503] ; blocktris.c:1965      LD16 RP0,[c_62657374]
.org 0x2182
    PUSH16 RP0 ; blocktris.c:1966      PUSH16 RP0
.org 0x2184
    CALL 0x19C1 ; blocktris.c:1967      CALL c_6E756D626572
.org 0x2187
    ADJSP +6 ; blocktris.c:1968      ADJSP +6
.org 0x2189
    LDI16 RP0,0x0000 ; blocktris.c:1970      LDI16 RP0,0
.org 0x218D
    LDI16 RP1,0x000C ; blocktris.c:1972      LDI16 RP1,12
.org 0x2191
    ADD16 RP3,RP1 ; blocktris.c:1973      ADD16 RP3,RP1
.org 0x2193
    RET ; blocktris.c:1974      RET
.org 0x2194
    LDI16 RP1,0x0012 ; blocktris.c:1978      LDI16 RP1,18
.org 0x2198
    SUB16 RP3,RP1 ; blocktris.c:1979      SUB16 RP3,RP1
.org 0x219A
    LDI16 RP1,0xA000 ; blocktris.c:1980      LDI16 RP1,0xA000
.org 0x219E
    CMP16 RP3,RP1 ; blocktris.c:1981      CMP16 RP3,RP1
.org 0x21A0
    BHS +3 ; blocktris.c:1982      BHS +3
.org 0x21A2
    JMP 0x36E3 ; blocktris.c:1983      JMP __frame_fault
.org 0x21A5
    LDI16 RP0,0x0000 ; blocktris.c:1987      LDI16 RP0,0x0000
.org 0x21A9
    LDI R1,0x00 ; blocktris.c:1988      LDI R1,0
.org 0x21AC
    STXI [RP3+1],R0 ; blocktris.c:1989      STXI [RP3+1],R0
.org 0x21AF
    LDXI R0,[RP3+1] ; blocktris.c:1991      LDXI R0,[RP3+1]
.org 0x21B2
    LDI R1,0x00 ; blocktris.c:1992      LDI R1,0
.org 0x21B5
    LDI16 RP1,0x0004 ; blocktris.c:1993      LDI16 RP1,0x0004
.org 0x21B9
    CMP16 RP0,RP1 ; blocktris.c:1994      CMP16 RP0,RP1
.org 0x21BB
    BLT +3 ; blocktris.c:1995      BLT +3
.org 0x21BD
    JMP 0x227B ; blocktris.c:1996      JMP L_233
.org 0x21C0
    LDI16 RP0,0x0000 ; blocktris.c:1997      LDI16 RP0,0x0000
.org 0x21C4
    LDI R1,0x00 ; blocktris.c:1998      LDI R1,0
.org 0x21C7
    STXI [RP3+0],R0 ; blocktris.c:1999      STXI [RP3+0],R0
.org 0x21CA
    LDXI R0,[RP3+0] ; blocktris.c:2001      LDXI R0,[RP3+0]
.org 0x21CD
    LDI R1,0x00 ; blocktris.c:2002      LDI R1,0
.org 0x21D0
    LDI16 RP1,0x0004 ; blocktris.c:2003      LDI16 RP1,0x0004
.org 0x21D4
    CMP16 RP0,RP1 ; blocktris.c:2004      CMP16 RP0,RP1
.org 0x21D6
    BLT +3 ; blocktris.c:2005      BLT +3
.org 0x21D8
    JMP 0x226A ; blocktris.c:2006      JMP L_237
.org 0x21DB
    LDI16 RP0,0x0019 ; blocktris.c:2007      LDI16 RP0,0x0019
.org 0x21DF
    LDXI R2,[RP3+0] ; blocktris.c:2008      LDXI R2,[RP3+0]
.org 0x21E2
    LDI R3,0x00 ; blocktris.c:2009      LDI R3,0
.org 0x21E5
    ADD16 RP0,RP1 ; blocktris.c:2010      ADD16 RP0,RP1
.org 0x21E7
    LDI R1,0x00 ; blocktris.c:2011      LDI R1,0
.org 0x21EA
    LDI R1,0x00 ; blocktris.c:2012      LDI R1,0
.org 0x21ED
    PUSH16 RP0 ; blocktris.c:2013      PUSH16 RP0
.org 0x21EF
    LDI16 RP0,0x0016 ; blocktris.c:2014      LDI16 RP0,0x0016
.org 0x21F3
    LDXI R2,[RP3+1] ; blocktris.c:2015      LDXI R2,[RP3+1]
.org 0x21F6
    LDI R3,0x00 ; blocktris.c:2016      LDI R3,0
.org 0x21F9
    ADD16 RP0,RP1 ; blocktris.c:2017      ADD16 RP0,RP1
.org 0x21FB
    LDI R1,0x00 ; blocktris.c:2018      LDI R1,0
.org 0x21FE
    LDI R1,0x00 ; blocktris.c:2019      LDI R1,0
.org 0x2201
    PUSH16 RP0 ; blocktris.c:2020      PUSH16 RP0
.org 0x2203
    LD R0,[0x84F3] ; blocktris.c:2021      LD R0,[c_6E6578745F7069656365]
.org 0x2207
    LDI R1,0x00 ; blocktris.c:2022      LDI R1,0
.org 0x220A
    LDI R1,0x00 ; blocktris.c:2023      LDI R1,0
.org 0x220D
    PUSH16 RP0 ; blocktris.c:2024      PUSH16 RP0
.org 0x220F
    LDI16 RP0,0x0000 ; blocktris.c:2025      LDI16 RP0,0x0000
.org 0x2213
    LDI R1,0x00 ; blocktris.c:2026      LDI R1,0
.org 0x2216
    PUSH16 RP0 ; blocktris.c:2027      PUSH16 RP0
.org 0x2218
    LDXI R0,[RP3+0] ; blocktris.c:2028      LDXI R0,[RP3+0]
.org 0x221B
    LDI R1,0x00 ; blocktris.c:2029      LDI R1,0
.org 0x221E
    LDI R1,0x00 ; blocktris.c:2030      LDI R1,0
.org 0x2221
    PUSH16 RP0 ; blocktris.c:2031      PUSH16 RP0
.org 0x2223
    LDXI R0,[RP3+1] ; blocktris.c:2032      LDXI R0,[RP3+1]
.org 0x2226
    LDI R1,0x00 ; blocktris.c:2033      LDI R1,0
.org 0x2229
    LDI R1,0x00 ; blocktris.c:2034      LDI R1,0
.org 0x222C
    PUSH16 RP0 ; blocktris.c:2035      PUSH16 RP0
.org 0x222E
    CALL 0x1ED2 ; blocktris.c:2036      CALL c_6269745F6174
.org 0x2231
    ADJSP +8 ; blocktris.c:2037      ADJSP +8
.org 0x2233
    OR R0,R1 ; blocktris.c:2038      OR R0,R1
.org 0x2235
    BNE +3 ; blocktris.c:2039      BNE +3
.org 0x2237
    JMP 0x224B ; blocktris.c:2040      JMP L_238
.org 0x223A
    LD R0,[0x84F3] ; blocktris.c:2041      LD R0,[c_6E6578745F7069656365]
.org 0x223E
    LDI R1,0x00 ; blocktris.c:2042      LDI R1,0
.org 0x2241
    INC16 RP0 ; blocktris.c:2043      INC16 RP0
.org 0x2243
    INC16 RP0 ; blocktris.c:2044      INC16 RP0
.org 0x2245
    LDI R1,0x00 ; blocktris.c:2045      LDI R1,0
.org 0x2248
    JMP 0x224F ; blocktris.c:2046      JMP L_239
.org 0x224B
    LDI16 RP0,0x0000 ; blocktris.c:2048      LDI16 RP0,0x0000
.org 0x224F
    LDI R1,0x00 ; blocktris.c:2050      LDI R1,0
.org 0x2252
    PUSH16 RP0 ; blocktris.c:2051      PUSH16 RP0
.org 0x2254
    CALL 0x15DF ; blocktris.c:2052      CALL c_707574
.org 0x2257
    ADJSP +6 ; blocktris.c:2053      ADJSP +6
.org 0x2259
    LDXI R0,[RP3+0] ; blocktris.c:2055      LDXI R0,[RP3+0]
.org 0x225C
    LDI R1,0x00 ; blocktris.c:2056      LDI R1,0
.org 0x225F
    INC16 RP0 ; blocktris.c:2057      INC16 RP0
.org 0x2261
    LDI R1,0x00 ; blocktris.c:2058      LDI R1,0
.org 0x2264
    STXI [RP3+0],R0 ; blocktris.c:2059      STXI [RP3+0],R0
.org 0x2267
    JMP 0x21CA ; blocktris.c:2060      JMP L_235
.org 0x226A
    LDXI R0,[RP3+1] ; blocktris.c:2064      LDXI R0,[RP3+1]
.org 0x226D
    LDI R1,0x00 ; blocktris.c:2065      LDI R1,0
.org 0x2270
    INC16 RP0 ; blocktris.c:2066      INC16 RP0
.org 0x2272
    LDI R1,0x00 ; blocktris.c:2067      LDI R1,0
.org 0x2275
    STXI [RP3+1],R0 ; blocktris.c:2068      STXI [RP3+1],R0
.org 0x2278
    JMP 0x21AF ; blocktris.c:2069      JMP L_231
.org 0x227B
    LDI16 RP0,0x0000 ; blocktris.c:2073      LDI16 RP0,0
.org 0x227F
    LDI16 RP1,0x0012 ; blocktris.c:2075      LDI16 RP1,18
.org 0x2283
    ADD16 RP3,RP1 ; blocktris.c:2076      ADD16 RP3,RP1
.org 0x2285
    RET ; blocktris.c:2077      RET
.org 0x2286
    LDI16 RP1,0x000E ; blocktris.c:2081      LDI16 RP1,14
.org 0x228A
    SUB16 RP3,RP1 ; blocktris.c:2082      SUB16 RP3,RP1
.org 0x228C
    LDI16 RP1,0xA000 ; blocktris.c:2083      LDI16 RP1,0xA000
.org 0x2290
    CMP16 RP3,RP1 ; blocktris.c:2084      CMP16 RP3,RP1
.org 0x2292
    BHS +3 ; blocktris.c:2085      BHS +3
.org 0x2294
    JMP 0x36E3 ; blocktris.c:2086      JMP __frame_fault
.org 0x2297
    LDI16 RP0,0x0000 ; blocktris.c:2094      LDI16 RP0,0x0000
.org 0x229B
    STXI16 [RP3+7],RP0 ; blocktris.c:2095      STXI16 [RP3+7],RP0
.org 0x229E
    LDI16 RP0,0x0000 ; blocktris.c:2096      LDI16 RP0,0x0000
.org 0x22A2
    LDI R1,0x00 ; blocktris.c:2097      LDI R1,0
.org 0x22A5
    STXI [RP3+1],R0 ; blocktris.c:2098      STXI [RP3+1],R0
.org 0x22A8
    LDXI R0,[RP3+1] ; blocktris.c:2100      LDXI R0,[RP3+1]
.org 0x22AB
    LDI R1,0x00 ; blocktris.c:2101      LDI R1,0
.org 0x22AE
    LDI16 RP1,0x0014 ; blocktris.c:2102      LDI16 RP1,0x0014
.org 0x22B2
    CMP16 RP0,RP1 ; blocktris.c:2103      CMP16 RP0,RP1
.org 0x22B4
    BLT +3 ; blocktris.c:2104      BLT +3
.org 0x22B6
    JMP 0x248F ; blocktris.c:2105      JMP L_252
.org 0x22B9
    LDI16 RP0,0x0000 ; blocktris.c:2106      LDI16 RP0,0x0000
.org 0x22BD
    LDI R1,0x00 ; blocktris.c:2107      LDI R1,0
.org 0x22C0
    STXI [RP3+0],R0 ; blocktris.c:2108      STXI [RP3+0],R0
.org 0x22C3
    LDXI R0,[RP3+0] ; blocktris.c:2110      LDXI R0,[RP3+0]
.org 0x22C6
    LDI R1,0x00 ; blocktris.c:2111      LDI R1,0
.org 0x22C9
    LDI16 RP1,0x000A ; blocktris.c:2112      LDI16 RP1,0x000A
.org 0x22CD
    CMP16 RP0,RP1 ; blocktris.c:2113      CMP16 RP0,RP1
.org 0x22CF
    BLT +3 ; blocktris.c:2114      BLT +3
.org 0x22D1
    JMP 0x247E ; blocktris.c:2115      JMP L_256
.org 0x22D4
    LDI16 RP0,0x835A ; blocktris.c:2116      LDI16 RP0,c_626F617264
.org 0x22D8
    LDXI16 RP1,[RP3+7] ; blocktris.c:2117      LDXI16 RP1,[RP3+7]
.org 0x22DB
    ADD16 RP0,RP1 ; blocktris.c:2118      ADD16 RP0,RP1
.org 0x22DD
    LDX R0,[RP0] ; blocktris.c:2119      LDX R0,[RP0]
.org 0x22DF
    LDI R1,0x00 ; blocktris.c:2120      LDI R1,0
.org 0x22E2
    LDI R1,0x00 ; blocktris.c:2121      LDI R1,0
.org 0x22E5
    STXI [RP3+2],R0 ; blocktris.c:2122      STXI [RP3+2],R0
.org 0x22E8
    LDXI R0,[RP3+0] ; blocktris.c:2123      LDXI R0,[RP3+0]
.org 0x22EB
    LDI R1,0x00 ; blocktris.c:2124      LDI R1,0
.org 0x22EE
    LD16 RP1,[0x8505] ; blocktris.c:2125      LD16 RP1,[c_7078]
.org 0x22F2
    SUB16 RP0,RP1 ; blocktris.c:2126      SUB16 RP0,RP1
.org 0x22F4
    STXI16 [RP3+3],RP0 ; blocktris.c:2127      STXI16 [RP3+3],RP0
.org 0x22F7
    LDXI R0,[RP3+1] ; blocktris.c:2128      LDXI R0,[RP3+1]
.org 0x22FA
    LDI R1,0x00 ; blocktris.c:2129      LDI R1,0
.org 0x22FD
    LD16 RP1,[0x8507] ; blocktris.c:2130      LD16 RP1,[c_7079]
.org 0x2301
    SUB16 RP0,RP1 ; blocktris.c:2131      SUB16 RP0,RP1
.org 0x2303
    STXI16 [RP3+5],RP0 ; blocktris.c:2132      STXI16 [RP3+5],RP0
.org 0x2306
    LDXI16 RP0,[RP3+3] ; blocktris.c:2133      LDXI16 RP0,[RP3+3]
.org 0x2309
    LDI16 RP1,0x0000 ; blocktris.c:2134      LDI16 RP1,0x0000
.org 0x230D
    CMP16 RP0,RP1 ; blocktris.c:2135      CMP16 RP0,RP1
.org 0x230F
    BGE +3 ; blocktris.c:2136      BGE +3
.org 0x2311
    JMP 0x2334 ; blocktris.c:2137      JMP L_266
.org 0x2314
    LDXI16 RP0,[RP3+3] ; blocktris.c:2138      LDXI16 RP0,[RP3+3]
.org 0x2317
    LDI16 RP1,0x0004 ; blocktris.c:2139      LDI16 RP1,0x0004
.org 0x231B
    CMP16 RP0,RP1 ; blocktris.c:2140      CMP16 RP0,RP1
.org 0x231D
    LDI16 RP0,0x0001 ; blocktris.c:2141      LDI16 RP0,1
.org 0x2321
    BLT +4 ; blocktris.c:2142      BLT +4
.org 0x2323
    LDI16 RP0,0x0000 ; blocktris.c:2143      LDI16 RP0,0
.org 0x2327
    OR R0,R1 ; blocktris.c:2144      OR R0,R1
.org 0x2329
    LDI16 RP0,0x0000 ; blocktris.c:2145      LDI16 RP0,0
.org 0x232D
    BEQ +2 ; blocktris.c:2146      BEQ +2
.org 0x232F
    INC16 RP0 ; blocktris.c:2147      INC16 RP0
.org 0x2331
    JMP 0x2338 ; blocktris.c:2148      JMP L_267
.org 0x2334
    LDI16 RP0,0x0000 ; blocktris.c:2150      LDI16 RP0,0
.org 0x2338
    OR R0,R1 ; blocktris.c:2152      OR R0,R1
.org 0x233A
    BNE +3 ; blocktris.c:2153      BNE +3
.org 0x233C
    JMP 0x235F ; blocktris.c:2154      JMP L_264
.org 0x233F
    LDXI16 RP0,[RP3+5] ; blocktris.c:2155      LDXI16 RP0,[RP3+5]
.org 0x2342
    LDI16 RP1,0x0000 ; blocktris.c:2156      LDI16 RP1,0x0000
.org 0x2346
    CMP16 RP0,RP1 ; blocktris.c:2157      CMP16 RP0,RP1
.org 0x2348
    LDI16 RP0,0x0001 ; blocktris.c:2158      LDI16 RP0,1
.org 0x234C
    BGE +4 ; blocktris.c:2159      BGE +4
.org 0x234E
    LDI16 RP0,0x0000 ; blocktris.c:2160      LDI16 RP0,0
.org 0x2352
    OR R0,R1 ; blocktris.c:2161      OR R0,R1
.org 0x2354
    LDI16 RP0,0x0000 ; blocktris.c:2162      LDI16 RP0,0
.org 0x2358
    BEQ +2 ; blocktris.c:2163      BEQ +2
.org 0x235A
    INC16 RP0 ; blocktris.c:2164      INC16 RP0
.org 0x235C
    JMP 0x2363 ; blocktris.c:2165      JMP L_265
.org 0x235F
    LDI16 RP0,0x0000 ; blocktris.c:2167      LDI16 RP0,0
.org 0x2363
    OR R0,R1 ; blocktris.c:2169      OR R0,R1
.org 0x2365
    BNE +3 ; blocktris.c:2170      BNE +3
.org 0x2367
    JMP 0x238A ; blocktris.c:2171      JMP L_262
.org 0x236A
    LDXI16 RP0,[RP3+5] ; blocktris.c:2172      LDXI16 RP0,[RP3+5]
.org 0x236D
    LDI16 RP1,0x0004 ; blocktris.c:2173      LDI16 RP1,0x0004
.org 0x2371
    CMP16 RP0,RP1 ; blocktris.c:2174      CMP16 RP0,RP1
.org 0x2373
    LDI16 RP0,0x0001 ; blocktris.c:2175      LDI16 RP0,1
.org 0x2377
    BLT +4 ; blocktris.c:2176      BLT +4
.org 0x2379
    LDI16 RP0,0x0000 ; blocktris.c:2177      LDI16 RP0,0
.org 0x237D
    OR R0,R1 ; blocktris.c:2178      OR R0,R1
.org 0x237F
    LDI16 RP0,0x0000 ; blocktris.c:2179      LDI16 RP0,0
.org 0x2383
    BEQ +2 ; blocktris.c:2180      BEQ +2
.org 0x2385
    INC16 RP0 ; blocktris.c:2181      INC16 RP0
.org 0x2387
    JMP 0x238E ; blocktris.c:2182      JMP L_263
.org 0x238A
    LDI16 RP0,0x0000 ; blocktris.c:2184      LDI16 RP0,0
.org 0x238E
    OR R0,R1 ; blocktris.c:2186      OR R0,R1
.org 0x2390
    BNE +3 ; blocktris.c:2187      BNE +3
.org 0x2392
    JMP 0x23D5 ; blocktris.c:2188      JMP L_260
.org 0x2395
    LD R0,[0x84F1] ; blocktris.c:2189      LD R0,[c_6B696E64]
.org 0x2399
    LDI R1,0x00 ; blocktris.c:2190      LDI R1,0
.org 0x239C
    LDI R1,0x00 ; blocktris.c:2191      LDI R1,0
.org 0x239F
    PUSH16 RP0 ; blocktris.c:2192      PUSH16 RP0
.org 0x23A1
    LD R0,[0x84F2] ; blocktris.c:2193      LD R0,[c_726F74]
.org 0x23A5
    LDI R1,0x00 ; blocktris.c:2194      LDI R1,0
.org 0x23A8
    LDI R1,0x00 ; blocktris.c:2195      LDI R1,0
.org 0x23AB
    PUSH16 RP0 ; blocktris.c:2196      PUSH16 RP0
.org 0x23AD
    LDXI16 RP0,[RP3+3] ; blocktris.c:2197      LDXI16 RP0,[RP3+3]
.org 0x23B0
    LDI R1,0x00 ; blocktris.c:2198      LDI R1,0
.org 0x23B3
    LDI R1,0x00 ; blocktris.c:2199      LDI R1,0
.org 0x23B6
    PUSH16 RP0 ; blocktris.c:2200      PUSH16 RP0
.org 0x23B8
    LDXI16 RP0,[RP3+5] ; blocktris.c:2201      LDXI16 RP0,[RP3+5]
.org 0x23BB
    LDI R1,0x00 ; blocktris.c:2202      LDI R1,0
.org 0x23BE
    LDI R1,0x00 ; blocktris.c:2203      LDI R1,0
.org 0x23C1
    PUSH16 RP0 ; blocktris.c:2204      PUSH16 RP0
.org 0x23C3
    CALL 0x1ED2 ; blocktris.c:2205      CALL c_6269745F6174
.org 0x23C6
    ADJSP +8 ; blocktris.c:2206      ADJSP +8
.org 0x23C8
    OR R0,R1 ; blocktris.c:2207      OR R0,R1
.org 0x23CA
    LDI16 RP0,0x0000 ; blocktris.c:2208      LDI16 RP0,0
.org 0x23CE
    BEQ +2 ; blocktris.c:2209      BEQ +2
.org 0x23D0
    INC16 RP0 ; blocktris.c:2210      INC16 RP0
.org 0x23D2
    JMP 0x23D9 ; blocktris.c:2211      JMP L_261
.org 0x23D5
    LDI16 RP0,0x0000 ; blocktris.c:2213      LDI16 RP0,0
.org 0x23D9
    OR R0,R1 ; blocktris.c:2215      OR R0,R1
.org 0x23DB
    BNE +3 ; blocktris.c:2216      BNE +3
.org 0x23DD
    JMP 0x23F4 ; blocktris.c:2217      JMP L_258
.org 0x23E0
    LD R0,[0x84F1] ; blocktris.c:2218      LD R0,[c_6B696E64]
.org 0x23E4
    LDI R1,0x00 ; blocktris.c:2219      LDI R1,0
.org 0x23E7
    INC16 RP0 ; blocktris.c:2220      INC16 RP0
.org 0x23E9
    INC16 RP0 ; blocktris.c:2221      INC16 RP0
.org 0x23EB
    LDI R1,0x00 ; blocktris.c:2222      LDI R1,0
.org 0x23EE
    LDI R1,0x00 ; blocktris.c:2223      LDI R1,0
.org 0x23F1
    STXI [RP3+2],R0 ; blocktris.c:2224      STXI [RP3+2],R0
.org 0x23F4
    LDXI R0,[RP3+2] ; blocktris.c:2226      LDXI R0,[RP3+2]
.org 0x23F7
    LDI R1,0x00 ; blocktris.c:2227      LDI R1,0
.org 0x23FA
    PUSH16 RP0 ; blocktris.c:2228      PUSH16 RP0
.org 0x23FC
    LDI16 RP0,0x8422 ; blocktris.c:2229      LDI16 RP0,c_73686F776E
.org 0x2400
    LDXI16 RP1,[RP3+7] ; blocktris.c:2230      LDXI16 RP1,[RP3+7]
.org 0x2403
    ADD16 RP0,RP1 ; blocktris.c:2231      ADD16 RP0,RP1
.org 0x2405
    LDX R0,[RP0] ; blocktris.c:2232      LDX R0,[RP0]
.org 0x2407
    LDI R1,0x00 ; blocktris.c:2233      LDI R1,0
.org 0x240A
    MOV16 RP1,RP0 ; blocktris.c:2234      MOV16 RP1,RP0
.org 0x240C
    POP16 RP0 ; blocktris.c:2235      POP16 RP0
.org 0x240E
    CMP16 RP0,RP1 ; blocktris.c:2236      CMP16 RP0,RP1
.org 0x2410
    BNE +3 ; blocktris.c:2237      BNE +3
.org 0x2412
    JMP 0x2465 ; blocktris.c:2238      JMP L_268
.org 0x2415
    LDI16 RP0,0x000A ; blocktris.c:2239      LDI16 RP0,0x000A
.org 0x2419
    LDXI R2,[RP3+0] ; blocktris.c:2240      LDXI R2,[RP3+0]
.org 0x241C
    LDI R3,0x00 ; blocktris.c:2241      LDI R3,0
.org 0x241F
    ADD16 RP0,RP1 ; blocktris.c:2242      ADD16 RP0,RP1
.org 0x2421
    LDI R1,0x00 ; blocktris.c:2243      LDI R1,0
.org 0x2424
    LDI R1,0x00 ; blocktris.c:2244      LDI R1,0
.org 0x2427
    PUSH16 RP0 ; blocktris.c:2245      PUSH16 RP0
.org 0x2429
    LDI16 RP0,0x0005 ; blocktris.c:2246      LDI16 RP0,0x0005
.org 0x242D
    LDXI R2,[RP3+1] ; blocktris.c:2247      LDXI R2,[RP3+1]
.org 0x2430
    LDI R3,0x00 ; blocktris.c:2248      LDI R3,0
.org 0x2433
    ADD16 RP0,RP1 ; blocktris.c:2249      ADD16 RP0,RP1
.org 0x2435
    LDI R1,0x00 ; blocktris.c:2250      LDI R1,0
.org 0x2438
    LDI R1,0x00 ; blocktris.c:2251      LDI R1,0
.org 0x243B
    PUSH16 RP0 ; blocktris.c:2252      PUSH16 RP0
.org 0x243D
    LDXI R0,[RP3+2] ; blocktris.c:2253      LDXI R0,[RP3+2]
.org 0x2440
    LDI R1,0x00 ; blocktris.c:2254      LDI R1,0
.org 0x2443
    LDI R1,0x00 ; blocktris.c:2255      LDI R1,0
.org 0x2446
    PUSH16 RP0 ; blocktris.c:2256      PUSH16 RP0
.org 0x2448
    CALL 0x15DF ; blocktris.c:2257      CALL c_707574
.org 0x244B
    ADJSP +6 ; blocktris.c:2258      ADJSP +6
.org 0x244D
    LDI16 RP0,0x8422 ; blocktris.c:2259      LDI16 RP0,c_73686F776E
.org 0x2451
    LDXI16 RP1,[RP3+7] ; blocktris.c:2260      LDXI16 RP1,[RP3+7]
.org 0x2454
    ADD16 RP0,RP1 ; blocktris.c:2261      ADD16 RP0,RP1
.org 0x2456
    PUSH16 RP0 ; blocktris.c:2262      PUSH16 RP0
.org 0x2458
    LDXI R0,[RP3+2] ; blocktris.c:2263      LDXI R0,[RP3+2]
.org 0x245B
    LDI R1,0x00 ; blocktris.c:2264      LDI R1,0
.org 0x245E
    LDI R1,0x00 ; blocktris.c:2265      LDI R1,0
.org 0x2461
    POP16 RP1 ; blocktris.c:2266      POP16 RP1
.org 0x2463
    STX [RP1],R0 ; blocktris.c:2267      STX [RP1],R0
.org 0x2465
    LDXI16 RP0,[RP3+7] ; blocktris.c:2270      LDXI16 RP0,[RP3+7]
.org 0x2468
    INC16 RP0 ; blocktris.c:2271      INC16 RP0
.org 0x246A
    STXI16 [RP3+7],RP0 ; blocktris.c:2272      STXI16 [RP3+7],RP0
.org 0x246D
    LDXI R0,[RP3+0] ; blocktris.c:2275      LDXI R0,[RP3+0]
.org 0x2470
    LDI R1,0x00 ; blocktris.c:2276      LDI R1,0
.org 0x2473
    INC16 RP0 ; blocktris.c:2277      INC16 RP0
.org 0x2475
    LDI R1,0x00 ; blocktris.c:2278      LDI R1,0
.org 0x2478
    STXI [RP3+0],R0 ; blocktris.c:2279      STXI [RP3+0],R0
.org 0x247B
    JMP 0x22C3 ; blocktris.c:2280      JMP L_254
.org 0x247E
    LDXI R0,[RP3+1] ; blocktris.c:2284      LDXI R0,[RP3+1]
.org 0x2481
    LDI R1,0x00 ; blocktris.c:2285      LDI R1,0
.org 0x2484
    INC16 RP0 ; blocktris.c:2286      INC16 RP0
.org 0x2486
    LDI R1,0x00 ; blocktris.c:2287      LDI R1,0
.org 0x2489
    STXI [RP3+1],R0 ; blocktris.c:2288      STXI [RP3+1],R0
.org 0x248C
    JMP 0x22A8 ; blocktris.c:2289      JMP L_250
.org 0x248F
    LDI16 RP0,0x0000 ; blocktris.c:2293      LDI16 RP0,0
.org 0x2493
    LDI16 RP1,0x000E ; blocktris.c:2295      LDI16 RP1,14
.org 0x2497
    ADD16 RP3,RP1 ; blocktris.c:2296      ADD16 RP3,RP1
.org 0x2499
    RET ; blocktris.c:2297      RET
.org 0x249A
    LDI16 RP1,0x000C ; blocktris.c:2301      LDI16 RP1,12
.org 0x249E
    SUB16 RP3,RP1 ; blocktris.c:2302      SUB16 RP3,RP1
.org 0x24A0
    LDI16 RP1,0xA000 ; blocktris.c:2303      LDI16 RP1,0xA000
.org 0x24A4
    CMP16 RP3,RP1 ; blocktris.c:2304      CMP16 RP3,RP1
.org 0x24A6
    BHS +3 ; blocktris.c:2305      BHS +3
.org 0x24A8
    JMP 0x36E3 ; blocktris.c:2306      JMP __frame_fault
.org 0x24AB
    LD R0,[0x84F3] ; blocktris.c:2308      LD R0,[c_6E6578745F7069656365]
.org 0x24AF
    LDI R1,0x00 ; blocktris.c:2309      LDI R1,0
.org 0x24B2
    LDI R1,0x00 ; blocktris.c:2310      LDI R1,0
.org 0x24B5
    ST [0x84F1],R0 ; blocktris.c:2311      ST [c_6B696E64+0],R0
.org 0x24B9
    CALL 0x1D84 ; blocktris.c:2312      CALL c_74616B65
.org 0x24BC
    LDI R1,0x00 ; blocktris.c:2313      LDI R1,0
.org 0x24BF
    ST [0x84F3],R0 ; blocktris.c:2314      ST [c_6E6578745F7069656365+0],R0
.org 0x24C3
    LDI16 RP0,0x0000 ; blocktris.c:2315      LDI16 RP0,0x0000
.org 0x24C7
    LDI R1,0x00 ; blocktris.c:2316      LDI R1,0
.org 0x24CA
    ST [0x84F2],R0 ; blocktris.c:2317      ST [c_726F74+0],R0
.org 0x24CE
    LDI16 RP0,0x0003 ; blocktris.c:2318      LDI16 RP0,0x0003
.org 0x24D2
    ST16 [0x8505],RP0 ; blocktris.c:2319      ST16 [c_7078+0],RP0
.org 0x24D6
    LDI16 RP0,0x0000 ; blocktris.c:2320      LDI16 RP0,0x0000
.org 0x24DA
    ST16 [0x8507],RP0 ; blocktris.c:2321      ST16 [c_7079+0],RP0
.org 0x24DE
    LDI16 RP0,0x0000 ; blocktris.c:2322      LDI16 RP0,0x0000
.org 0x24E2
    LDI R1,0x00 ; blocktris.c:2323      LDI R1,0
.org 0x24E5
    ST [0x84F7],R0 ; blocktris.c:2324      ST [c_636C6F636B+0],R0
.org 0x24E9
    CALL 0x2194 ; blocktris.c:2325      CALL c_70726576696577
.org 0x24EC
    LD16 RP0,[0x8505] ; blocktris.c:2326      LD16 RP0,[c_7078]
.org 0x24F0
    PUSH16 RP0 ; blocktris.c:2327      PUSH16 RP0
.org 0x24F2
    LD16 RP0,[0x8507] ; blocktris.c:2328      LD16 RP0,[c_7079]
.org 0x24F6
    PUSH16 RP0 ; blocktris.c:2329      PUSH16 RP0
.org 0x24F8
    LD R0,[0x84F2] ; blocktris.c:2330      LD R0,[c_726F74]
.org 0x24FC
    LDI R1,0x00 ; blocktris.c:2331      LDI R1,0
.org 0x24FF
    LDI R1,0x00 ; blocktris.c:2332      LDI R1,0
.org 0x2502
    PUSH16 RP0 ; blocktris.c:2333      PUSH16 RP0
.org 0x2504
    CALL 0x1F5E ; blocktris.c:2334      CALL c_66697473
.org 0x2507
    ADJSP +6 ; blocktris.c:2335      ADJSP +6
.org 0x2509
    OR R0,R1 ; blocktris.c:2336      OR R0,R1
.org 0x250B
    LDI16 RP0,0x0000 ; blocktris.c:2337      LDI16 RP0,0
.org 0x250F
    BNE +2 ; blocktris.c:2338      BNE +2
.org 0x2511
    INC16 RP0 ; blocktris.c:2339      INC16 RP0
.org 0x2513
    OR R0,R1 ; blocktris.c:2340      OR R0,R1
.org 0x2515
    BNE +3 ; blocktris.c:2341      BNE +3
.org 0x2517
    JMP 0x2562 ; blocktris.c:2342      JMP L_274
.org 0x251A
    LDI16 RP0,0x0002 ; blocktris.c:2343      LDI16 RP0,0x0002
.org 0x251E
    LDI R1,0x00 ; blocktris.c:2344      LDI R1,0
.org 0x2521
    ST [0x84F5],R0 ; blocktris.c:2345      ST [c_7374617465+0],R0
.org 0x2525
    CALL 0x1A74 ; blocktris.c:2346      CALL c_73696C656E6365
.org 0x2528
    LDI16 RP0,0x0017 ; blocktris.c:2347      LDI16 RP0,0x0017
.org 0x252C
    LDI R1,0x00 ; blocktris.c:2348      LDI R1,0
.org 0x252F
    PUSH16 RP0 ; blocktris.c:2349      PUSH16 RP0
.org 0x2531
    LDI16 RP0,0x001B ; blocktris.c:2350      LDI16 RP0,0x001B
.org 0x2535
    LDI R1,0x00 ; blocktris.c:2351      LDI R1,0
.org 0x2538
    PUSH16 RP0 ; blocktris.c:2352      PUSH16 RP0
.org 0x253A
    LDI16 RP0,0x375C ; blocktris.c:2353      LDI16 RP0,str_0
.org 0x253E
    PUSH16 RP0 ; blocktris.c:2354      PUSH16 RP0
.org 0x2540
    CALL 0x12B5 ; blocktris.c:2355      CALL c_746578745F6174
.org 0x2543
    ADJSP +6 ; blocktris.c:2356      ADJSP +6
.org 0x2545
    LDI16 RP0,0x0005 ; blocktris.c:2357      LDI16 RP0,0x0005
.org 0x2549
    LDI R1,0x00 ; blocktris.c:2358      LDI R1,0
.org 0x254C
    PUSH16 RP0 ; blocktris.c:2359      PUSH16 RP0
.org 0x254E
    LDI16 RP0,0x001C ; blocktris.c:2360      LDI16 RP0,0x001C
.org 0x2552
    LDI R1,0x00 ; blocktris.c:2361      LDI R1,0
.org 0x2555
    PUSH16 RP0 ; blocktris.c:2362      PUSH16 RP0
.org 0x2557
    LDI16 RP0,0x3766 ; blocktris.c:2363      LDI16 RP0,str_1
.org 0x255B
    PUSH16 RP0 ; blocktris.c:2364      PUSH16 RP0
.org 0x255D
    CALL 0x12B5 ; blocktris.c:2365      CALL c_746578745F6174
.org 0x2560
    ADJSP +6 ; blocktris.c:2366      ADJSP +6
.org 0x2562
    LDI16 RP0,0x0000 ; blocktris.c:2370      LDI16 RP0,0
.org 0x2566
    LDI16 RP1,0x000C ; blocktris.c:2372      LDI16 RP1,12
.org 0x256A
    ADD16 RP3,RP1 ; blocktris.c:2373      ADD16 RP3,RP1
.org 0x256C
    RET ; blocktris.c:2374      RET
.org 0x256D
    LDI16 RP1,0x0008 ; blocktris.c:2378      LDI16 RP1,8
.org 0x2571
    SUB16 RP3,RP1 ; blocktris.c:2379      SUB16 RP3,RP1
.org 0x2573
    LDI16 RP1,0xA000 ; blocktris.c:2380      LDI16 RP1,0xA000
.org 0x2577
    CMP16 RP3,RP1 ; blocktris.c:2381      CMP16 RP3,RP1
.org 0x2579
    BHS +3 ; blocktris.c:2382      BHS +3
.org 0x257B
    JMP 0x36E3 ; blocktris.c:2383      JMP __frame_fault
.org 0x257E
    LDS16 RP0,[SP+2] ; blocktris.c:2384      LDS16 RP0,[SP+2]
.org 0x2581
    STXI16 [RP3+0],RP0 ; blocktris.c:2385      STXI16 [RP3+0],RP0
.org 0x2584
    LD16 RP0,[0x84FF] ; blocktris.c:2387      LD16 RP0,[c_73636F7265]
.org 0x2588
    PUSH16 RP0 ; blocktris.c:2388      PUSH16 RP0
.org 0x258A
    LDI16 RP0,0xFFFF ; blocktris.c:2389      LDI16 RP0,0xFFFF
.org 0x258E
    LDXI16 RP1,[RP3+0] ; blocktris.c:2390      LDXI16 RP1,[RP3+0]
.org 0x2591
    SUB16 RP0,RP1 ; blocktris.c:2391      SUB16 RP0,RP1
.org 0x2593
    MOV16 RP1,RP0 ; blocktris.c:2392      MOV16 RP1,RP0
.org 0x2595
    POP16 RP0 ; blocktris.c:2393      POP16 RP0
.org 0x2597
    CMP16 RP0,RP1 ; blocktris.c:2394      CMP16 RP0,RP1
.org 0x2599
    BHI +3 ; blocktris.c:2395      BHI +3
.org 0x259B
    JMP 0x25A9 ; blocktris.c:2396      JMP L_280
.org 0x259E
    LDI16 RP0,0xFFFF ; blocktris.c:2397      LDI16 RP0,0xFFFF
.org 0x25A2
    ST16 [0x84FF],RP0 ; blocktris.c:2398      ST16 [c_73636F7265+0],RP0
.org 0x25A6
    JMP 0x25B6 ; blocktris.c:2399      JMP L_281
.org 0x25A9
    LD16 RP0,[0x84FF] ; blocktris.c:2401      LD16 RP0,[c_73636F7265]
.org 0x25AD
    LDXI16 RP1,[RP3+0] ; blocktris.c:2402      LDXI16 RP1,[RP3+0]
.org 0x25B0
    ADD16 RP0,RP1 ; blocktris.c:2403      ADD16 RP0,RP1
.org 0x25B2
    ST16 [0x84FF],RP0 ; blocktris.c:2404      ST16 [c_73636F7265+0],RP0
.org 0x25B6
    LD16 RP0,[0x84FF] ; blocktris.c:2406      LD16 RP0,[c_73636F7265]
.org 0x25BA
    LD16 RP1,[0x8503] ; blocktris.c:2407      LD16 RP1,[c_62657374]
.org 0x25BE
    CMP16 RP0,RP1 ; blocktris.c:2408      CMP16 RP0,RP1
.org 0x25C0
    BHI +3 ; blocktris.c:2409      BHI +3
.org 0x25C2
    JMP 0x25CD ; blocktris.c:2410      JMP L_282
.org 0x25C5
    LD16 RP0,[0x84FF] ; blocktris.c:2411      LD16 RP0,[c_73636F7265]
.org 0x25C9
    ST16 [0x8503],RP0 ; blocktris.c:2412      ST16 [c_62657374+0],RP0
.org 0x25CD
    LDI16 RP0,0x0000 ; blocktris.c:2415      LDI16 RP0,0
.org 0x25D1
    LDI16 RP1,0x0008 ; blocktris.c:2417      LDI16 RP1,8
.org 0x25D5
    ADD16 RP3,RP1 ; blocktris.c:2418      ADD16 RP3,RP1
.org 0x25D7
    RET ; blocktris.c:2419      RET
.org 0x25D8
    LDI16 RP1,0x000E ; blocktris.c:2423      LDI16 RP1,14
.org 0x25DC
    SUB16 RP3,RP1 ; blocktris.c:2424      SUB16 RP3,RP1
.org 0x25DE
    LDI16 RP1,0xA000 ; blocktris.c:2425      LDI16 RP1,0xA000
.org 0x25E2
    CMP16 RP3,RP1 ; blocktris.c:2426      CMP16 RP3,RP1
.org 0x25E4
    BHS +3 ; blocktris.c:2427      BHS +3
.org 0x25E6
    JMP 0x36E3 ; blocktris.c:2428      JMP __frame_fault
.org 0x25E9
    LDI16 RP0,0x0000 ; blocktris.c:2438      LDI16 RP0,0x0000
.org 0x25ED
    LDI R1,0x00 ; blocktris.c:2439      LDI R1,0
.org 0x25F0
    STXI [RP3+1],R0 ; blocktris.c:2440      STXI [RP3+1],R0
.org 0x25F3
    LDXI R0,[RP3+1] ; blocktris.c:2442      LDXI R0,[RP3+1]
.org 0x25F6
    LDI R1,0x00 ; blocktris.c:2443      LDI R1,0
.org 0x25F9
    LDI16 RP1,0x0004 ; blocktris.c:2444      LDI16 RP1,0x0004
.org 0x25FD
    CMP16 RP0,RP1 ; blocktris.c:2445      CMP16 RP0,RP1
.org 0x25FF
    BLT +3 ; blocktris.c:2446      BLT +3
.org 0x2601
    JMP 0x270B ; blocktris.c:2447      JMP L_298
.org 0x2604
    LDI16 RP0,0x0000 ; blocktris.c:2448      LDI16 RP0,0x0000
.org 0x2608
    LDI R1,0x00 ; blocktris.c:2449      LDI R1,0
.org 0x260B
    STXI [RP3+0],R0 ; blocktris.c:2450      STXI [RP3+0],R0
.org 0x260E
    LDXI R0,[RP3+0] ; blocktris.c:2452      LDXI R0,[RP3+0]
.org 0x2611
    LDI R1,0x00 ; blocktris.c:2453      LDI R1,0
.org 0x2614
    LDI16 RP1,0x0004 ; blocktris.c:2454      LDI16 RP1,0x0004
.org 0x2618
    CMP16 RP0,RP1 ; blocktris.c:2455      CMP16 RP0,RP1
.org 0x261A
    BLT +3 ; blocktris.c:2456      BLT +3
.org 0x261C
    JMP 0x26FA ; blocktris.c:2457      JMP L_302
.org 0x261F
    LD R0,[0x84F1] ; blocktris.c:2458      LD R0,[c_6B696E64]
.org 0x2623
    LDI R1,0x00 ; blocktris.c:2459      LDI R1,0
.org 0x2626
    LDI R1,0x00 ; blocktris.c:2460      LDI R1,0
.org 0x2629
    PUSH16 RP0 ; blocktris.c:2461      PUSH16 RP0
.org 0x262B
    LD R0,[0x84F2] ; blocktris.c:2462      LD R0,[c_726F74]
.org 0x262F
    LDI R1,0x00 ; blocktris.c:2463      LDI R1,0
.org 0x2632
    LDI R1,0x00 ; blocktris.c:2464      LDI R1,0
.org 0x2635
    PUSH16 RP0 ; blocktris.c:2465      PUSH16 RP0
.org 0x2637
    LDXI R0,[RP3+0] ; blocktris.c:2466      LDXI R0,[RP3+0]
.org 0x263A
    LDI R1,0x00 ; blocktris.c:2467      LDI R1,0
.org 0x263D
    LDI R1,0x00 ; blocktris.c:2468      LDI R1,0
.org 0x2640
    PUSH16 RP0 ; blocktris.c:2469      PUSH16 RP0
.org 0x2642
    LDXI R0,[RP3+1] ; blocktris.c:2470      LDXI R0,[RP3+1]
.org 0x2645
    LDI R1,0x00 ; blocktris.c:2471      LDI R1,0
.org 0x2648
    LDI R1,0x00 ; blocktris.c:2472      LDI R1,0
.org 0x264B
    PUSH16 RP0 ; blocktris.c:2473      PUSH16 RP0
.org 0x264D
    CALL 0x1ED2 ; blocktris.c:2474      CALL c_6269745F6174
.org 0x2650
    ADJSP +8 ; blocktris.c:2475      ADJSP +8
.org 0x2652
    OR R0,R1 ; blocktris.c:2476      OR R0,R1
.org 0x2654
    BNE +3 ; blocktris.c:2477      BNE +3
.org 0x2656
    JMP 0x26E9 ; blocktris.c:2478      JMP L_303
.org 0x2659
    LD16 RP0,[0x8507] ; blocktris.c:2479      LD16 RP0,[c_7079]
.org 0x265D
    LDXI R2,[RP3+1] ; blocktris.c:2480      LDXI R2,[RP3+1]
.org 0x2660
    LDI R3,0x00 ; blocktris.c:2481      LDI R3,0
.org 0x2663
    ADD16 RP0,RP1 ; blocktris.c:2482      ADD16 RP0,RP1
.org 0x2665
    STXI16 [RP3+7],RP0 ; blocktris.c:2483      STXI16 [RP3+7],RP0
.org 0x2668
    LD16 RP0,[0x8505] ; blocktris.c:2484      LD16 RP0,[c_7078]
.org 0x266C
    LDXI R2,[RP3+0] ; blocktris.c:2485      LDXI R2,[RP3+0]
.org 0x266F
    LDI R3,0x00 ; blocktris.c:2486      LDI R3,0
.org 0x2672
    ADD16 RP0,RP1 ; blocktris.c:2487      ADD16 RP0,RP1
.org 0x2674
    STXI16 [RP3+9],RP0 ; blocktris.c:2488      STXI16 [RP3+9],RP0
.org 0x2677
    LDXI16 RP0,[RP3+7] ; blocktris.c:2489      LDXI16 RP0,[RP3+7]
.org 0x267A
    LDI16 RP1,0x0000 ; blocktris.c:2490      LDI16 RP1,0x0000
.org 0x267E
    CMP16 RP0,RP1 ; blocktris.c:2491      CMP16 RP0,RP1
.org 0x2680
    BLT +3 ; blocktris.c:2492      BLT +3
.org 0x2682
    JMP 0x26B7 ; blocktris.c:2493      JMP L_306
.org 0x2685
    LDI16 RP0,0x0002 ; blocktris.c:2494      LDI16 RP0,0x0002
.org 0x2689
    LDI R1,0x00 ; blocktris.c:2495      LDI R1,0
.org 0x268C
    ST [0x84F5],R0 ; blocktris.c:2496      ST [c_7374617465+0],R0
.org 0x2690
    CALL 0x1A74 ; blocktris.c:2497      CALL c_73696C656E6365
.org 0x2693
    LDI16 RP0,0x0017 ; blocktris.c:2498      LDI16 RP0,0x0017
.org 0x2697
    LDI R1,0x00 ; blocktris.c:2499      LDI R1,0
.org 0x269A
    PUSH16 RP0 ; blocktris.c:2500      PUSH16 RP0
.org 0x269C
    LDI16 RP0,0x001B ; blocktris.c:2501      LDI16 RP0,0x001B
.org 0x26A0
    LDI R1,0x00 ; blocktris.c:2502      LDI R1,0
.org 0x26A3
    PUSH16 RP0 ; blocktris.c:2503      PUSH16 RP0
.org 0x26A5
    LDI16 RP0,0x3775 ; blocktris.c:2504      LDI16 RP0,str_2
.org 0x26A9
    PUSH16 RP0 ; blocktris.c:2505      PUSH16 RP0
.org 0x26AB
    CALL 0x12B5 ; blocktris.c:2506      CALL c_746578745F6174
.org 0x26AE
    ADJSP +6 ; blocktris.c:2507      ADJSP +6
.org 0x26B0
    LDI16 RP0,0x0000 ; blocktris.c:2508      LDI16 RP0,0
.org 0x26B4
    JMP 0x29C8 ; blocktris.c:2509      JMP L_284
.org 0x26B7
    LDI16 RP0,0x835A ; blocktris.c:2512      LDI16 RP0,c_626F617264
.org 0x26BB
    PUSH16 RP0 ; blocktris.c:2513      PUSH16 RP0
.org 0x26BD
    LDXI16 RP0,[RP3+7] ; blocktris.c:2514      LDXI16 RP0,[RP3+7]
.org 0x26C0
    LDI16 RP1,0x000A ; blocktris.c:2515      LDI16 RP1,0x000A
.org 0x26C4
    CALL 0x36E6 ; blocktris.c:2516      CALL __mul
.org 0x26C7
    LDXI16 RP1,[RP3+9] ; blocktris.c:2517      LDXI16 RP1,[RP3+9]
.org 0x26CA
    ADD16 RP0,RP1 ; blocktris.c:2518      ADD16 RP0,RP1
.org 0x26CC
    MOV16 RP1,RP0 ; blocktris.c:2519      MOV16 RP1,RP0
.org 0x26CE
    POP16 RP0 ; blocktris.c:2520      POP16 RP0
.org 0x26D0
    ADD16 RP0,RP1 ; blocktris.c:2521      ADD16 RP0,RP1
.org 0x26D2
    PUSH16 RP0 ; blocktris.c:2522      PUSH16 RP0
.org 0x26D4
    LD R0,[0x84F1] ; blocktris.c:2523      LD R0,[c_6B696E64]
.org 0x26D8
    LDI R1,0x00 ; blocktris.c:2524      LDI R1,0
.org 0x26DB
    INC16 RP0 ; blocktris.c:2525      INC16 RP0
.org 0x26DD
    INC16 RP0 ; blocktris.c:2526      INC16 RP0
.org 0x26DF
    LDI R1,0x00 ; blocktris.c:2527      LDI R1,0
.org 0x26E2
    LDI R1,0x00 ; blocktris.c:2528      LDI R1,0
.org 0x26E5
    POP16 RP1 ; blocktris.c:2529      POP16 RP1
.org 0x26E7
    STX [RP1],R0 ; blocktris.c:2530      STX [RP1],R0
.org 0x26E9
    LDXI R0,[RP3+0] ; blocktris.c:2534      LDXI R0,[RP3+0]
.org 0x26EC
    LDI R1,0x00 ; blocktris.c:2535      LDI R1,0
.org 0x26EF
    INC16 RP0 ; blocktris.c:2536      INC16 RP0
.org 0x26F1
    LDI R1,0x00 ; blocktris.c:2537      LDI R1,0
.org 0x26F4
    STXI [RP3+0],R0 ; blocktris.c:2538      STXI [RP3+0],R0
.org 0x26F7
    JMP 0x260E ; blocktris.c:2539      JMP L_300
.org 0x26FA
    LDXI R0,[RP3+1] ; blocktris.c:2543      LDXI R0,[RP3+1]
.org 0x26FD
    LDI R1,0x00 ; blocktris.c:2544      LDI R1,0
.org 0x2700
    INC16 RP0 ; blocktris.c:2545      INC16 RP0
.org 0x2702
    LDI R1,0x00 ; blocktris.c:2546      LDI R1,0
.org 0x2705
    STXI [RP3+1],R0 ; blocktris.c:2547      STXI [RP3+1],R0
.org 0x2708
    JMP 0x25F3 ; blocktris.c:2548      JMP L_296
.org 0x270B
    LDI16 RP0,0x0000 ; blocktris.c:2551      LDI16 RP0,0x0000
.org 0x270F
    LDI R1,0x00 ; blocktris.c:2552      LDI R1,0
.org 0x2712
    STXI [RP3+4],R0 ; blocktris.c:2553      STXI [RP3+4],R0
.org 0x2715
    LDI16 RP0,0x0013 ; blocktris.c:2554      LDI16 RP0,0x0013
.org 0x2719
    STXI16 [RP3+5],RP0 ; blocktris.c:2555      STXI16 [RP3+5],RP0
.org 0x271C
    LDXI16 RP0,[RP3+5] ; blocktris.c:2557      LDXI16 RP0,[RP3+5]
.org 0x271F
    LDI16 RP1,0x0000 ; blocktris.c:2558      LDI16 RP1,0x0000
.org 0x2723
    CMP16 RP0,RP1 ; blocktris.c:2559      CMP16 RP0,RP1
.org 0x2725
    BGE +3 ; blocktris.c:2560      BGE +3
.org 0x2727
    JMP 0x28A3 ; blocktris.c:2561      JMP L_312
.org 0x272A
    LDI16 RP0,0x0001 ; blocktris.c:2562      LDI16 RP0,0x0001
.org 0x272E
    LDI R1,0x00 ; blocktris.c:2563      LDI R1,0
.org 0x2731
    STXI [RP3+3],R0 ; blocktris.c:2564      STXI [RP3+3],R0
.org 0x2734
    LDI16 RP0,0x0000 ; blocktris.c:2565      LDI16 RP0,0x0000
.org 0x2738
    LDI R1,0x00 ; blocktris.c:2566      LDI R1,0
.org 0x273B
    STXI [RP3+2],R0 ; blocktris.c:2567      STXI [RP3+2],R0
.org 0x273E
    LDXI R0,[RP3+2] ; blocktris.c:2569      LDXI R0,[RP3+2]
.org 0x2741
    LDI R1,0x00 ; blocktris.c:2570      LDI R1,0
.org 0x2744
    LDI16 RP1,0x000A ; blocktris.c:2571      LDI16 RP1,0x000A
.org 0x2748
    CMP16 RP0,RP1 ; blocktris.c:2572      CMP16 RP0,RP1
.org 0x274A
    BLT +3 ; blocktris.c:2573      BLT +3
.org 0x274C
    JMP 0x279E ; blocktris.c:2574      JMP L_317
.org 0x274F
    LDI16 RP0,0x835A ; blocktris.c:2575      LDI16 RP0,c_626F617264
.org 0x2753
    PUSH16 RP0 ; blocktris.c:2576      PUSH16 RP0
.org 0x2755
    LDXI16 RP0,[RP3+5] ; blocktris.c:2577      LDXI16 RP0,[RP3+5]
.org 0x2758
    LDI16 RP1,0x000A ; blocktris.c:2578      LDI16 RP1,0x000A
.org 0x275C
    CALL 0x36E6 ; blocktris.c:2579      CALL __mul
.org 0x275F
    LDXI R2,[RP3+2] ; blocktris.c:2580      LDXI R2,[RP3+2]
.org 0x2762
    LDI R3,0x00 ; blocktris.c:2581      LDI R3,0
.org 0x2765
    ADD16 RP0,RP1 ; blocktris.c:2582      ADD16 RP0,RP1
.org 0x2767
    MOV16 RP1,RP0 ; blocktris.c:2583      MOV16 RP1,RP0
.org 0x2769
    POP16 RP0 ; blocktris.c:2584      POP16 RP0
.org 0x276B
    ADD16 RP0,RP1 ; blocktris.c:2585      ADD16 RP0,RP1
.org 0x276D
    LDX R0,[RP0] ; blocktris.c:2586      LDX R0,[RP0]
.org 0x276F
    LDI R1,0x00 ; blocktris.c:2587      LDI R1,0
.org 0x2772
    OR R0,R1 ; blocktris.c:2588      OR R0,R1
.org 0x2774
    LDI16 RP0,0x0000 ; blocktris.c:2589      LDI16 RP0,0
.org 0x2778
    BNE +2 ; blocktris.c:2590      BNE +2
.org 0x277A
    INC16 RP0 ; blocktris.c:2591      INC16 RP0
.org 0x277C
    OR R0,R1 ; blocktris.c:2592      OR R0,R1
.org 0x277E
    BNE +3 ; blocktris.c:2593      BNE +3
.org 0x2780
    JMP 0x278D ; blocktris.c:2594      JMP L_318
.org 0x2783
    LDI16 RP0,0x0000 ; blocktris.c:2595      LDI16 RP0,0x0000
.org 0x2787
    LDI R1,0x00 ; blocktris.c:2596      LDI R1,0
.org 0x278A
    STXI [RP3+3],R0 ; blocktris.c:2597      STXI [RP3+3],R0
.org 0x278D
    LDXI R0,[RP3+2] ; blocktris.c:2600      LDXI R0,[RP3+2]
.org 0x2790
    LDI R1,0x00 ; blocktris.c:2601      LDI R1,0
.org 0x2793
    INC16 RP0 ; blocktris.c:2602      INC16 RP0
.org 0x2795
    LDI R1,0x00 ; blocktris.c:2603      LDI R1,0
.org 0x2798
    STXI [RP3+2],R0 ; blocktris.c:2604      STXI [RP3+2],R0
.org 0x279B
    JMP 0x273E ; blocktris.c:2605      JMP L_315
.org 0x279E
    LDXI R0,[RP3+3] ; blocktris.c:2608      LDXI R0,[RP3+3]
.org 0x27A1
    LDI R1,0x00 ; blocktris.c:2609      LDI R1,0
.org 0x27A4
    OR R0,R1 ; blocktris.c:2610      OR R0,R1
.org 0x27A6
    BNE +3 ; blocktris.c:2611      BNE +3
.org 0x27A8
    JMP 0x2898 ; blocktris.c:2612      JMP L_320
.org 0x27AB
    LDXI R0,[RP3+4] ; blocktris.c:2613      LDXI R0,[RP3+4]
.org 0x27AE
    LDI R1,0x00 ; blocktris.c:2614      LDI R1,0
.org 0x27B1
    INC16 RP0 ; blocktris.c:2615      INC16 RP0
.org 0x27B3
    LDI R1,0x00 ; blocktris.c:2616      LDI R1,0
.org 0x27B6
    STXI [RP3+4],R0 ; blocktris.c:2617      STXI [RP3+4],R0
.org 0x27B9
    LDXI16 RP0,[RP3+5] ; blocktris.c:2618      LDXI16 RP0,[RP3+5]
.org 0x27BC
    STXI16 [RP3+7],RP0 ; blocktris.c:2619      STXI16 [RP3+7],RP0
.org 0x27BF
    LDXI16 RP0,[RP3+7] ; blocktris.c:2621      LDXI16 RP0,[RP3+7]
.org 0x27C2
    LDI16 RP1,0x0000 ; blocktris.c:2622      LDI16 RP1,0x0000
.org 0x27C6
    CMP16 RP0,RP1 ; blocktris.c:2623      CMP16 RP0,RP1
.org 0x27C8
    BGT +3 ; blocktris.c:2624      BGT +3
.org 0x27CA
    JMP 0x2850 ; blocktris.c:2625      JMP L_326
.org 0x27CD
    LDI16 RP0,0x0000 ; blocktris.c:2626      LDI16 RP0,0x0000
.org 0x27D1
    LDI R1,0x00 ; blocktris.c:2627      LDI R1,0
.org 0x27D4
    STXI [RP3+2],R0 ; blocktris.c:2628      STXI [RP3+2],R0
.org 0x27D7
    LDXI R0,[RP3+2] ; blocktris.c:2630      LDXI R0,[RP3+2]
.org 0x27DA
    LDI R1,0x00 ; blocktris.c:2631      LDI R1,0
.org 0x27DD
    LDI16 RP1,0x000A ; blocktris.c:2632      LDI16 RP1,0x000A
.org 0x27E1
    CMP16 RP0,RP1 ; blocktris.c:2633      CMP16 RP0,RP1
.org 0x27E3
    BLT +3 ; blocktris.c:2634      BLT +3
.org 0x27E5
    JMP 0x2845 ; blocktris.c:2635      JMP L_330
.org 0x27E8
    LDI16 RP0,0x835A ; blocktris.c:2636      LDI16 RP0,c_626F617264
.org 0x27EC
    PUSH16 RP0 ; blocktris.c:2637      PUSH16 RP0
.org 0x27EE
    LDXI16 RP0,[RP3+7] ; blocktris.c:2638      LDXI16 RP0,[RP3+7]
.org 0x27F1
    LDI16 RP1,0x000A ; blocktris.c:2639      LDI16 RP1,0x000A
.org 0x27F5
    CALL 0x36E6 ; blocktris.c:2640      CALL __mul
.org 0x27F8
    LDXI R2,[RP3+2] ; blocktris.c:2641      LDXI R2,[RP3+2]
.org 0x27FB
    LDI R3,0x00 ; blocktris.c:2642      LDI R3,0
.org 0x27FE
    ADD16 RP0,RP1 ; blocktris.c:2643      ADD16 RP0,RP1
.org 0x2800
    MOV16 RP1,RP0 ; blocktris.c:2644      MOV16 RP1,RP0
.org 0x2802
    POP16 RP0 ; blocktris.c:2645      POP16 RP0
.org 0x2804
    ADD16 RP0,RP1 ; blocktris.c:2646      ADD16 RP0,RP1
.org 0x2806
    PUSH16 RP0 ; blocktris.c:2647      PUSH16 RP0
.org 0x2808
    LDI16 RP0,0x835A ; blocktris.c:2648      LDI16 RP0,c_626F617264
.org 0x280C
    PUSH16 RP0 ; blocktris.c:2649      PUSH16 RP0
.org 0x280E
    LDXI16 RP0,[RP3+7] ; blocktris.c:2650      LDXI16 RP0,[RP3+7]
.org 0x2811
    DEC16 RP0 ; blocktris.c:2651      DEC16 RP0
.org 0x2813
    LDI16 RP1,0x000A ; blocktris.c:2652      LDI16 RP1,0x000A
.org 0x2817
    CALL 0x36E6 ; blocktris.c:2653      CALL __mul
.org 0x281A
    LDXI R2,[RP3+2] ; blocktris.c:2654      LDXI R2,[RP3+2]
.org 0x281D
    LDI R3,0x00 ; blocktris.c:2655      LDI R3,0
.org 0x2820
    ADD16 RP0,RP1 ; blocktris.c:2656      ADD16 RP0,RP1
.org 0x2822
    MOV16 RP1,RP0 ; blocktris.c:2657      MOV16 RP1,RP0
.org 0x2824
    POP16 RP0 ; blocktris.c:2658      POP16 RP0
.org 0x2826
    ADD16 RP0,RP1 ; blocktris.c:2659      ADD16 RP0,RP1
.org 0x2828
    LDX R0,[RP0] ; blocktris.c:2660      LDX R0,[RP0]
.org 0x282A
    LDI R1,0x00 ; blocktris.c:2661      LDI R1,0
.org 0x282D
    LDI R1,0x00 ; blocktris.c:2662      LDI R1,0
.org 0x2830
    POP16 RP1 ; blocktris.c:2663      POP16 RP1
.org 0x2832
    STX [RP1],R0 ; blocktris.c:2664      STX [RP1],R0
.org 0x2834
    LDXI R0,[RP3+2] ; blocktris.c:2666      LDXI R0,[RP3+2]
.org 0x2837
    LDI R1,0x00 ; blocktris.c:2667      LDI R1,0
.org 0x283A
    INC16 RP0 ; blocktris.c:2668      INC16 RP0
.org 0x283C
    LDI R1,0x00 ; blocktris.c:2669      LDI R1,0
.org 0x283F
    STXI [RP3+2],R0 ; blocktris.c:2670      STXI [RP3+2],R0
.org 0x2842
    JMP 0x27D7 ; blocktris.c:2671      JMP L_328
.org 0x2845
    LDXI16 RP0,[RP3+7] ; blocktris.c:2675      LDXI16 RP0,[RP3+7]
.org 0x2848
    DEC16 RP0 ; blocktris.c:2676      DEC16 RP0
.org 0x284A
    STXI16 [RP3+7],RP0 ; blocktris.c:2677      STXI16 [RP3+7],RP0
.org 0x284D
    JMP 0x27BF ; blocktris.c:2678      JMP L_324
.org 0x2850
    LDI16 RP0,0x0000 ; blocktris.c:2681      LDI16 RP0,0x0000
.org 0x2854
    LDI R1,0x00 ; blocktris.c:2682      LDI R1,0
.org 0x2857
    STXI [RP3+2],R0 ; blocktris.c:2683      STXI [RP3+2],R0
.org 0x285A
    LDXI R0,[RP3+2] ; blocktris.c:2685      LDXI R0,[RP3+2]
.org 0x285D
    LDI R1,0x00 ; blocktris.c:2686      LDI R1,0
.org 0x2860
    LDI16 RP1,0x000A ; blocktris.c:2687      LDI16 RP1,0x000A
.org 0x2864
    CMP16 RP0,RP1 ; blocktris.c:2688      CMP16 RP0,RP1
.org 0x2866
    BLT +3 ; blocktris.c:2689      BLT +3
.org 0x2868
    JMP 0x2895 ; blocktris.c:2690      JMP L_334
.org 0x286B
    LDI16 RP0,0x835A ; blocktris.c:2691      LDI16 RP0,c_626F617264
.org 0x286F
    LDXI R2,[RP3+2] ; blocktris.c:2692      LDXI R2,[RP3+2]
.org 0x2872
    LDI R3,0x00 ; blocktris.c:2693      LDI R3,0
.org 0x2875
    ADD16 RP0,RP1 ; blocktris.c:2694      ADD16 RP0,RP1
.org 0x2877
    PUSH16 RP0 ; blocktris.c:2695      PUSH16 RP0
.org 0x2879
    LDI16 RP0,0x0000 ; blocktris.c:2696      LDI16 RP0,0x0000
.org 0x287D
    LDI R1,0x00 ; blocktris.c:2697      LDI R1,0
.org 0x2880
    POP16 RP1 ; blocktris.c:2698      POP16 RP1
.org 0x2882
    STX [RP1],R0 ; blocktris.c:2699      STX [RP1],R0
.org 0x2884
    LDXI R0,[RP3+2] ; blocktris.c:2701      LDXI R0,[RP3+2]
.org 0x2887
    LDI R1,0x00 ; blocktris.c:2702      LDI R1,0
.org 0x288A
    INC16 RP0 ; blocktris.c:2703      INC16 RP0
.org 0x288C
    LDI R1,0x00 ; blocktris.c:2704      LDI R1,0
.org 0x288F
    STXI [RP3+2],R0 ; blocktris.c:2705      STXI [RP3+2],R0
.org 0x2892
    JMP 0x285A ; blocktris.c:2706      JMP L_332
.org 0x2895
    JMP 0x28A0 ; blocktris.c:2710      JMP L_321
.org 0x2898
    LDXI16 RP0,[RP3+5] ; blocktris.c:2712      LDXI16 RP0,[RP3+5]
.org 0x289B
    DEC16 RP0 ; blocktris.c:2713      DEC16 RP0
.org 0x289D
    STXI16 [RP3+5],RP0 ; blocktris.c:2714      STXI16 [RP3+5],RP0
.org 0x28A0
    JMP 0x271C ; blocktris.c:2718      JMP L_310
.org 0x28A3
    LDXI R0,[RP3+4] ; blocktris.c:2721      LDXI R0,[RP3+4]
.org 0x28A6
    LDI R1,0x00 ; blocktris.c:2722      LDI R1,0
.org 0x28A9
    OR R0,R1 ; blocktris.c:2723      OR R0,R1
.org 0x28AB
    BNE +3 ; blocktris.c:2724      BNE +3
.org 0x28AD
    JMP 0x29B0 ; blocktris.c:2725      JMP L_335
.org 0x28B0
    LD16 RP0,[0x8501] ; blocktris.c:2726      LD16 RP0,[c_6C696E6573]
.org 0x28B4
    LDXI R2,[RP3+4] ; blocktris.c:2727      LDXI R2,[RP3+4]
.org 0x28B7
    LDI R3,0x00 ; blocktris.c:2728      LDI R3,0
.org 0x28BA
    ADD16 RP0,RP1 ; blocktris.c:2729      ADD16 RP0,RP1
.org 0x28BC
    ST16 [0x8501],RP0 ; blocktris.c:2730      ST16 [c_6C696E6573+0],RP0
.org 0x28C0
    LDXI R0,[RP3+4] ; blocktris.c:2731      LDXI R0,[RP3+4]
.org 0x28C3
    LDI R1,0x00 ; blocktris.c:2732      LDI R1,0
.org 0x28C6
    LDI16 RP1,0x0001 ; blocktris.c:2733      LDI16 RP1,0x0001
.org 0x28CA
    CMP16 RP0,RP1 ; blocktris.c:2734      CMP16 RP0,RP1
.org 0x28CC
    BEQ +3 ; blocktris.c:2735      BEQ +3
.org 0x28CE
    JMP 0x28E9 ; blocktris.c:2736      JMP L_338
.org 0x28D1
    LDI16 RP0,0x0028 ; blocktris.c:2737      LDI16 RP0,0x0028
.org 0x28D5
    LD R2,[0x84F6] ; blocktris.c:2738      LD R2,[c_6C6576656C]
.org 0x28D9
    LDI R3,0x00 ; blocktris.c:2739      LDI R3,0
.org 0x28DC
    CALL 0x36E6 ; blocktris.c:2740      CALL __mul
.org 0x28DF
    PUSH16 RP0 ; blocktris.c:2741      PUSH16 RP0
.org 0x28E1
    CALL 0x256D ; blocktris.c:2742      CALL c_6164645F73636F7265
.org 0x28E4
    ADJSP +2 ; blocktris.c:2743      ADJSP +2
.org 0x28E6
    JMP 0x2950 ; blocktris.c:2744      JMP L_339
.org 0x28E9
    LDXI R0,[RP3+4] ; blocktris.c:2746      LDXI R0,[RP3+4]
.org 0x28EC
    LDI R1,0x00 ; blocktris.c:2747      LDI R1,0
.org 0x28EF
    LDI16 RP1,0x0002 ; blocktris.c:2748      LDI16 RP1,0x0002
.org 0x28F3
    CMP16 RP0,RP1 ; blocktris.c:2749      CMP16 RP0,RP1
.org 0x28F5
    BEQ +3 ; blocktris.c:2750      BEQ +3
.org 0x28F7
    JMP 0x2912 ; blocktris.c:2751      JMP L_340
.org 0x28FA
    LDI16 RP0,0x0064 ; blocktris.c:2752      LDI16 RP0,0x0064
.org 0x28FE
    LD R2,[0x84F6] ; blocktris.c:2753      LD R2,[c_6C6576656C]
.org 0x2902
    LDI R3,0x00 ; blocktris.c:2754      LDI R3,0
.org 0x2905
    CALL 0x36E6 ; blocktris.c:2755      CALL __mul
.org 0x2908
    PUSH16 RP0 ; blocktris.c:2756      PUSH16 RP0
.org 0x290A
    CALL 0x256D ; blocktris.c:2757      CALL c_6164645F73636F7265
.org 0x290D
    ADJSP +2 ; blocktris.c:2758      ADJSP +2
.org 0x290F
    JMP 0x2950 ; blocktris.c:2759      JMP L_341
.org 0x2912
    LDXI R0,[RP3+4] ; blocktris.c:2761      LDXI R0,[RP3+4]
.org 0x2915
    LDI R1,0x00 ; blocktris.c:2762      LDI R1,0
.org 0x2918
    LDI16 RP1,0x0003 ; blocktris.c:2763      LDI16 RP1,0x0003
.org 0x291C
    CMP16 RP0,RP1 ; blocktris.c:2764      CMP16 RP0,RP1
.org 0x291E
    BEQ +3 ; blocktris.c:2765      BEQ +3
.org 0x2920
    JMP 0x293B ; blocktris.c:2766      JMP L_342
.org 0x2923
    LDI16 RP0,0x012C ; blocktris.c:2767      LDI16 RP0,0x012C
.org 0x2927
    LD R2,[0x84F6] ; blocktris.c:2768      LD R2,[c_6C6576656C]
.org 0x292B
    LDI R3,0x00 ; blocktris.c:2769      LDI R3,0
.org 0x292E
    CALL 0x36E6 ; blocktris.c:2770      CALL __mul
.org 0x2931
    PUSH16 RP0 ; blocktris.c:2771      PUSH16 RP0
.org 0x2933
    CALL 0x256D ; blocktris.c:2772      CALL c_6164645F73636F7265
.org 0x2936
    ADJSP +2 ; blocktris.c:2773      ADJSP +2
.org 0x2938
    JMP 0x2950 ; blocktris.c:2774      JMP L_343
.org 0x293B
    LDI16 RP0,0x04B0 ; blocktris.c:2776      LDI16 RP0,0x04B0
.org 0x293F
    LD R2,[0x84F6] ; blocktris.c:2777      LD R2,[c_6C6576656C]
.org 0x2943
    LDI R3,0x00 ; blocktris.c:2778      LDI R3,0
.org 0x2946
    CALL 0x36E6 ; blocktris.c:2779      CALL __mul
.org 0x2949
    PUSH16 RP0 ; blocktris.c:2780      PUSH16 RP0
.org 0x294B
    CALL 0x256D ; blocktris.c:2781      CALL c_6164645F73636F7265
.org 0x294E
    ADJSP +2 ; blocktris.c:2782      ADJSP +2
.org 0x2950
    LD R0,[0x84F6] ; blocktris.c:2786      LD R0,[c_6C6576656C]
.org 0x2954
    LDI R1,0x00 ; blocktris.c:2787      LDI R1,0
.org 0x2957
    LDI16 RP1,0x0014 ; blocktris.c:2788      LDI16 RP1,0x0014
.org 0x295B
    CMP16 RP0,RP1 ; blocktris.c:2789      CMP16 RP0,RP1
.org 0x295D
    BLT +3 ; blocktris.c:2790      BLT +3
.org 0x295F
    JMP 0x299F ; blocktris.c:2791      JMP L_344
.org 0x2962
    LD16 RP0,[0x8501] ; blocktris.c:2792      LD16 RP0,[c_6C696E6573]
.org 0x2966
    LDI16 RP1,0x000A ; blocktris.c:2793      LDI16 RP1,0x000A
.org 0x296A
    CALL 0x3720 ; blocktris.c:2794      CALL __udiv
.org 0x296D
    INC16 RP0 ; blocktris.c:2795      INC16 RP0
.org 0x296F
    LDI16 RP1,0x0014 ; blocktris.c:2796      LDI16 RP1,0x0014
.org 0x2973
    CMP16 RP0,RP1 ; blocktris.c:2797      CMP16 RP0,RP1
.org 0x2975
    BHI +3 ; blocktris.c:2798      BHI +3
.org 0x2977
    JMP 0x2988 ; blocktris.c:2799      JMP L_347
.org 0x297A
    LDI16 RP0,0x0014 ; blocktris.c:2800      LDI16 RP0,0x0014
.org 0x297E
    LDI R1,0x00 ; blocktris.c:2801      LDI R1,0
.org 0x2981
    ST [0x84F6],R0 ; blocktris.c:2802      ST [c_6C6576656C+0],R0
.org 0x2985
    JMP 0x299F ; blocktris.c:2803      JMP L_348
.org 0x2988
    LD16 RP0,[0x8501] ; blocktris.c:2805      LD16 RP0,[c_6C696E6573]
.org 0x298C
    LDI16 RP1,0x000A ; blocktris.c:2806      LDI16 RP1,0x000A
.org 0x2990
    CALL 0x3720 ; blocktris.c:2807      CALL __udiv
.org 0x2993
    INC16 RP0 ; blocktris.c:2808      INC16 RP0
.org 0x2995
    LDI R1,0x00 ; blocktris.c:2809      LDI R1,0
.org 0x2998
    LDI R1,0x00 ; blocktris.c:2810      LDI R1,0
.org 0x299B
    ST [0x84F6],R0 ; blocktris.c:2811      ST [c_6C6576656C+0],R0
.org 0x299F
    LDI16 RP0,0x0003 ; blocktris.c:2815      LDI16 RP0,0x0003
.org 0x29A3
    LDI R1,0x00 ; blocktris.c:2816      LDI R1,0
.org 0x29A6
    PUSH16 RP0 ; blocktris.c:2817      PUSH16 RP0
.org 0x29A8
    CALL 0x1AD7 ; blocktris.c:2818      CALL c_656666656374
.org 0x29AB
    ADJSP +2 ; blocktris.c:2819      ADJSP +2
.org 0x29AD
    JMP 0x29BE ; blocktris.c:2821      JMP L_336
.org 0x29B0
    LDI16 RP0,0x0002 ; blocktris.c:2823      LDI16 RP0,0x0002
.org 0x29B4
    LDI R1,0x00 ; blocktris.c:2824      LDI R1,0
.org 0x29B7
    PUSH16 RP0 ; blocktris.c:2825      PUSH16 RP0
.org 0x29B9
    CALL 0x1AD7 ; blocktris.c:2826      CALL c_656666656374
.org 0x29BC
    ADJSP +2 ; blocktris.c:2827      ADJSP +2
.org 0x29BE
    CALL 0x2101 ; blocktris.c:2829      CALL c_687564
.org 0x29C1
    CALL 0x249A ; blocktris.c:2830      CALL c_737061776E
.org 0x29C4
    LDI16 RP0,0x0000 ; blocktris.c:2832      LDI16 RP0,0
.org 0x29C8
    LDI16 RP1,0x000E ; blocktris.c:2834      LDI16 RP1,14
.org 0x29CC
    ADD16 RP3,RP1 ; blocktris.c:2835      ADD16 RP3,RP1
.org 0x29CE
    RET ; blocktris.c:2836      RET
.org 0x29CF
    LDI16 RP1,0x000C ; blocktris.c:2840      LDI16 RP1,12
.org 0x29D3
    SUB16 RP3,RP1 ; blocktris.c:2841      SUB16 RP3,RP1
.org 0x29D5
    LDI16 RP1,0xA000 ; blocktris.c:2842      LDI16 RP1,0xA000
.org 0x29D9
    CMP16 RP3,RP1 ; blocktris.c:2843      CMP16 RP3,RP1
.org 0x29DB
    BHS +3 ; blocktris.c:2844      BHS +3
.org 0x29DD
    JMP 0x36E3 ; blocktris.c:2845      JMP __frame_fault
.org 0x29E0
    LD16 RP0,[0x8505] ; blocktris.c:2847      LD16 RP0,[c_7078]
.org 0x29E4
    PUSH16 RP0 ; blocktris.c:2848      PUSH16 RP0
.org 0x29E6
    LD16 RP0,[0x8507] ; blocktris.c:2849      LD16 RP0,[c_7079]
.org 0x29EA
    INC16 RP0 ; blocktris.c:2850      INC16 RP0
.org 0x29EC
    PUSH16 RP0 ; blocktris.c:2851      PUSH16 RP0
.org 0x29EE
    LD R0,[0x84F2] ; blocktris.c:2852      LD R0,[c_726F74]
.org 0x29F2
    LDI R1,0x00 ; blocktris.c:2853      LDI R1,0
.org 0x29F5
    LDI R1,0x00 ; blocktris.c:2854      LDI R1,0
.org 0x29F8
    PUSH16 RP0 ; blocktris.c:2855      PUSH16 RP0
.org 0x29FA
    CALL 0x1F5E ; blocktris.c:2856      CALL c_66697473
.org 0x29FD
    ADJSP +6 ; blocktris.c:2857      ADJSP +6
.org 0x29FF
    OR R0,R1 ; blocktris.c:2858      OR R0,R1
.org 0x2A01
    BNE +3 ; blocktris.c:2859      BNE +3
.org 0x2A03
    JMP 0x2A13 ; blocktris.c:2860      JMP L_352
.org 0x2A06
    LD16 RP0,[0x8507] ; blocktris.c:2861      LD16 RP0,[c_7079]
.org 0x2A0A
    INC16 RP0 ; blocktris.c:2862      INC16 RP0
.org 0x2A0C
    ST16 [0x8507],RP0 ; blocktris.c:2863      ST16 [c_7079+0],RP0
.org 0x2A10
    JMP 0x2A16 ; blocktris.c:2864      JMP L_353
.org 0x2A13
    CALL 0x25D8 ; blocktris.c:2866      CALL c_6C6F636B
.org 0x2A16
    LDI16 RP0,0x0000 ; blocktris.c:2869      LDI16 RP0,0
.org 0x2A1A
    LDI16 RP1,0x000C ; blocktris.c:2871      LDI16 RP1,12
.org 0x2A1E
    ADD16 RP3,RP1 ; blocktris.c:2872      ADD16 RP3,RP1
.org 0x2A20
    RET ; blocktris.c:2873      RET
.org 0x2A21
    LDI16 RP1,0x000C ; blocktris.c:2877      LDI16 RP1,12
.org 0x2A25
    SUB16 RP3,RP1 ; blocktris.c:2878      SUB16 RP3,RP1
.org 0x2A27
    LDI16 RP1,0xA000 ; blocktris.c:2879      LDI16 RP1,0xA000
.org 0x2A2B
    CMP16 RP3,RP1 ; blocktris.c:2880      CMP16 RP3,RP1
.org 0x2A2D
    BHS +3 ; blocktris.c:2881      BHS +3
.org 0x2A2F
    JMP 0x36E3 ; blocktris.c:2882      JMP __frame_fault
.org 0x2A32
    LD R0,[0x84F2] ; blocktris.c:2885      LD R0,[c_726F74]
.org 0x2A36
    LDI R1,0x00 ; blocktris.c:2886      LDI R1,0
.org 0x2A39
    INC16 RP0 ; blocktris.c:2887      INC16 RP0
.org 0x2A3B
    LDI16 RP1,0x0003 ; blocktris.c:2888      LDI16 RP1,0x0003
.org 0x2A3F
    AND R0,R2 ; blocktris.c:2889      AND R0,R2
.org 0x2A41
    AND R1,R3 ; blocktris.c:2890      AND R1,R3
.org 0x2A43
    LDI R1,0x00 ; blocktris.c:2891      LDI R1,0
.org 0x2A46
    LDI R1,0x00 ; blocktris.c:2892      LDI R1,0
.org 0x2A49
    STXI [RP3+0],R0 ; blocktris.c:2893      STXI [RP3+0],R0
.org 0x2A4C
    LD16 RP0,[0x8505] ; blocktris.c:2894      LD16 RP0,[c_7078]
.org 0x2A50
    PUSH16 RP0 ; blocktris.c:2895      PUSH16 RP0
.org 0x2A52
    LD16 RP0,[0x8507] ; blocktris.c:2896      LD16 RP0,[c_7079]
.org 0x2A56
    PUSH16 RP0 ; blocktris.c:2897      PUSH16 RP0
.org 0x2A58
    LDXI R0,[RP3+0] ; blocktris.c:2898      LDXI R0,[RP3+0]
.org 0x2A5B
    LDI R1,0x00 ; blocktris.c:2899      LDI R1,0
.org 0x2A5E
    LDI R1,0x00 ; blocktris.c:2900      LDI R1,0
.org 0x2A61
    PUSH16 RP0 ; blocktris.c:2901      PUSH16 RP0
.org 0x2A63
    CALL 0x1F5E ; blocktris.c:2902      CALL c_66697473
.org 0x2A66
    ADJSP +6 ; blocktris.c:2903      ADJSP +6
.org 0x2A68
    OR R0,R1 ; blocktris.c:2904      OR R0,R1
.org 0x2A6A
    BNE +3 ; blocktris.c:2905      BNE +3
.org 0x2A6C
    JMP 0x2A7F ; blocktris.c:2906      JMP L_358
.org 0x2A6F
    LDXI R0,[RP3+0] ; blocktris.c:2907      LDXI R0,[RP3+0]
.org 0x2A72
    LDI R1,0x00 ; blocktris.c:2908      LDI R1,0
.org 0x2A75
    LDI R1,0x00 ; blocktris.c:2909      LDI R1,0
.org 0x2A78
    ST [0x84F2],R0 ; blocktris.c:2910      ST [c_726F74+0],R0
.org 0x2A7C
    JMP 0x2B8A ; blocktris.c:2911      JMP L_359
.org 0x2A7F
    LD16 RP0,[0x8505] ; blocktris.c:2913      LD16 RP0,[c_7078]
.org 0x2A83
    DEC16 RP0 ; blocktris.c:2914      DEC16 RP0
.org 0x2A85
    PUSH16 RP0 ; blocktris.c:2915      PUSH16 RP0
.org 0x2A87
    LD16 RP0,[0x8507] ; blocktris.c:2916      LD16 RP0,[c_7079]
.org 0x2A8B
    PUSH16 RP0 ; blocktris.c:2917      PUSH16 RP0
.org 0x2A8D
    LDXI R0,[RP3+0] ; blocktris.c:2918      LDXI R0,[RP3+0]
.org 0x2A90
    LDI R1,0x00 ; blocktris.c:2919      LDI R1,0
.org 0x2A93
    LDI R1,0x00 ; blocktris.c:2920      LDI R1,0
.org 0x2A96
    PUSH16 RP0 ; blocktris.c:2921      PUSH16 RP0
.org 0x2A98
    CALL 0x1F5E ; blocktris.c:2922      CALL c_66697473
.org 0x2A9B
    ADJSP +6 ; blocktris.c:2923      ADJSP +6
.org 0x2A9D
    OR R0,R1 ; blocktris.c:2924      OR R0,R1
.org 0x2A9F
    BNE +3 ; blocktris.c:2925      BNE +3
.org 0x2AA1
    JMP 0x2ABE ; blocktris.c:2926      JMP L_360
.org 0x2AA4
    LD16 RP0,[0x8505] ; blocktris.c:2927      LD16 RP0,[c_7078]
.org 0x2AA8
    DEC16 RP0 ; blocktris.c:2928      DEC16 RP0
.org 0x2AAA
    ST16 [0x8505],RP0 ; blocktris.c:2929      ST16 [c_7078+0],RP0
.org 0x2AAE
    LDXI R0,[RP3+0] ; blocktris.c:2930      LDXI R0,[RP3+0]
.org 0x2AB1
    LDI R1,0x00 ; blocktris.c:2931      LDI R1,0
.org 0x2AB4
    LDI R1,0x00 ; blocktris.c:2932      LDI R1,0
.org 0x2AB7
    ST [0x84F2],R0 ; blocktris.c:2933      ST [c_726F74+0],R0
.org 0x2ABB
    JMP 0x2B8A ; blocktris.c:2935      JMP L_361
.org 0x2ABE
    LD16 RP0,[0x8505] ; blocktris.c:2937      LD16 RP0,[c_7078]
.org 0x2AC2
    INC16 RP0 ; blocktris.c:2938      INC16 RP0
.org 0x2AC4
    PUSH16 RP0 ; blocktris.c:2939      PUSH16 RP0
.org 0x2AC6
    LD16 RP0,[0x8507] ; blocktris.c:2940      LD16 RP0,[c_7079]
.org 0x2ACA
    PUSH16 RP0 ; blocktris.c:2941      PUSH16 RP0
.org 0x2ACC
    LDXI R0,[RP3+0] ; blocktris.c:2942      LDXI R0,[RP3+0]
.org 0x2ACF
    LDI R1,0x00 ; blocktris.c:2943      LDI R1,0
.org 0x2AD2
    LDI R1,0x00 ; blocktris.c:2944      LDI R1,0
.org 0x2AD5
    PUSH16 RP0 ; blocktris.c:2945      PUSH16 RP0
.org 0x2AD7
    CALL 0x1F5E ; blocktris.c:2946      CALL c_66697473
.org 0x2ADA
    ADJSP +6 ; blocktris.c:2947      ADJSP +6
.org 0x2ADC
    OR R0,R1 ; blocktris.c:2948      OR R0,R1
.org 0x2ADE
    BNE +3 ; blocktris.c:2949      BNE +3
.org 0x2AE0
    JMP 0x2AFD ; blocktris.c:2950      JMP L_363
.org 0x2AE3
    LD16 RP0,[0x8505] ; blocktris.c:2951      LD16 RP0,[c_7078]
.org 0x2AE7
    INC16 RP0 ; blocktris.c:2952      INC16 RP0
.org 0x2AE9
    ST16 [0x8505],RP0 ; blocktris.c:2953      ST16 [c_7078+0],RP0
.org 0x2AED
    LDXI R0,[RP3+0] ; blocktris.c:2954      LDXI R0,[RP3+0]
.org 0x2AF0
    LDI R1,0x00 ; blocktris.c:2955      LDI R1,0
.org 0x2AF3
    LDI R1,0x00 ; blocktris.c:2956      LDI R1,0
.org 0x2AF6
    ST [0x84F2],R0 ; blocktris.c:2957      ST [c_726F74+0],R0
.org 0x2AFA
    JMP 0x2B8A ; blocktris.c:2959      JMP L_364
.org 0x2AFD
    LD16 RP0,[0x8505] ; blocktris.c:2961      LD16 RP0,[c_7078]
.org 0x2B01
    DEC16 RP0 ; blocktris.c:2962      DEC16 RP0
.org 0x2B03
    DEC16 RP0 ; blocktris.c:2963      DEC16 RP0
.org 0x2B05
    PUSH16 RP0 ; blocktris.c:2964      PUSH16 RP0
.org 0x2B07
    LD16 RP0,[0x8507] ; blocktris.c:2965      LD16 RP0,[c_7079]
.org 0x2B0B
    PUSH16 RP0 ; blocktris.c:2966      PUSH16 RP0
.org 0x2B0D
    LDXI R0,[RP3+0] ; blocktris.c:2967      LDXI R0,[RP3+0]
.org 0x2B10
    LDI R1,0x00 ; blocktris.c:2968      LDI R1,0
.org 0x2B13
    LDI R1,0x00 ; blocktris.c:2969      LDI R1,0
.org 0x2B16
    PUSH16 RP0 ; blocktris.c:2970      PUSH16 RP0
.org 0x2B18
    CALL 0x1F5E ; blocktris.c:2971      CALL c_66697473
.org 0x2B1B
    ADJSP +6 ; blocktris.c:2972      ADJSP +6
.org 0x2B1D
    OR R0,R1 ; blocktris.c:2973      OR R0,R1
.org 0x2B1F
    BNE +3 ; blocktris.c:2974      BNE +3
.org 0x2B21
    JMP 0x2B40 ; blocktris.c:2975      JMP L_366
.org 0x2B24
    LD16 RP0,[0x8505] ; blocktris.c:2976      LD16 RP0,[c_7078]
.org 0x2B28
    DEC16 RP0 ; blocktris.c:2977      DEC16 RP0
.org 0x2B2A
    DEC16 RP0 ; blocktris.c:2978      DEC16 RP0
.org 0x2B2C
    ST16 [0x8505],RP0 ; blocktris.c:2979      ST16 [c_7078+0],RP0
.org 0x2B30
    LDXI R0,[RP3+0] ; blocktris.c:2980      LDXI R0,[RP3+0]
.org 0x2B33
    LDI R1,0x00 ; blocktris.c:2981      LDI R1,0
.org 0x2B36
    LDI R1,0x00 ; blocktris.c:2982      LDI R1,0
.org 0x2B39
    ST [0x84F2],R0 ; blocktris.c:2983      ST [c_726F74+0],R0
.org 0x2B3D
    JMP 0x2B8A ; blocktris.c:2985      JMP L_367
.org 0x2B40
    LD16 RP0,[0x8505] ; blocktris.c:2987      LD16 RP0,[c_7078]
.org 0x2B44
    INC16 RP0 ; blocktris.c:2988      INC16 RP0
.org 0x2B46
    INC16 RP0 ; blocktris.c:2989      INC16 RP0
.org 0x2B48
    PUSH16 RP0 ; blocktris.c:2990      PUSH16 RP0
.org 0x2B4A
    LD16 RP0,[0x8507] ; blocktris.c:2991      LD16 RP0,[c_7079]
.org 0x2B4E
    PUSH16 RP0 ; blocktris.c:2992      PUSH16 RP0
.org 0x2B50
    LDXI R0,[RP3+0] ; blocktris.c:2993      LDXI R0,[RP3+0]
.org 0x2B53
    LDI R1,0x00 ; blocktris.c:2994      LDI R1,0
.org 0x2B56
    LDI R1,0x00 ; blocktris.c:2995      LDI R1,0
.org 0x2B59
    PUSH16 RP0 ; blocktris.c:2996      PUSH16 RP0
.org 0x2B5B
    CALL 0x1F5E ; blocktris.c:2997      CALL c_66697473
.org 0x2B5E
    ADJSP +6 ; blocktris.c:2998      ADJSP +6
.org 0x2B60
    OR R0,R1 ; blocktris.c:2999      OR R0,R1
.org 0x2B62
    BNE +3 ; blocktris.c:3000      BNE +3
.org 0x2B64
    JMP 0x2B83 ; blocktris.c:3001      JMP L_369
.org 0x2B67
    LD16 RP0,[0x8505] ; blocktris.c:3002      LD16 RP0,[c_7078]
.org 0x2B6B
    INC16 RP0 ; blocktris.c:3003      INC16 RP0
.org 0x2B6D
    INC16 RP0 ; blocktris.c:3004      INC16 RP0
.org 0x2B6F
    ST16 [0x8505],RP0 ; blocktris.c:3005      ST16 [c_7078+0],RP0
.org 0x2B73
    LDXI R0,[RP3+0] ; blocktris.c:3006      LDXI R0,[RP3+0]
.org 0x2B76
    LDI R1,0x00 ; blocktris.c:3007      LDI R1,0
.org 0x2B79
    LDI R1,0x00 ; blocktris.c:3008      LDI R1,0
.org 0x2B7C
    ST [0x84F2],R0 ; blocktris.c:3009      ST [c_726F74+0],R0
.org 0x2B80
    JMP 0x2B8A ; blocktris.c:3011      JMP L_370
.org 0x2B83
    LDI16 RP0,0x0000 ; blocktris.c:3013      LDI16 RP0,0
.org 0x2B87
    JMP 0x2B9C ; blocktris.c:3014      JMP L_354
.org 0x2B8A
    LDI16 RP0,0x0001 ; blocktris.c:3020      LDI16 RP0,0x0001
.org 0x2B8E
    LDI R1,0x00 ; blocktris.c:3021      LDI R1,0
.org 0x2B91
    PUSH16 RP0 ; blocktris.c:3022      PUSH16 RP0
.org 0x2B93
    CALL 0x1AD7 ; blocktris.c:3023      CALL c_656666656374
.org 0x2B96
    ADJSP +2 ; blocktris.c:3024      ADJSP +2
.org 0x2B98
    LDI16 RP0,0x0000 ; blocktris.c:3026      LDI16 RP0,0
.org 0x2B9C
    LDI16 RP1,0x000C ; blocktris.c:3028      LDI16 RP1,12
.org 0x2BA0
    ADD16 RP3,RP1 ; blocktris.c:3029      ADD16 RP3,RP1
.org 0x2BA2
    RET ; blocktris.c:3030      RET
.org 0x2BA3
    LDI16 RP1,0x000C ; blocktris.c:3034      LDI16 RP1,12
.org 0x2BA7
    SUB16 RP3,RP1 ; blocktris.c:3035      SUB16 RP3,RP1
.org 0x2BA9
    LDI16 RP1,0xA000 ; blocktris.c:3036      LDI16 RP1,0xA000
.org 0x2BAD
    CMP16 RP3,RP1 ; blocktris.c:3037      CMP16 RP3,RP1
.org 0x2BAF
    BHS +3 ; blocktris.c:3038      BHS +3
.org 0x2BB1
    JMP 0x36E3 ; blocktris.c:3039      JMP __frame_fault
.org 0x2BB4
    CALL 0x1A74 ; blocktris.c:3043      CALL c_73696C656E6365
.org 0x2BB7
    CALL 0x1659 ; blocktris.c:3044      CALL c_626C616E6B
.org 0x2BBA
    LDI16 RP0,0x0000 ; blocktris.c:3045      LDI16 RP0,0x0000
.org 0x2BBE
    STXI16 [RP3+0],RP0 ; blocktris.c:3046      STXI16 [RP3+0],RP0
.org 0x2BC1
    LDXI16 RP0,[RP3+0] ; blocktris.c:3048      LDXI16 RP0,[RP3+0]
.org 0x2BC4
    LDI16 RP1,0x00C8 ; blocktris.c:3049      LDI16 RP1,0x00C8
.org 0x2BC8
    CMP16 RP0,RP1 ; blocktris.c:3050      CMP16 RP0,RP1
.org 0x2BCA
    BLO +3 ; blocktris.c:3051      BLO +3
.org 0x2BCC
    JMP 0x2C06 ; blocktris.c:3052      JMP L_380
.org 0x2BCF
    LDI16 RP0,0x835A ; blocktris.c:3053      LDI16 RP0,c_626F617264
.org 0x2BD3
    LDXI16 RP1,[RP3+0] ; blocktris.c:3054      LDXI16 RP1,[RP3+0]
.org 0x2BD6
    ADD16 RP0,RP1 ; blocktris.c:3055      ADD16 RP0,RP1
.org 0x2BD8
    PUSH16 RP0 ; blocktris.c:3056      PUSH16 RP0
.org 0x2BDA
    LDI16 RP0,0x0000 ; blocktris.c:3057      LDI16 RP0,0x0000
.org 0x2BDE
    LDI R1,0x00 ; blocktris.c:3058      LDI R1,0
.org 0x2BE1
    POP16 RP1 ; blocktris.c:3059      POP16 RP1
.org 0x2BE3
    STX [RP1],R0 ; blocktris.c:3060      STX [RP1],R0
.org 0x2BE5
    LDI16 RP0,0x8422 ; blocktris.c:3061      LDI16 RP0,c_73686F776E
.org 0x2BE9
    LDXI16 RP1,[RP3+0] ; blocktris.c:3062      LDXI16 RP1,[RP3+0]
.org 0x2BEC
    ADD16 RP0,RP1 ; blocktris.c:3063      ADD16 RP0,RP1
.org 0x2BEE
    PUSH16 RP0 ; blocktris.c:3064      PUSH16 RP0
.org 0x2BF0
    LDI16 RP0,0x00FF ; blocktris.c:3065      LDI16 RP0,0x00FF
.org 0x2BF4
    LDI R1,0x00 ; blocktris.c:3066      LDI R1,0
.org 0x2BF7
    POP16 RP1 ; blocktris.c:3067      POP16 RP1
.org 0x2BF9
    STX [RP1],R0 ; blocktris.c:3068      STX [RP1],R0
.org 0x2BFB
    LDXI16 RP0,[RP3+0] ; blocktris.c:3071      LDXI16 RP0,[RP3+0]
.org 0x2BFE
    INC16 RP0 ; blocktris.c:3072      INC16 RP0
.org 0x2C00
    STXI16 [RP3+0],RP0 ; blocktris.c:3073      STXI16 [RP3+0],RP0
.org 0x2C03
    JMP 0x2BC1 ; blocktris.c:3074      JMP L_378
.org 0x2C06
    LDI16 RP0,0x0000 ; blocktris.c:3077      LDI16 RP0,0x0000
.org 0x2C0A
    ST16 [0x84FF],RP0 ; blocktris.c:3078      ST16 [c_73636F7265+0],RP0
.org 0x2C0E
    LDI16 RP0,0x0000 ; blocktris.c:3079      LDI16 RP0,0x0000
.org 0x2C12
    ST16 [0x8501],RP0 ; blocktris.c:3080      ST16 [c_6C696E6573+0],RP0
.org 0x2C16
    LDI16 RP0,0x0001 ; blocktris.c:3081      LDI16 RP0,0x0001
.org 0x2C1A
    LDI R1,0x00 ; blocktris.c:3082      LDI R1,0
.org 0x2C1D
    ST [0x84F6],R0 ; blocktris.c:3083      ST [c_6C6576656C+0],R0
.org 0x2C21
    LDI16 RP0,0x0007 ; blocktris.c:3084      LDI16 RP0,0x0007
.org 0x2C25
    LDI R1,0x00 ; blocktris.c:3085      LDI R1,0
.org 0x2C28
    ST [0x84F4],R0 ; blocktris.c:3086      ST [c_6261675F706F73+0],R0
.org 0x2C2C
    CALL 0x1D84 ; blocktris.c:3087      CALL c_74616B65
.org 0x2C2F
    LDI R1,0x00 ; blocktris.c:3088      LDI R1,0
.org 0x2C32
    ST [0x84F3],R0 ; blocktris.c:3089      ST [c_6E6578745F7069656365+0],R0
.org 0x2C36
    LDI16 RP0,0x0001 ; blocktris.c:3090      LDI16 RP0,0x0001
.org 0x2C3A
    LDI R1,0x00 ; blocktris.c:3091      LDI R1,0
.org 0x2C3D
    ST [0x84F5],R0 ; blocktris.c:3092      ST [c_7374617465+0],R0
.org 0x2C41
    LDI16 RP0,0x0000 ; blocktris.c:3093      LDI16 RP0,0x0000
.org 0x2C45
    LDI R1,0x00 ; blocktris.c:3094      LDI R1,0
.org 0x2C48
    ST [0x84FC],R0 ; blocktris.c:3095      ST [c_73746570+0],R0
.org 0x2C4C
    LDI16 RP0,0x0000 ; blocktris.c:3096      LDI16 RP0,0x0000
.org 0x2C50
    LDI R1,0x00 ; blocktris.c:3097      LDI R1,0
.org 0x2C53
    ST [0x84FD],R0 ; blocktris.c:3098      ST [c_6D636C6F636B+0],R0
.org 0x2C57
    LDI16 RP0,0x000A ; blocktris.c:3099      LDI16 RP0,0x000A
.org 0x2C5B
    LDI R1,0x00 ; blocktris.c:3100      LDI R1,0
.org 0x2C5E
    PUSH16 RP0 ; blocktris.c:3101      PUSH16 RP0
.org 0x2C60
    LDI16 RP0,0x0002 ; blocktris.c:3102      LDI16 RP0,0x0002
.org 0x2C64
    LDI R1,0x00 ; blocktris.c:3103      LDI R1,0
.org 0x2C67
    PUSH16 RP0 ; blocktris.c:3104      PUSH16 RP0
.org 0x2C69
    LDI16 RP0,0x377F ; blocktris.c:3105      LDI16 RP0,str_3
.org 0x2C6D
    PUSH16 RP0 ; blocktris.c:3106      PUSH16 RP0
.org 0x2C6F
    CALL 0x12B5 ; blocktris.c:3107      CALL c_746578745F6174
.org 0x2C72
    ADJSP +6 ; blocktris.c:3108      ADJSP +6
.org 0x2C74
    LDI16 RP0,0x0017 ; blocktris.c:3109      LDI16 RP0,0x0017
.org 0x2C78
    LDI R1,0x00 ; blocktris.c:3110      LDI R1,0
.org 0x2C7B
    PUSH16 RP0 ; blocktris.c:3111      PUSH16 RP0
.org 0x2C7D
    LDI16 RP0,0x0004 ; blocktris.c:3112      LDI16 RP0,0x0004
.org 0x2C81
    LDI R1,0x00 ; blocktris.c:3113      LDI R1,0
.org 0x2C84
    PUSH16 RP0 ; blocktris.c:3114      PUSH16 RP0
.org 0x2C86
    LDI16 RP0,0x378A ; blocktris.c:3115      LDI16 RP0,str_4
.org 0x2C8A
    PUSH16 RP0 ; blocktris.c:3116      PUSH16 RP0
.org 0x2C8C
    CALL 0x12B5 ; blocktris.c:3117      CALL c_746578745F6174
.org 0x2C8F
    ADJSP +6 ; blocktris.c:3118      ADJSP +6
.org 0x2C91
    LDI16 RP0,0x0017 ; blocktris.c:3119      LDI16 RP0,0x0017
.org 0x2C95
    LDI R1,0x00 ; blocktris.c:3120      LDI R1,0
.org 0x2C98
    PUSH16 RP0 ; blocktris.c:3121      PUSH16 RP0
.org 0x2C9A
    LDI16 RP0,0x0008 ; blocktris.c:3122      LDI16 RP0,0x0008
.org 0x2C9E
    LDI R1,0x00 ; blocktris.c:3123      LDI R1,0
.org 0x2CA1
    PUSH16 RP0 ; blocktris.c:3124      PUSH16 RP0
.org 0x2CA3
    LDI16 RP0,0x3790 ; blocktris.c:3125      LDI16 RP0,str_5
.org 0x2CA7
    PUSH16 RP0 ; blocktris.c:3126      PUSH16 RP0
.org 0x2CA9
    CALL 0x12B5 ; blocktris.c:3127      CALL c_746578745F6174
.org 0x2CAC
    ADJSP +6 ; blocktris.c:3128      ADJSP +6
.org 0x2CAE
    LDI16 RP0,0x0017 ; blocktris.c:3129      LDI16 RP0,0x0017
.org 0x2CB2
    LDI R1,0x00 ; blocktris.c:3130      LDI R1,0
.org 0x2CB5
    PUSH16 RP0 ; blocktris.c:3131      PUSH16 RP0
.org 0x2CB7
    LDI16 RP0,0x000C ; blocktris.c:3132      LDI16 RP0,0x000C
.org 0x2CBB
    LDI R1,0x00 ; blocktris.c:3133      LDI R1,0
.org 0x2CBE
    PUSH16 RP0 ; blocktris.c:3134      PUSH16 RP0
.org 0x2CC0
    LDI16 RP0,0x3796 ; blocktris.c:3135      LDI16 RP0,str_6
.org 0x2CC4
    PUSH16 RP0 ; blocktris.c:3136      PUSH16 RP0
.org 0x2CC6
    CALL 0x12B5 ; blocktris.c:3137      CALL c_746578745F6174
.org 0x2CC9
    ADJSP +6 ; blocktris.c:3138      ADJSP +6
.org 0x2CCB
    LDI16 RP0,0x0017 ; blocktris.c:3139      LDI16 RP0,0x0017
.org 0x2CCF
    LDI R1,0x00 ; blocktris.c:3140      LDI R1,0
.org 0x2CD2
    PUSH16 RP0 ; blocktris.c:3141      PUSH16 RP0
.org 0x2CD4
    LDI16 RP0,0x0010 ; blocktris.c:3142      LDI16 RP0,0x0010
.org 0x2CD8
    LDI R1,0x00 ; blocktris.c:3143      LDI R1,0
.org 0x2CDB
    PUSH16 RP0 ; blocktris.c:3144      PUSH16 RP0
.org 0x2CDD
    LDI16 RP0,0x379C ; blocktris.c:3145      LDI16 RP0,str_7
.org 0x2CE1
    PUSH16 RP0 ; blocktris.c:3146      PUSH16 RP0
.org 0x2CE3
    CALL 0x12B5 ; blocktris.c:3147      CALL c_746578745F6174
.org 0x2CE6
    ADJSP +6 ; blocktris.c:3148      ADJSP +6
.org 0x2CE8
    LDI16 RP0,0x0017 ; blocktris.c:3149      LDI16 RP0,0x0017
.org 0x2CEC
    LDI R1,0x00 ; blocktris.c:3150      LDI R1,0
.org 0x2CEF
    PUSH16 RP0 ; blocktris.c:3151      PUSH16 RP0
.org 0x2CF1
    LDI16 RP0,0x0015 ; blocktris.c:3152      LDI16 RP0,0x0015
.org 0x2CF5
    LDI R1,0x00 ; blocktris.c:3153      LDI R1,0
.org 0x2CF8
    PUSH16 RP0 ; blocktris.c:3154      PUSH16 RP0
.org 0x2CFA
    LDI16 RP0,0x37A1 ; blocktris.c:3155      LDI16 RP0,str_8
.org 0x2CFE
    PUSH16 RP0 ; blocktris.c:3156      PUSH16 RP0
.org 0x2D00
    CALL 0x12B5 ; blocktris.c:3157      CALL c_746578745F6174
.org 0x2D03
    ADJSP +6 ; blocktris.c:3158      ADJSP +6
.org 0x2D05
    LDI16 RP0,0x0003 ; blocktris.c:3159      LDI16 RP0,0x0003
.org 0x2D09
    LDI R1,0x00 ; blocktris.c:3160      LDI R1,0
.org 0x2D0C
    PUSH16 RP0 ; blocktris.c:3161      PUSH16 RP0
.org 0x2D0E
    LDI16 RP0,0x001B ; blocktris.c:3162      LDI16 RP0,0x001B
.org 0x2D12
    LDI R1,0x00 ; blocktris.c:3163      LDI R1,0
.org 0x2D15
    PUSH16 RP0 ; blocktris.c:3164      PUSH16 RP0
.org 0x2D17
    LDI16 RP0,0x37A6 ; blocktris.c:3165      LDI16 RP0,str_9
.org 0x2D1B
    PUSH16 RP0 ; blocktris.c:3166      PUSH16 RP0
.org 0x2D1D
    CALL 0x12B5 ; blocktris.c:3167      CALL c_746578745F6174
.org 0x2D20
    ADJSP +6 ; blocktris.c:3168      ADJSP +6
.org 0x2D22
    LDI16 RP0,0x0003 ; blocktris.c:3169      LDI16 RP0,0x0003
.org 0x2D26
    LDI R1,0x00 ; blocktris.c:3170      LDI R1,0
.org 0x2D29
    PUSH16 RP0 ; blocktris.c:3171      PUSH16 RP0
.org 0x2D2B
    LDI16 RP0,0x001C ; blocktris.c:3172      LDI16 RP0,0x001C
.org 0x2D2F
    LDI R1,0x00 ; blocktris.c:3173      LDI R1,0
.org 0x2D32
    PUSH16 RP0 ; blocktris.c:3174      PUSH16 RP0
.org 0x2D34
    LDI16 RP0,0x37BD ; blocktris.c:3175      LDI16 RP0,str_10
.org 0x2D38
    PUSH16 RP0 ; blocktris.c:3176      PUSH16 RP0
.org 0x2D3A
    CALL 0x12B5 ; blocktris.c:3177      CALL c_746578745F6174
.org 0x2D3D
    ADJSP +6 ; blocktris.c:3178      ADJSP +6
.org 0x2D3F
    LDI16 RP0,0x0004 ; blocktris.c:3179      LDI16 RP0,0x0004
.org 0x2D43
    LDI R1,0x00 ; blocktris.c:3180      LDI R1,0
.org 0x2D46
    STXI [RP3+2],R0 ; blocktris.c:3181      STXI [RP3+2],R0
.org 0x2D49
    LDXI R0,[RP3+2] ; blocktris.c:3183      LDXI R0,[RP3+2]
.org 0x2D4C
    LDI R1,0x00 ; blocktris.c:3184      LDI R1,0
.org 0x2D4F
    LDI16 RP1,0x001A ; blocktris.c:3185      LDI16 RP1,0x001A
.org 0x2D53
    CMP16 RP0,RP1 ; blocktris.c:3186      CMP16 RP0,RP1
.org 0x2D55
    BLT +3 ; blocktris.c:3187      BLT +3
.org 0x2D57
    JMP 0x2DAF ; blocktris.c:3188      JMP L_385
.org 0x2D5A
    LDI16 RP0,0x0009 ; blocktris.c:3189      LDI16 RP0,0x0009
.org 0x2D5E
    LDI R1,0x00 ; blocktris.c:3190      LDI R1,0
.org 0x2D61
    PUSH16 RP0 ; blocktris.c:3191      PUSH16 RP0
.org 0x2D63
    LDXI R0,[RP3+2] ; blocktris.c:3192      LDXI R0,[RP3+2]
.org 0x2D66
    LDI R1,0x00 ; blocktris.c:3193      LDI R1,0
.org 0x2D69
    LDI R1,0x00 ; blocktris.c:3194      LDI R1,0
.org 0x2D6C
    PUSH16 RP0 ; blocktris.c:3195      PUSH16 RP0
.org 0x2D6E
    LDI16 RP0,0x0009 ; blocktris.c:3196      LDI16 RP0,0x0009
.org 0x2D72
    LDI R1,0x00 ; blocktris.c:3197      LDI R1,0
.org 0x2D75
    PUSH16 RP0 ; blocktris.c:3198      PUSH16 RP0
.org 0x2D77
    CALL 0x15DF ; blocktris.c:3199      CALL c_707574
.org 0x2D7A
    ADJSP +6 ; blocktris.c:3200      ADJSP +6
.org 0x2D7C
    LDI16 RP0,0x0014 ; blocktris.c:3201      LDI16 RP0,0x0014
.org 0x2D80
    LDI R1,0x00 ; blocktris.c:3202      LDI R1,0
.org 0x2D83
    PUSH16 RP0 ; blocktris.c:3203      PUSH16 RP0
.org 0x2D85
    LDXI R0,[RP3+2] ; blocktris.c:3204      LDXI R0,[RP3+2]
.org 0x2D88
    LDI R1,0x00 ; blocktris.c:3205      LDI R1,0
.org 0x2D8B
    LDI R1,0x00 ; blocktris.c:3206      LDI R1,0
.org 0x2D8E
    PUSH16 RP0 ; blocktris.c:3207      PUSH16 RP0
.org 0x2D90
    LDI16 RP0,0x0009 ; blocktris.c:3208      LDI16 RP0,0x0009
.org 0x2D94
    LDI R1,0x00 ; blocktris.c:3209      LDI R1,0
.org 0x2D97
    PUSH16 RP0 ; blocktris.c:3210      PUSH16 RP0
.org 0x2D99
    CALL 0x15DF ; blocktris.c:3211      CALL c_707574
.org 0x2D9C
    ADJSP +6 ; blocktris.c:3212      ADJSP +6
.org 0x2D9E
    LDXI R0,[RP3+2] ; blocktris.c:3215      LDXI R0,[RP3+2]
.org 0x2DA1
    LDI R1,0x00 ; blocktris.c:3216      LDI R1,0
.org 0x2DA4
    INC16 RP0 ; blocktris.c:3217      INC16 RP0
.org 0x2DA6
    LDI R1,0x00 ; blocktris.c:3218      LDI R1,0
.org 0x2DA9
    STXI [RP3+2],R0 ; blocktris.c:3219      STXI [RP3+2],R0
.org 0x2DAC
    JMP 0x2D49 ; blocktris.c:3220      JMP L_383
.org 0x2DAF
    LDI16 RP0,0x000A ; blocktris.c:3223      LDI16 RP0,0x000A
.org 0x2DB3
    LDI R1,0x00 ; blocktris.c:3224      LDI R1,0
.org 0x2DB6
    STXI [RP3+2],R0 ; blocktris.c:3225      STXI [RP3+2],R0
.org 0x2DB9
    LDXI R0,[RP3+2] ; blocktris.c:3227      LDXI R0,[RP3+2]
.org 0x2DBC
    LDI R1,0x00 ; blocktris.c:3228      LDI R1,0
.org 0x2DBF
    LDI16 RP1,0x0014 ; blocktris.c:3229      LDI16 RP1,0x0014
.org 0x2DC3
    CMP16 RP0,RP1 ; blocktris.c:3230      CMP16 RP0,RP1
.org 0x2DC5
    BLT +3 ; blocktris.c:3231      BLT +3
.org 0x2DC7
    JMP 0x2DFD ; blocktris.c:3232      JMP L_390
.org 0x2DCA
    LDXI R0,[RP3+2] ; blocktris.c:3233      LDXI R0,[RP3+2]
.org 0x2DCD
    LDI R1,0x00 ; blocktris.c:3234      LDI R1,0
.org 0x2DD0
    LDI R1,0x00 ; blocktris.c:3235      LDI R1,0
.org 0x2DD3
    PUSH16 RP0 ; blocktris.c:3236      PUSH16 RP0
.org 0x2DD5
    LDI16 RP0,0x0019 ; blocktris.c:3237      LDI16 RP0,0x0019
.org 0x2DD9
    LDI R1,0x00 ; blocktris.c:3238      LDI R1,0
.org 0x2DDC
    PUSH16 RP0 ; blocktris.c:3239      PUSH16 RP0
.org 0x2DDE
    LDI16 RP0,0x0009 ; blocktris.c:3240      LDI16 RP0,0x0009
.org 0x2DE2
    LDI R1,0x00 ; blocktris.c:3241      LDI R1,0
.org 0x2DE5
    PUSH16 RP0 ; blocktris.c:3242      PUSH16 RP0
.org 0x2DE7
    CALL 0x15DF ; blocktris.c:3243      CALL c_707574
.org 0x2DEA
    ADJSP +6 ; blocktris.c:3244      ADJSP +6
.org 0x2DEC
    LDXI R0,[RP3+2] ; blocktris.c:3246      LDXI R0,[RP3+2]
.org 0x2DEF
    LDI R1,0x00 ; blocktris.c:3247      LDI R1,0
.org 0x2DF2
    INC16 RP0 ; blocktris.c:3248      INC16 RP0
.org 0x2DF4
    LDI R1,0x00 ; blocktris.c:3249      LDI R1,0
.org 0x2DF7
    STXI [RP3+2],R0 ; blocktris.c:3250      STXI [RP3+2],R0
.org 0x2DFA
    JMP 0x2DB9 ; blocktris.c:3251      JMP L_388
.org 0x2DFD
    CALL 0x2101 ; blocktris.c:3254      CALL c_687564
.org 0x2E00
    CALL 0x249A ; blocktris.c:3255      CALL c_737061776E
.org 0x2E03
    CALL 0x2286 ; blocktris.c:3256      CALL c_72656E646572
.org 0x2E06
    LDI16 RP0,0xF100 ; blocktris.c:3257      LDI16 RP0,0xF100
.org 0x2E0A
    PUSH16 RP0 ; blocktris.c:3258      PUSH16 RP0
.org 0x2E0C
    LDI16 RP0,0x0005 ; blocktris.c:3259      LDI16 RP0,0x0005
.org 0x2E10
    LDI R1,0x00 ; blocktris.c:3260      LDI R1,0
.org 0x2E13
    POP16 RP1 ; blocktris.c:3261      POP16 RP1
.org 0x2E15
    STX [RP1],R0 ; blocktris.c:3262      STX [RP1],R0
.org 0x2E17
    LDI16 RP0,0x0000 ; blocktris.c:3264      LDI16 RP0,0
.org 0x2E1B
    LDI16 RP1,0x000C ; blocktris.c:3266      LDI16 RP1,12
.org 0x2E1F
    ADD16 RP3,RP1 ; blocktris.c:3267      ADD16 RP3,RP1
.org 0x2E21
    RET ; blocktris.c:3268      RET
.org 0x2E22
    LDI16 RP1,0x000C ; blocktris.c:3272      LDI16 RP1,12
.org 0x2E26
    SUB16 RP3,RP1 ; blocktris.c:3273      SUB16 RP3,RP1
.org 0x2E28
    LDI16 RP1,0xA000 ; blocktris.c:3274      LDI16 RP1,0xA000
.org 0x2E2C
    CMP16 RP3,RP1 ; blocktris.c:3275      CMP16 RP3,RP1
.org 0x2E2E
    BHS +3 ; blocktris.c:3276      BHS +3
.org 0x2E30
    JMP 0x36E3 ; blocktris.c:3277      JMP __frame_fault
.org 0x2E33
    CALL 0x1659 ; blocktris.c:3279      CALL c_626C616E6B
.org 0x2E36
    LDI16 RP0,0x000E ; blocktris.c:3280      LDI16 RP0,0x000E
.org 0x2E3A
    LDI R1,0x00 ; blocktris.c:3281      LDI R1,0
.org 0x2E3D
    PUSH16 RP0 ; blocktris.c:3282      PUSH16 RP0
.org 0x2E3F
    LDI16 RP0,0x0005 ; blocktris.c:3283      LDI16 RP0,0x0005
.org 0x2E43
    LDI R1,0x00 ; blocktris.c:3284      LDI R1,0
.org 0x2E46
    PUSH16 RP0 ; blocktris.c:3285      PUSH16 RP0
.org 0x2E48
    LDI16 RP0,0x37D5 ; blocktris.c:3286      LDI16 RP0,str_11
.org 0x2E4C
    PUSH16 RP0 ; blocktris.c:3287      PUSH16 RP0
.org 0x2E4E
    CALL 0x12B5 ; blocktris.c:3288      CALL c_746578745F6174
.org 0x2E51
    ADJSP +6 ; blocktris.c:3289      ADJSP +6
.org 0x2E53
    LDI16 RP0,0x0009 ; blocktris.c:3290      LDI16 RP0,0x0009
.org 0x2E57
    LDI R1,0x00 ; blocktris.c:3291      LDI R1,0
.org 0x2E5A
    PUSH16 RP0 ; blocktris.c:3292      PUSH16 RP0
.org 0x2E5C
    LDI16 RP0,0x0009 ; blocktris.c:3293      LDI16 RP0,0x0009
.org 0x2E60
    LDI R1,0x00 ; blocktris.c:3294      LDI R1,0
.org 0x2E63
    PUSH16 RP0 ; blocktris.c:3295      PUSH16 RP0
.org 0x2E65
    LDI16 RP0,0x37E0 ; blocktris.c:3296      LDI16 RP0,str_12
.org 0x2E69
    PUSH16 RP0 ; blocktris.c:3297      PUSH16 RP0
.org 0x2E6B
    CALL 0x12B5 ; blocktris.c:3298      CALL c_746578745F6174
.org 0x2E6E
    ADJSP +6 ; blocktris.c:3299      ADJSP +6
.org 0x2E70
    LDI16 RP0,0x0008 ; blocktris.c:3300      LDI16 RP0,0x0008
.org 0x2E74
    LDI R1,0x00 ; blocktris.c:3301      LDI R1,0
.org 0x2E77
    PUSH16 RP0 ; blocktris.c:3302      PUSH16 RP0
.org 0x2E79
    LDI16 RP0,0x0015 ; blocktris.c:3303      LDI16 RP0,0x0015
.org 0x2E7D
    LDI R1,0x00 ; blocktris.c:3304      LDI R1,0
.org 0x2E80
    PUSH16 RP0 ; blocktris.c:3305      PUSH16 RP0
.org 0x2E82
    LDI16 RP0,0x37F7 ; blocktris.c:3306      LDI16 RP0,str_13
.org 0x2E86
    PUSH16 RP0 ; blocktris.c:3307      PUSH16 RP0
.org 0x2E88
    CALL 0x12B5 ; blocktris.c:3308      CALL c_746578745F6174
.org 0x2E8B
    ADJSP +6 ; blocktris.c:3309      ADJSP +6
.org 0x2E8D
    LDI16 RP0,0x000A ; blocktris.c:3310      LDI16 RP0,0x000A
.org 0x2E91
    LDI R1,0x00 ; blocktris.c:3311      LDI R1,0
.org 0x2E94
    PUSH16 RP0 ; blocktris.c:3312      PUSH16 RP0
.org 0x2E96
    LDI16 RP0,0x0018 ; blocktris.c:3313      LDI16 RP0,0x0018
.org 0x2E9A
    LDI R1,0x00 ; blocktris.c:3314      LDI R1,0
.org 0x2E9D
    PUSH16 RP0 ; blocktris.c:3315      PUSH16 RP0
.org 0x2E9F
    LDI16 RP0,0x380C ; blocktris.c:3316      LDI16 RP0,str_14
.org 0x2EA3
    PUSH16 RP0 ; blocktris.c:3317      PUSH16 RP0
.org 0x2EA5
    CALL 0x12B5 ; blocktris.c:3318      CALL c_746578745F6174
.org 0x2EA8
    ADJSP +6 ; blocktris.c:3319      ADJSP +6
.org 0x2EAA
    LDI16 RP0,0x0000 ; blocktris.c:3320      LDI16 RP0,0x0000
.org 0x2EAE
    LDI R1,0x00 ; blocktris.c:3321      LDI R1,0
.org 0x2EB1
    ST [0x84F5],R0 ; blocktris.c:3322      ST [c_7374617465+0],R0
.org 0x2EB5
    LDI16 RP0,0xF100 ; blocktris.c:3323      LDI16 RP0,0xF100
.org 0x2EB9
    PUSH16 RP0 ; blocktris.c:3324      PUSH16 RP0
.org 0x2EBB
    LDI16 RP0,0x0005 ; blocktris.c:3325      LDI16 RP0,0x0005
.org 0x2EBF
    LDI R1,0x00 ; blocktris.c:3326      LDI R1,0
.org 0x2EC2
    POP16 RP1 ; blocktris.c:3327      POP16 RP1
.org 0x2EC4
    STX [RP1],R0 ; blocktris.c:3328      STX [RP1],R0
.org 0x2EC6
    LDI16 RP0,0x0000 ; blocktris.c:3330      LDI16 RP0,0
.org 0x2ECA
    LDI16 RP1,0x000C ; blocktris.c:3332      LDI16 RP1,12
.org 0x2ECE
    ADD16 RP3,RP1 ; blocktris.c:3333      ADD16 RP3,RP1
.org 0x2ED0
    RET ; blocktris.c:3334      RET
.org 0x2ED1
    LDI16 RP1,0x0008 ; blocktris.c:3338      LDI16 RP1,8
.org 0x2ED5
    SUB16 RP3,RP1 ; blocktris.c:3339      SUB16 RP3,RP1
.org 0x2ED7
    LDI16 RP1,0xA000 ; blocktris.c:3340      LDI16 RP1,0xA000
.org 0x2EDB
    CMP16 RP3,RP1 ; blocktris.c:3341      CMP16 RP3,RP1
.org 0x2EDD
    BHS +3 ; blocktris.c:3342      BHS +3
.org 0x2EDF
    JMP 0x36E3 ; blocktris.c:3343      JMP __frame_fault
.org 0x2EE2
    LDI16 RP0,0x0000 ; blocktris.c:3348      LDI16 RP0,0x0000
.org 0x2EE6
    LDI R1,0x00 ; blocktris.c:3349      LDI R1,0
.org 0x2EE9
    STXI [RP3+3],R0 ; blocktris.c:3350      STXI [RP3+3],R0
.org 0x2EEC
    LDI16 RP0,0x0000 ; blocktris.c:3351      LDI16 RP0,0x0000
.org 0x2EF0
    LDI R1,0x00 ; blocktris.c:3352      LDI R1,0
.org 0x2EF3
    STXI [RP3+2],R0 ; blocktris.c:3353      STXI [RP3+2],R0
.org 0x2EF6
    LDXI R0,[RP3+2] ; blocktris.c:3355      LDXI R0,[RP3+2]
.org 0x2EF9
    LDI R1,0x00 ; blocktris.c:3356      LDI R1,0
.org 0x2EFC
    LDI16 RP1,0x0008 ; blocktris.c:3357      LDI16 RP1,0x0008
.org 0x2F00
    CMP16 RP0,RP1 ; blocktris.c:3358      CMP16 RP0,RP1
.org 0x2F02
    BLT +3 ; blocktris.c:3359      BLT +3
.org 0x2F04
    JMP 0x2FFD ; blocktris.c:3360      JMP L_403
.org 0x2F07
    CALL 0x0F9A ; blocktris.c:3361      CALL c_61686E385F6B6579
.org 0x2F0A
    STXI16 [RP3+0],RP0 ; blocktris.c:3362      STXI16 [RP3+0],RP0
.org 0x2F0D
    LDXI16 RP0,[RP3+0] ; blocktris.c:3363      LDXI16 RP0,[RP3+0]
.org 0x2F10
    LDI16 RP1,0xFFFF ; blocktris.c:3364      LDI16 RP1,0xFFFF
.org 0x2F14
    CMP16 RP0,RP1 ; blocktris.c:3365      CMP16 RP0,RP1
.org 0x2F16
    BEQ +3 ; blocktris.c:3366      BEQ +3
.org 0x2F18
    JMP 0x2F1E ; blocktris.c:3367      JMP L_405
.org 0x2F1B
    JMP 0x2FFD ; blocktris.c:3368      JMP L_403
.org 0x2F1E
    LDXI16 RP0,[RP3+0] ; blocktris.c:3370      LDXI16 RP0,[RP3+0]
.org 0x2F21
    LDI16 RP1,0x00F0 ; blocktris.c:3371      LDI16 RP1,0x00F0
.org 0x2F25
    CMP16 RP0,RP1 ; blocktris.c:3372      CMP16 RP0,RP1
.org 0x2F27
    BEQ +3 ; blocktris.c:3373      BEQ +3
.org 0x2F29
    JMP 0x2F3A ; blocktris.c:3374      JMP L_407
.org 0x2F2C
    LDI16 RP0,0x0001 ; blocktris.c:3375      LDI16 RP0,0x0001
.org 0x2F30
    LDI R1,0x00 ; blocktris.c:3376      LDI R1,0
.org 0x2F33
    ST [0x8529],R0 ; blocktris.c:3377      ST [c_6272+0],R0
.org 0x2F37
    JMP 0x2FEC ; blocktris.c:3378      JMP L_408
.org 0x2F3A
    LDXI16 RP0,[RP3+0] ; blocktris.c:3380      LDXI16 RP0,[RP3+0]
.org 0x2F3D
    LDI16 RP1,0x00E0 ; blocktris.c:3381      LDI16 RP1,0x00E0
.org 0x2F41
    CMP16 RP0,RP1 ; blocktris.c:3382      CMP16 RP0,RP1
.org 0x2F43
    BEQ +3 ; blocktris.c:3383      BEQ +3
.org 0x2F45
    JMP 0x2F56 ; blocktris.c:3384      JMP L_409
.org 0x2F48
    LDI16 RP0,0x0001 ; blocktris.c:3385      LDI16 RP0,0x0001
.org 0x2F4C
    LDI R1,0x00 ; blocktris.c:3386      LDI R1,0
.org 0x2F4F
    ST [0x852A],R0 ; blocktris.c:3387      ST [c_657874+0],R0
.org 0x2F53
    JMP 0x2FEC ; blocktris.c:3388      JMP L_410
.org 0x2F56
    LDXI16 RP0,[RP3+0] ; blocktris.c:3390      LDXI16 RP0,[RP3+0]
.org 0x2F59
    LDI16 RP1,0x0029 ; blocktris.c:3391      LDI16 RP1,0x0029
.org 0x2F5D
    CMP16 RP0,RP1 ; blocktris.c:3392      CMP16 RP0,RP1
.org 0x2F5F
    BEQ +3 ; blocktris.c:3393      BEQ +3
.org 0x2F61
    JMP 0x2F82 ; blocktris.c:3394      JMP L_414
.org 0x2F64
    LD R0,[0x852A] ; blocktris.c:3395      LD R0,[c_657874]
.org 0x2F68
    LDI R1,0x00 ; blocktris.c:3396      LDI R1,0
.org 0x2F6B
    OR R0,R1 ; blocktris.c:3397      OR R0,R1
.org 0x2F6D
    LDI16 RP0,0x0000 ; blocktris.c:3398      LDI16 RP0,0
.org 0x2F71
    BNE +2 ; blocktris.c:3399      BNE +2
.org 0x2F73
    INC16 RP0 ; blocktris.c:3400      INC16 RP0
.org 0x2F75
    OR R0,R1 ; blocktris.c:3401      OR R0,R1
.org 0x2F77
    LDI16 RP0,0x0000 ; blocktris.c:3402      LDI16 RP0,0
.org 0x2F7B
    BEQ +2 ; blocktris.c:3403      BEQ +2
.org 0x2F7D
    INC16 RP0 ; blocktris.c:3404      INC16 RP0
.org 0x2F7F
    JMP 0x2F86 ; blocktris.c:3405      JMP L_415
.org 0x2F82
    LDI16 RP0,0x0000 ; blocktris.c:3407      LDI16 RP0,0
.org 0x2F86
    OR R0,R1 ; blocktris.c:3409      OR R0,R1
.org 0x2F88
    BNE +3 ; blocktris.c:3410      BNE +3
.org 0x2F8A
    JMP 0x2FD6 ; blocktris.c:3411      JMP L_412
.org 0x2F8D
    LD R0,[0x8529] ; blocktris.c:3412      LD R0,[c_6272]
.org 0x2F91
    LDI R1,0x00 ; blocktris.c:3413      LDI R1,0
.org 0x2F94
    OR R0,R1 ; blocktris.c:3414      OR R0,R1
.org 0x2F96
    BNE +3 ; blocktris.c:3415      BNE +3
.org 0x2F98
    JMP 0x2FA9 ; blocktris.c:3416      JMP L_417
.org 0x2F9B
    LDI16 RP0,0x0000 ; blocktris.c:3417      LDI16 RP0,0x0000
.org 0x2F9F
    LDI R1,0x00 ; blocktris.c:3418      LDI R1,0
.org 0x2FA2
    ST [0x852B],R0 ; blocktris.c:3419      ST [c_68656C64+0],R0
.org 0x2FA6
    JMP 0x2FD6 ; blocktris.c:3420      JMP L_418
.org 0x2FA9
    LD R0,[0x852B] ; blocktris.c:3422      LD R0,[c_68656C64]
.org 0x2FAD
    LDI R1,0x00 ; blocktris.c:3423      LDI R1,0
.org 0x2FB0
    OR R0,R1 ; blocktris.c:3424      OR R0,R1
.org 0x2FB2
    LDI16 RP0,0x0000 ; blocktris.c:3425      LDI16 RP0,0
.org 0x2FB6
    BNE +2 ; blocktris.c:3426      BNE +2
.org 0x2FB8
    INC16 RP0 ; blocktris.c:3427      INC16 RP0
.org 0x2FBA
    OR R0,R1 ; blocktris.c:3428      OR R0,R1
.org 0x2FBC
    BNE +3 ; blocktris.c:3429      BNE +3
.org 0x2FBE
    JMP 0x2FD6 ; blocktris.c:3430      JMP L_419
.org 0x2FC1
    LDI16 RP0,0x0001 ; blocktris.c:3431      LDI16 RP0,0x0001
.org 0x2FC5
    LDI R1,0x00 ; blocktris.c:3432      LDI R1,0
.org 0x2FC8
    ST [0x852B],R0 ; blocktris.c:3433      ST [c_68656C64+0],R0
.org 0x2FCC
    LDI16 RP0,0x0001 ; blocktris.c:3434      LDI16 RP0,0x0001
.org 0x2FD0
    LDI R1,0x00 ; blocktris.c:3435      LDI R1,0
.org 0x2FD3
    STXI [RP3+3],R0 ; blocktris.c:3436      STXI [RP3+3],R0
.org 0x2FD6
    LDI16 RP0,0x0000 ; blocktris.c:3442      LDI16 RP0,0x0000
.org 0x2FDA
    LDI R1,0x00 ; blocktris.c:3443      LDI R1,0
.org 0x2FDD
    ST [0x8529],R0 ; blocktris.c:3444      ST [c_6272+0],R0
.org 0x2FE1
    LDI16 RP0,0x0000 ; blocktris.c:3445      LDI16 RP0,0x0000
.org 0x2FE5
    LDI R1,0x00 ; blocktris.c:3446      LDI R1,0
.org 0x2FE8
    ST [0x852A],R0 ; blocktris.c:3447      ST [c_657874+0],R0
.org 0x2FEC
    LDXI R0,[RP3+2] ; blocktris.c:3453      LDXI R0,[RP3+2]
.org 0x2FEF
    LDI R1,0x00 ; blocktris.c:3454      LDI R1,0
.org 0x2FF2
    INC16 RP0 ; blocktris.c:3455      INC16 RP0
.org 0x2FF4
    LDI R1,0x00 ; blocktris.c:3456      LDI R1,0
.org 0x2FF7
    STXI [RP3+2],R0 ; blocktris.c:3457      STXI [RP3+2],R0
.org 0x2FFA
    JMP 0x2EF6 ; blocktris.c:3458      JMP L_401
.org 0x2FFD
    LDXI R0,[RP3+3] ; blocktris.c:3461      LDXI R0,[RP3+3]
.org 0x3000
    LDI R1,0x00 ; blocktris.c:3462      LDI R1,0
.org 0x3003
    LDI R1,0x00 ; blocktris.c:3463      LDI R1,0
.org 0x3006
    JMP 0x300D ; blocktris.c:3464      JMP L_394
.org 0x3009
    LDI16 RP0,0x0000 ; blocktris.c:3466      LDI16 RP0,0
.org 0x300D
    LDI16 RP1,0x0008 ; blocktris.c:3468      LDI16 RP1,8
.org 0x3011
    ADD16 RP3,RP1 ; blocktris.c:3469      ADD16 RP3,RP1
.org 0x3013
    RET ; blocktris.c:3470      RET
.org 0x3014
    LDI16 RP1,0x0010 ; blocktris.c:3474      LDI16 RP1,16
.org 0x3018
    SUB16 RP3,RP1 ; blocktris.c:3475      SUB16 RP3,RP1
.org 0x301A
    LDI16 RP1,0xA000 ; blocktris.c:3476      LDI16 RP1,0xA000
.org 0x301E
    CMP16 RP3,RP1 ; blocktris.c:3477      CMP16 RP3,RP1
.org 0x3020
    BHS +3 ; blocktris.c:3478      BHS +3
.org 0x3022
    JMP 0x36E3 ; blocktris.c:3479      JMP __frame_fault
.org 0x3025
    LDI16 RP0,0xF100 ; blocktris.c:3487      LDI16 RP0,0xF100
.org 0x3029
    PUSH16 RP0 ; blocktris.c:3488      PUSH16 RP0
.org 0x302B
    LDI16 RP0,0x0000 ; blocktris.c:3489      LDI16 RP0,0x0000
.org 0x302F
    LDI R1,0x00 ; blocktris.c:3490      LDI R1,0
.org 0x3032
    POP16 RP1 ; blocktris.c:3491      POP16 RP1
.org 0x3034
    STX [RP1],R0 ; blocktris.c:3492      STX [RP1],R0
.org 0x3036
    LDI16 RP0,0xF107 ; blocktris.c:3493      LDI16 RP0,0xF107
.org 0x303A
    PUSH16 RP0 ; blocktris.c:3494      PUSH16 RP0
.org 0x303C
    LDI16 RP0,0x0001 ; blocktris.c:3495      LDI16 RP0,0x0001
.org 0x3040
    LDI R1,0x00 ; blocktris.c:3496      LDI R1,0
.org 0x3043
    POP16 RP1 ; blocktris.c:3497      POP16 RP1
.org 0x3045
    STX [RP1],R0 ; blocktris.c:3498      STX [RP1],R0
.org 0x3047
    LDI16 RP0,0xF108 ; blocktris.c:3499      LDI16 RP0,0xF108
.org 0x304B
    PUSH16 RP0 ; blocktris.c:3500      PUSH16 RP0
.org 0x304D
    LDI16 RP0,0x0000 ; blocktris.c:3501      LDI16 RP0,0x0000
.org 0x3051
    LDI R1,0x00 ; blocktris.c:3502      LDI R1,0
.org 0x3054
    POP16 RP1 ; blocktris.c:3503      POP16 RP1
.org 0x3056
    STX [RP1],R0 ; blocktris.c:3504      STX [RP1],R0
.org 0x3058
    LDI16 RP0,0xF109 ; blocktris.c:3505      LDI16 RP0,0xF109
.org 0x305C
    PUSH16 RP0 ; blocktris.c:3506      PUSH16 RP0
.org 0x305E
    LDI16 RP0,0x0000 ; blocktris.c:3507      LDI16 RP0,0x0000
.org 0x3062
    LDI R1,0x00 ; blocktris.c:3508      LDI R1,0
.org 0x3065
    POP16 RP1 ; blocktris.c:3509      POP16 RP1
.org 0x3067
    STX [RP1],R0 ; blocktris.c:3510      STX [RP1],R0
.org 0x3069
    LDI16 RP0,0xF600 ; blocktris.c:3511      LDI16 RP0,0xF600
.org 0x306D
    PUSH16 RP0 ; blocktris.c:3512      PUSH16 RP0
.org 0x306F
    CALL 0x1136 ; blocktris.c:3513      CALL c_61646472657373
.org 0x3072
    ADJSP +2 ; blocktris.c:3514      ADJSP +2
.org 0x3074
    LDI16 RP0,0x0000 ; blocktris.c:3515      LDI16 RP0,0x0000
.org 0x3078
    STXI16 [RP3+0],RP0 ; blocktris.c:3516      STXI16 [RP3+0],RP0
.org 0x307B
    LDXI16 RP0,[RP3+0] ; blocktris.c:3518      LDXI16 RP0,[RP3+0]
.org 0x307E
    LDI16 RP1,0x0200 ; blocktris.c:3519      LDI16 RP1,0x0200
.org 0x3082
    CMP16 RP0,RP1 ; blocktris.c:3520      CMP16 RP0,RP1
.org 0x3084
    BLO +3 ; blocktris.c:3521      BLO +3
.org 0x3086
    JMP 0x30A5 ; blocktris.c:3522      JMP L_434
.org 0x3089
    LDI16 RP0,0xF106 ; blocktris.c:3523      LDI16 RP0,0xF106
.org 0x308D
    PUSH16 RP0 ; blocktris.c:3524      PUSH16 RP0
.org 0x308F
    LDI16 RP0,0x0000 ; blocktris.c:3525      LDI16 RP0,0x0000
.org 0x3093
    LDI R1,0x00 ; blocktris.c:3526      LDI R1,0
.org 0x3096
    POP16 RP1 ; blocktris.c:3527      POP16 RP1
.org 0x3098
    STX [RP1],R0 ; blocktris.c:3528      STX [RP1],R0
.org 0x309A
    LDXI16 RP0,[RP3+0] ; blocktris.c:3530      LDXI16 RP0,[RP3+0]
.org 0x309D
    INC16 RP0 ; blocktris.c:3531      INC16 RP0
.org 0x309F
    STXI16 [RP3+0],RP0 ; blocktris.c:3532      STXI16 [RP3+0],RP0
.org 0x30A2
    JMP 0x307B ; blocktris.c:3533      JMP L_432
.org 0x30A5
    CALL 0x16BF ; blocktris.c:3536      CALL c_617274
.org 0x30A8
    LDI16 RP0,0xF110 ; blocktris.c:3537      LDI16 RP0,0xF110
.org 0x30AC
    PUSH16 RP0 ; blocktris.c:3538      PUSH16 RP0
.org 0x30AE
    LDI16 RP0,0x0000 ; blocktris.c:3539      LDI16 RP0,0x0000
.org 0x30B2
    LDI R1,0x00 ; blocktris.c:3540      LDI R1,0
.org 0x30B5
    POP16 RP1 ; blocktris.c:3541      POP16 RP1
.org 0x30B7
    STX [RP1],R0 ; blocktris.c:3542      STX [RP1],R0
.org 0x30B9
    LDI16 RP0,0xF111 ; blocktris.c:3543      LDI16 RP0,0xF111
.org 0x30BD
    PUSH16 RP0 ; blocktris.c:3544      PUSH16 RP0
.org 0x30BF
    LDI16 RP0,0x0000 ; blocktris.c:3545      LDI16 RP0,0x0000
.org 0x30C3
    LDI R1,0x00 ; blocktris.c:3546      LDI R1,0
.org 0x30C6
    POP16 RP1 ; blocktris.c:3547      POP16 RP1
.org 0x30C8
    STX [RP1],R0 ; blocktris.c:3548      STX [RP1],R0
.org 0x30CA
    LDI16 RP0,0x0000 ; blocktris.c:3549      LDI16 RP0,0x0000
.org 0x30CE
    STXI16 [RP3+0],RP0 ; blocktris.c:3550      STXI16 [RP3+0],RP0
.org 0x30D1
    LDXI16 RP0,[RP3+0] ; blocktris.c:3552      LDXI16 RP0,[RP3+0]
.org 0x30D4
    LDI16 RP1,0x0020 ; blocktris.c:3553      LDI16 RP1,0x0020
.org 0x30D8
    CMP16 RP0,RP1 ; blocktris.c:3554      CMP16 RP0,RP1
.org 0x30DA
    BLO +3 ; blocktris.c:3555      BLO +3
.org 0x30DC
    JMP 0x3105 ; blocktris.c:3556      JMP L_438
.org 0x30DF
    LDI16 RP0,0xF112 ; blocktris.c:3557      LDI16 RP0,0xF112
.org 0x30E3
    PUSH16 RP0 ; blocktris.c:3558      PUSH16 RP0
.org 0x30E5
    LDI16 RP0,0x8509 ; blocktris.c:3559      LDI16 RP0,c_636F6C6F7273
.org 0x30E9
    LDXI16 RP1,[RP3+0] ; blocktris.c:3560      LDXI16 RP1,[RP3+0]
.org 0x30EC
    ADD16 RP0,RP1 ; blocktris.c:3561      ADD16 RP0,RP1
.org 0x30EE
    LDX R0,[RP0] ; blocktris.c:3562      LDX R0,[RP0]
.org 0x30F0
    LDI R1,0x00 ; blocktris.c:3563      LDI R1,0
.org 0x30F3
    LDI R1,0x00 ; blocktris.c:3564      LDI R1,0
.org 0x30F6
    POP16 RP1 ; blocktris.c:3565      POP16 RP1
.org 0x30F8
    STX [RP1],R0 ; blocktris.c:3566      STX [RP1],R0
.org 0x30FA
    LDXI16 RP0,[RP3+0] ; blocktris.c:3568      LDXI16 RP0,[RP3+0]
.org 0x30FD
    INC16 RP0 ; blocktris.c:3569      INC16 RP0
.org 0x30FF
    STXI16 [RP3+0],RP0 ; blocktris.c:3570      STXI16 [RP3+0],RP0
.org 0x3102
    JMP 0x30D1 ; blocktris.c:3571      JMP L_436
.org 0x3105
    LDI16 RP0,0xF200 ; blocktris.c:3574      LDI16 RP0,0xF200
.org 0x3109
    PUSH16 RP0 ; blocktris.c:3575      PUSH16 RP0
.org 0x310B
    LDI16 RP0,0x0001 ; blocktris.c:3576      LDI16 RP0,0x0001
.org 0x310F
    LDI R1,0x00 ; blocktris.c:3577      LDI R1,0
.org 0x3112
    POP16 RP1 ; blocktris.c:3578      POP16 RP1
.org 0x3114
    STX [RP1],R0 ; blocktris.c:3579      STX [RP1],R0
.org 0x3116
    LDI16 RP0,0xF201 ; blocktris.c:3580      LDI16 RP0,0xF201
.org 0x311A
    PUSH16 RP0 ; blocktris.c:3581      PUSH16 RP0
.org 0x311C
    LDI16 RP0,0x00B4 ; blocktris.c:3582      LDI16 RP0,0x00B4
.org 0x3120
    LDI R1,0x00 ; blocktris.c:3583      LDI R1,0
.org 0x3123
    POP16 RP1 ; blocktris.c:3584      POP16 RP1
.org 0x3125
    STX [RP1],R0 ; blocktris.c:3585      STX [RP1],R0
.org 0x3127
    LDI16 RP0,0x0000 ; blocktris.c:3586      LDI16 RP0,0x0000
.org 0x312B
    LDI R1,0x00 ; blocktris.c:3587      LDI R1,0
.org 0x312E
    PUSH16 RP0 ; blocktris.c:3588      PUSH16 RP0
.org 0x3130
    LDI16 RP0,0x006E ; blocktris.c:3589      LDI16 RP0,0x006E
.org 0x3134
    LDI R1,0x00 ; blocktris.c:3590      LDI R1,0
.org 0x3137
    PUSH16 RP0 ; blocktris.c:3591      PUSH16 RP0
.org 0x3139
    LDI16 RP0,0x0064 ; blocktris.c:3592      LDI16 RP0,0x0064
.org 0x313D
    LDI R1,0x00 ; blocktris.c:3593      LDI R1,0
.org 0x3140
    PUSH16 RP0 ; blocktris.c:3594      PUSH16 RP0
.org 0x3142
    LDI16 RP0,0x0010 ; blocktris.c:3595      LDI16 RP0,0x0010
.org 0x3146
    LDI R1,0x00 ; blocktris.c:3596      LDI R1,0
.org 0x3149
    PUSH16 RP0 ; blocktris.c:3597      PUSH16 RP0
.org 0x314B
    LDI16 RP0,0x0055 ; blocktris.c:3598      LDI16 RP0,0x0055
.org 0x314F
    LDI R1,0x00 ; blocktris.c:3599      LDI R1,0
.org 0x3152
    PUSH16 RP0 ; blocktris.c:3600      PUSH16 RP0
.org 0x3154
    CALL 0x1358 ; blocktris.c:3601      CALL c_766F696365
.org 0x3157
    ADJSP +10 ; blocktris.c:3602      ADJSP +10
.org 0x3159
    LDI16 RP0,0x0001 ; blocktris.c:3603      LDI16 RP0,0x0001
.org 0x315D
    LDI R1,0x00 ; blocktris.c:3604      LDI R1,0
.org 0x3160
    PUSH16 RP0 ; blocktris.c:3605      PUSH16 RP0
.org 0x3162
    LDI16 RP0,0x0064 ; blocktris.c:3606      LDI16 RP0,0x0064
.org 0x3166
    LDI R1,0x00 ; blocktris.c:3607      LDI R1,0
.org 0x3169
    PUSH16 RP0 ; blocktris.c:3608      PUSH16 RP0
.org 0x316B
    LDI16 RP0,0x00A0 ; blocktris.c:3609      LDI16 RP0,0x00A0
.org 0x316F
    LDI R1,0x00 ; blocktris.c:3610      LDI R1,0
.org 0x3172
    PUSH16 RP0 ; blocktris.c:3611      PUSH16 RP0
.org 0x3174
    LDI16 RP0,0x0020 ; blocktris.c:3612      LDI16 RP0,0x0020
.org 0x3178
    LDI R1,0x00 ; blocktris.c:3613      LDI R1,0
.org 0x317B
    PUSH16 RP0 ; blocktris.c:3614      PUSH16 RP0
.org 0x317D
    LDI16 RP0,0x0073 ; blocktris.c:3615      LDI16 RP0,0x0073
.org 0x3181
    LDI R1,0x00 ; blocktris.c:3616      LDI R1,0
.org 0x3184
    PUSH16 RP0 ; blocktris.c:3617      PUSH16 RP0
.org 0x3186
    CALL 0x1358 ; blocktris.c:3618      CALL c_766F696365
.org 0x3189
    ADJSP +10 ; blocktris.c:3619      ADJSP +10
.org 0x318B
    LDI16 RP0,0x0002 ; blocktris.c:3620      LDI16 RP0,0x0002
.org 0x318F
    LDI R1,0x00 ; blocktris.c:3621      LDI R1,0
.org 0x3192
    PUSH16 RP0 ; blocktris.c:3622      PUSH16 RP0
.org 0x3194
    LDI16 RP0,0x003C ; blocktris.c:3623      LDI16 RP0,0x003C
.org 0x3198
    LDI R1,0x00 ; blocktris.c:3624      LDI R1,0
.org 0x319B
    PUSH16 RP0 ; blocktris.c:3625      PUSH16 RP0
.org 0x319D
    LDI16 RP0,0x00CD ; blocktris.c:3626      LDI16 RP0,0x00CD
.org 0x31A1
    LDI R1,0x00 ; blocktris.c:3627      LDI R1,0
.org 0x31A4
    PUSH16 RP0 ; blocktris.c:3628      PUSH16 RP0
.org 0x31A6
    LDI16 RP0,0x0030 ; blocktris.c:3629      LDI16 RP0,0x0030
.org 0x31AA
    LDI R1,0x00 ; blocktris.c:3630      LDI R1,0
.org 0x31AD
    PUSH16 RP0 ; blocktris.c:3631      PUSH16 RP0
.org 0x31AF
    LDI16 RP0,0x0046 ; blocktris.c:3632      LDI16 RP0,0x0046
.org 0x31B3
    LDI R1,0x00 ; blocktris.c:3633      LDI R1,0
.org 0x31B6
    PUSH16 RP0 ; blocktris.c:3634      PUSH16 RP0
.org 0x31B8
    CALL 0x1358 ; blocktris.c:3635      CALL c_766F696365
.org 0x31BB
    ADJSP +10 ; blocktris.c:3636      ADJSP +10
.org 0x31BD
    LDI16 RP0,0x0003 ; blocktris.c:3637      LDI16 RP0,0x0003
.org 0x31C1
    LDI R1,0x00 ; blocktris.c:3638      LDI R1,0
.org 0x31C4
    PUSH16 RP0 ; blocktris.c:3639      PUSH16 RP0
.org 0x31C6
    LDI16 RP0,0x0096 ; blocktris.c:3640      LDI16 RP0,0x0096
.org 0x31CA
    LDI R1,0x00 ; blocktris.c:3641      LDI R1,0
.org 0x31CD
    PUSH16 RP0 ; blocktris.c:3642      PUSH16 RP0
.org 0x31CF
    LDI16 RP0,0x0080 ; blocktris.c:3643      LDI16 RP0,0x0080
.org 0x31D3
    LDI R1,0x00 ; blocktris.c:3644      LDI R1,0
.org 0x31D6
    PUSH16 RP0 ; blocktris.c:3645      PUSH16 RP0
.org 0x31D8
    LDI16 RP0,0x0040 ; blocktris.c:3646      LDI16 RP0,0x0040
.org 0x31DC
    LDI R1,0x00 ; blocktris.c:3647      LDI R1,0
.org 0x31DF
    PUSH16 RP0 ; blocktris.c:3648      PUSH16 RP0
.org 0x31E1
    LDI16 RP0,0x0091 ; blocktris.c:3649      LDI16 RP0,0x0091
.org 0x31E5
    LDI R1,0x00 ; blocktris.c:3650      LDI R1,0
.org 0x31E8
    PUSH16 RP0 ; blocktris.c:3651      PUSH16 RP0
.org 0x31EA
    CALL 0x1358 ; blocktris.c:3652      CALL c_766F696365
.org 0x31ED
    ADJSP +10 ; blocktris.c:3653      ADJSP +10
.org 0x31EF
    CALL 0x2E22 ; blocktris.c:3654      CALL c_7469746C65
.org 0x31F2
    LDI16 RP0,0x0000 ; blocktris.c:3655      LDI16 RP0,0x0000
.org 0x31F6
    LDI R1,0x00 ; blocktris.c:3656      LDI R1,0
.org 0x31F9
    STXI [RP3+6],R0 ; blocktris.c:3657      STXI [RP3+6],R0
.org 0x31FC
    LDI16 RP0,0x0001 ; blocktris.c:3659      LDI16 RP0,0x0001
.org 0x3200
    OR R0,R1 ; blocktris.c:3660      OR R0,R1
.org 0x3202
    BNE +3 ; blocktris.c:3661      BNE +3
.org 0x3204
    JMP 0x36D1 ; blocktris.c:3662      JMP L_442
.org 0x3207
    LDI16 RP0,0xF101 ; blocktris.c:3664      LDI16 RP0,0xF101
.org 0x320B
    LDX R0,[RP0] ; blocktris.c:3665      LDX R0,[RP0]
.org 0x320D
    LDI R1,0x00 ; blocktris.c:3666      LDI R1,0
.org 0x3210
    LDI16 RP1,0x0001 ; blocktris.c:3667      LDI16 RP1,0x0001
.org 0x3214
    AND R0,R2 ; blocktris.c:3668      AND R0,R2
.org 0x3216
    AND R1,R3 ; blocktris.c:3669      AND R1,R3
.org 0x3218
    OR R0,R1 ; blocktris.c:3670      OR R0,R1
.org 0x321A
    BNE +3 ; blocktris.c:3671      BNE +3
.org 0x321C
    JMP 0x3222 ; blocktris.c:3672      JMP L_447
.org 0x321F
    JMP 0x3207 ; blocktris.c:3675      JMP L_445
.org 0x3222
    LDI16 RP0,0xF101 ; blocktris.c:3679      LDI16 RP0,0xF101
.org 0x3226
    LDX R0,[RP0] ; blocktris.c:3680      LDX R0,[RP0]
.org 0x3228
    LDI R1,0x00 ; blocktris.c:3681      LDI R1,0
.org 0x322B
    LDI16 RP1,0x0001 ; blocktris.c:3682      LDI16 RP1,0x0001
.org 0x322F
    AND R0,R2 ; blocktris.c:3683      AND R0,R2
.org 0x3231
    AND R1,R3 ; blocktris.c:3684      AND R1,R3
.org 0x3233
    OR R0,R1 ; blocktris.c:3685      OR R0,R1
.org 0x3235
    LDI16 RP0,0x0000 ; blocktris.c:3686      LDI16 RP0,0
.org 0x3239
    BNE +2 ; blocktris.c:3687      BNE +2
.org 0x323B
    INC16 RP0 ; blocktris.c:3688      INC16 RP0
.org 0x323D
    OR R0,R1 ; blocktris.c:3689      OR R0,R1
.org 0x323F
    BNE +3 ; blocktris.c:3690      BNE +3
.org 0x3241
    JMP 0x3247 ; blocktris.c:3691      JMP L_452
.org 0x3244
    JMP 0x3222 ; blocktris.c:3694      JMP L_450
.org 0x3247
    CALL 0x1B81 ; blocktris.c:3697      CALL c_6D75736963
.org 0x324A
    CALL 0x2ED1 ; blocktris.c:3698      CALL c_73706163655F6576656E74
.org 0x324D
    LDI R1,0x00 ; blocktris.c:3699      LDI R1,0
.org 0x3250
    STXI [RP3+4],R0 ; blocktris.c:3700      STXI [RP3+4],R0
.org 0x3253
    LDI16 RP0,0xF410 ; blocktris.c:3701      LDI16 RP0,0xF410
.org 0x3257
    LDX R0,[RP0] ; blocktris.c:3702      LDX R0,[RP0]
.org 0x3259
    LDI R1,0x00 ; blocktris.c:3703      LDI R1,0
.org 0x325C
    LDI R1,0x00 ; blocktris.c:3704      LDI R1,0
.org 0x325F
    STXI [RP3+2],R0 ; blocktris.c:3705      STXI [RP3+2],R0
.org 0x3262
    LDXI R0,[RP3+2] ; blocktris.c:3706      LDXI R0,[RP3+2]
.org 0x3265
    LDI R1,0x00 ; blocktris.c:3707      LDI R1,0
.org 0x3268
    PUSH16 RP0 ; blocktris.c:3708      PUSH16 RP0
.org 0x326A
    LD R0,[0x84F9] ; blocktris.c:3709      LD R0,[c_70726576696F7573]
.org 0x326E
    LDI R1,0x00 ; blocktris.c:3710      LDI R1,0
.org 0x3271
    NOT R0 ; blocktris.c:3711      NOT R0
.org 0x3273
    NOT R1 ; blocktris.c:3712      NOT R1
.org 0x3275
    MOV16 RP1,RP0 ; blocktris.c:3713      MOV16 RP1,RP0
.org 0x3277
    POP16 RP0 ; blocktris.c:3714      POP16 RP0
.org 0x3279
    AND R0,R2 ; blocktris.c:3715      AND R0,R2
.org 0x327B
    AND R1,R3 ; blocktris.c:3716      AND R1,R3
.org 0x327D
    LDI R1,0x00 ; blocktris.c:3717      LDI R1,0
.org 0x3280
    LDI R1,0x00 ; blocktris.c:3718      LDI R1,0
.org 0x3283
    STXI [RP3+3],R0 ; blocktris.c:3719      STXI [RP3+3],R0
.org 0x3286
    LDXI R0,[RP3+2] ; blocktris.c:3720      LDXI R0,[RP3+2]
.org 0x3289
    LDI R1,0x00 ; blocktris.c:3721      LDI R1,0
.org 0x328C
    LDI R1,0x00 ; blocktris.c:3722      LDI R1,0
.org 0x328F
    ST [0x84F9],R0 ; blocktris.c:3723      ST [c_70726576696F7573+0],R0
.org 0x3293
    LDXI R0,[RP3+2] ; blocktris.c:3724      LDXI R0,[RP3+2]
.org 0x3296
    LDI R1,0x00 ; blocktris.c:3725      LDI R1,0
.org 0x3299
    LDI16 RP1,0x0004 ; blocktris.c:3726      LDI16 RP1,0x0004
.org 0x329D
    AND R0,R2 ; blocktris.c:3727      AND R0,R2
.org 0x329F
    AND R1,R3 ; blocktris.c:3728      AND R1,R3
.org 0x32A1
    OR R0,R1 ; blocktris.c:3729      OR R0,R1
.org 0x32A3
    BNE +3 ; blocktris.c:3730      BNE +3
.org 0x32A5
    JMP 0x32C3 ; blocktris.c:3731      JMP L_454
.org 0x32A8
    CALL 0x1A74 ; blocktris.c:3732      CALL c_73696C656E6365
.org 0x32AB
    LDI16 RP0,0xF200 ; blocktris.c:3733      LDI16 RP0,0xF200
.org 0x32AF
    PUSH16 RP0 ; blocktris.c:3734      PUSH16 RP0
.org 0x32B1
    LDI16 RP0,0x0000 ; blocktris.c:3735      LDI16 RP0,0x0000
.org 0x32B5
    LDI R1,0x00 ; blocktris.c:3736      LDI R1,0
.org 0x32B8
    POP16 RP1 ; blocktris.c:3737      POP16 RP1
.org 0x32BA
    STX [RP1],R0 ; blocktris.c:3738      STX [RP1],R0
.org 0x32BC
    LDI16 RP0,0x0000 ; blocktris.c:3739      LDI16 RP0,0x0000
.org 0x32C0
    JMP 0x36DC ; blocktris.c:3740      JMP L_422
.org 0x32C3
    LD R0,[0x84F5] ; blocktris.c:3743      LD R0,[c_7374617465]
.org 0x32C7
    LDI R1,0x00 ; blocktris.c:3744      LDI R1,0
.org 0x32CA
    LDI16 RP1,0x0000 ; blocktris.c:3745      LDI16 RP1,0x0000
.org 0x32CE
    CMP16 RP0,RP1 ; blocktris.c:3746      CMP16 RP0,RP1
.org 0x32D0
    BEQ +3 ; blocktris.c:3747      BEQ +3
.org 0x32D2
    JMP 0x33BB ; blocktris.c:3748      JMP L_457
.org 0x32D5
    LDXI R0,[RP3+6] ; blocktris.c:3749      LDXI R0,[RP3+6]
.org 0x32D8
    LDI R1,0x00 ; blocktris.c:3750      LDI R1,0
.org 0x32DB
    INC16 RP0 ; blocktris.c:3751      INC16 RP0
.org 0x32DD
    LDI R1,0x00 ; blocktris.c:3752      LDI R1,0
.org 0x32E0
    STXI [RP3+6],R0 ; blocktris.c:3753      STXI [RP3+6],R0
.org 0x32E3
    CALL 0x1D1B ; blocktris.c:3754      CALL c_72616E646F6D5F62797465
.org 0x32E6
    LDXI R0,[RP3+6] ; blocktris.c:3755      LDXI R0,[RP3+6]
.org 0x32E9
    LDI R1,0x00 ; blocktris.c:3756      LDI R1,0
.org 0x32EC
    LDI16 RP1,0x0007 ; blocktris.c:3757      LDI16 RP1,0x0007
.org 0x32F0
    AND R0,R2 ; blocktris.c:3758      AND R0,R2
.org 0x32F2
    AND R1,R3 ; blocktris.c:3759      AND R1,R3
.org 0x32F4
    OR R0,R1 ; blocktris.c:3760      OR R0,R1
.org 0x32F6
    LDI16 RP0,0x0000 ; blocktris.c:3761      LDI16 RP0,0
.org 0x32FA
    BNE +2 ; blocktris.c:3762      BNE +2
.org 0x32FC
    INC16 RP0 ; blocktris.c:3763      INC16 RP0
.org 0x32FE
    OR R0,R1 ; blocktris.c:3764      OR R0,R1
.org 0x3300
    BNE +3 ; blocktris.c:3765      BNE +3
.org 0x3302
    JMP 0x33BB ; blocktris.c:3766      JMP L_460
.org 0x3305
    LDI16 RP0,0x000A ; blocktris.c:3767      LDI16 RP0,0x000A
.org 0x3309
    PUSH16 RP0 ; blocktris.c:3768      PUSH16 RP0
.org 0x330B
    LDXI R0,[RP3+6] ; blocktris.c:3769      LDXI R0,[RP3+6]
.org 0x330E
    LDI R1,0x00 ; blocktris.c:3770      LDI R1,0
.org 0x3311
    SAR R1 ; blocktris.c:3771      SAR R1
.org 0x3313
    RCR R0 ; blocktris.c:3772      RCR R0
.org 0x3315
    SAR R1 ; blocktris.c:3773      SAR R1
.org 0x3317
    RCR R0 ; blocktris.c:3774      RCR R0
.org 0x3319
    SAR R1 ; blocktris.c:3775      SAR R1
.org 0x331B
    RCR R0 ; blocktris.c:3776      RCR R0
.org 0x331D
    LDI16 RP1,0x000F ; blocktris.c:3777      LDI16 RP1,0x000F
.org 0x3321
    AND R0,R2 ; blocktris.c:3778      AND R0,R2
.org 0x3323
    AND R1,R3 ; blocktris.c:3779      AND R1,R3
.org 0x3325
    MOV16 RP1,RP0 ; blocktris.c:3780      MOV16 RP1,RP0
.org 0x3327
    POP16 RP0 ; blocktris.c:3781      POP16 RP0
.org 0x3329
    ADD16 RP0,RP1 ; blocktris.c:3782      ADD16 RP0,RP1
.org 0x332B
    LDI R1,0x00 ; blocktris.c:3783      LDI R1,0
.org 0x332E
    LDI R1,0x00 ; blocktris.c:3784      LDI R1,0
.org 0x3331
    PUSH16 RP0 ; blocktris.c:3785      PUSH16 RP0
.org 0x3333
    LDI16 RP0,0x000F ; blocktris.c:3786      LDI16 RP0,0x000F
.org 0x3337
    LDI R1,0x00 ; blocktris.c:3787      LDI R1,0
.org 0x333A
    PUSH16 RP0 ; blocktris.c:3788      PUSH16 RP0
.org 0x333C
    LDI16 RP0,0x0002 ; blocktris.c:3789      LDI16 RP0,0x0002
.org 0x3340
    PUSH16 RP0 ; blocktris.c:3790      PUSH16 RP0
.org 0x3342
    LDXI R0,[RP3+6] ; blocktris.c:3791      LDXI R0,[RP3+6]
.org 0x3345
    LDI R1,0x00 ; blocktris.c:3792      LDI R1,0
.org 0x3348
    SAR R1 ; blocktris.c:3793      SAR R1
.org 0x334A
    RCR R0 ; blocktris.c:3794      RCR R0
.org 0x334C
    SAR R1 ; blocktris.c:3795      SAR R1
.org 0x334E
    RCR R0 ; blocktris.c:3796      RCR R0
.org 0x3350
    SAR R1 ; blocktris.c:3797      SAR R1
.org 0x3352
    RCR R0 ; blocktris.c:3798      RCR R0
.org 0x3354
    LDI16 RP1,0x0007 ; blocktris.c:3799      LDI16 RP1,0x0007
.org 0x3358
    CALL 0x36FF ; blocktris.c:3800      CALL __sdiv
.org 0x335B
    MOV16 RP0,RP2 ; blocktris.c:3801      MOV16 RP0,RP2
.org 0x335D
    MOV16 RP1,RP0 ; blocktris.c:3802      MOV16 RP1,RP0
.org 0x335F
    POP16 RP0 ; blocktris.c:3803      POP16 RP0
.org 0x3361
    ADD16 RP0,RP1 ; blocktris.c:3804      ADD16 RP0,RP1
.org 0x3363
    LDI R1,0x00 ; blocktris.c:3805      LDI R1,0
.org 0x3366
    LDI R1,0x00 ; blocktris.c:3806      LDI R1,0
.org 0x3369
    PUSH16 RP0 ; blocktris.c:3807      PUSH16 RP0
.org 0x336B
    CALL 0x15DF ; blocktris.c:3808      CALL c_707574
.org 0x336E
    ADJSP +6 ; blocktris.c:3809      ADJSP +6
.org 0x3370
    LDI16 RP0,0x000A ; blocktris.c:3810      LDI16 RP0,0x000A
.org 0x3374
    PUSH16 RP0 ; blocktris.c:3811      PUSH16 RP0
.org 0x3376
    LDXI R0,[RP3+6] ; blocktris.c:3812      LDXI R0,[RP3+6]
.org 0x3379
    LDI R1,0x00 ; blocktris.c:3813      LDI R1,0
.org 0x337C
    SAR R1 ; blocktris.c:3814      SAR R1
.org 0x337E
    RCR R0 ; blocktris.c:3815      RCR R0
.org 0x3380
    SAR R1 ; blocktris.c:3816      SAR R1
.org 0x3382
    RCR R0 ; blocktris.c:3817      RCR R0
.org 0x3384
    SAR R1 ; blocktris.c:3818      SAR R1
.org 0x3386
    RCR R0 ; blocktris.c:3819      RCR R0
.org 0x3388
    LDI16 RP1,0x000F ; blocktris.c:3820      LDI16 RP1,0x000F
.org 0x338C
    ADD16 RP0,RP1 ; blocktris.c:3821      ADD16 RP0,RP1
.org 0x338E
    LDI16 RP1,0x000F ; blocktris.c:3822      LDI16 RP1,0x000F
.org 0x3392
    AND R0,R2 ; blocktris.c:3823      AND R0,R2
.org 0x3394
    AND R1,R3 ; blocktris.c:3824      AND R1,R3
.org 0x3396
    MOV16 RP1,RP0 ; blocktris.c:3825      MOV16 RP1,RP0
.org 0x3398
    POP16 RP0 ; blocktris.c:3826      POP16 RP0
.org 0x339A
    ADD16 RP0,RP1 ; blocktris.c:3827      ADD16 RP0,RP1
.org 0x339C
    LDI R1,0x00 ; blocktris.c:3828      LDI R1,0
.org 0x339F
    LDI R1,0x00 ; blocktris.c:3829      LDI R1,0
.org 0x33A2
    PUSH16 RP0 ; blocktris.c:3830      PUSH16 RP0
.org 0x33A4
    LDI16 RP0,0x000F ; blocktris.c:3831      LDI16 RP0,0x000F
.org 0x33A8
    LDI R1,0x00 ; blocktris.c:3832      LDI R1,0
.org 0x33AB
    PUSH16 RP0 ; blocktris.c:3833      PUSH16 RP0
.org 0x33AD
    LDI16 RP0,0x0000 ; blocktris.c:3834      LDI16 RP0,0x0000
.org 0x33B1
    LDI R1,0x00 ; blocktris.c:3835      LDI R1,0
.org 0x33B4
    PUSH16 RP0 ; blocktris.c:3836      PUSH16 RP0
.org 0x33B6
    CALL 0x15DF ; blocktris.c:3837      CALL c_707574
.org 0x33B9
    ADJSP +6 ; blocktris.c:3838      ADJSP +6
.org 0x33BB
    LDXI R0,[RP3+3] ; blocktris.c:3843      LDXI R0,[RP3+3]
.org 0x33BE
    LDI R1,0x00 ; blocktris.c:3844      LDI R1,0
.org 0x33C1
    LDI16 RP1,0x0008 ; blocktris.c:3845      LDI16 RP1,0x0008
.org 0x33C5
    AND R0,R2 ; blocktris.c:3846      AND R0,R2
.org 0x33C7
    AND R1,R3 ; blocktris.c:3847      AND R1,R3
.org 0x33C9
    OR R0,R1 ; blocktris.c:3848      OR R0,R1
.org 0x33CB
    BNE +3 ; blocktris.c:3849      BNE +3
.org 0x33CD
    JMP 0x3453 ; blocktris.c:3850      JMP L_463
.org 0x33D0
    LD R0,[0x84F5] ; blocktris.c:3851      LD R0,[c_7374617465]
.org 0x33D4
    LDI R1,0x00 ; blocktris.c:3852      LDI R1,0
.org 0x33D7
    LDI16 RP1,0x0001 ; blocktris.c:3853      LDI16 RP1,0x0001
.org 0x33DB
    CMP16 RP0,RP1 ; blocktris.c:3854      CMP16 RP0,RP1
.org 0x33DD
    BEQ +3 ; blocktris.c:3855      BEQ +3
.org 0x33DF
    JMP 0x3410 ; blocktris.c:3856      JMP L_466
.org 0x33E2
    LDI16 RP0,0x0003 ; blocktris.c:3857      LDI16 RP0,0x0003
.org 0x33E6
    LDI R1,0x00 ; blocktris.c:3858      LDI R1,0
.org 0x33E9
    ST [0x84F5],R0 ; blocktris.c:3859      ST [c_7374617465+0],R0
.org 0x33ED
    CALL 0x1A74 ; blocktris.c:3860      CALL c_73696C656E6365
.org 0x33F0
    LDI16 RP0,0x0017 ; blocktris.c:3861      LDI16 RP0,0x0017
.org 0x33F4
    LDI R1,0x00 ; blocktris.c:3862      LDI R1,0
.org 0x33F7
    PUSH16 RP0 ; blocktris.c:3863      PUSH16 RP0
.org 0x33F9
    LDI16 RP0,0x001B ; blocktris.c:3864      LDI16 RP0,0x001B
.org 0x33FD
    LDI R1,0x00 ; blocktris.c:3865      LDI R1,0
.org 0x3400
    PUSH16 RP0 ; blocktris.c:3866      PUSH16 RP0
.org 0x3402
    LDI16 RP0,0x3818 ; blocktris.c:3867      LDI16 RP0,str_15
.org 0x3406
    PUSH16 RP0 ; blocktris.c:3868      PUSH16 RP0
.org 0x3408
    CALL 0x12B5 ; blocktris.c:3869      CALL c_746578745F6174
.org 0x340B
    ADJSP +6 ; blocktris.c:3870      ADJSP +6
.org 0x340D
    JMP 0x3450 ; blocktris.c:3872      JMP L_467
.org 0x3410
    LD R0,[0x84F5] ; blocktris.c:3874      LD R0,[c_7374617465]
.org 0x3414
    LDI R1,0x00 ; blocktris.c:3875      LDI R1,0
.org 0x3417
    LDI16 RP1,0x0003 ; blocktris.c:3876      LDI16 RP1,0x0003
.org 0x341B
    CMP16 RP0,RP1 ; blocktris.c:3877      CMP16 RP0,RP1
.org 0x341D
    BEQ +3 ; blocktris.c:3878      BEQ +3
.org 0x341F
    JMP 0x344D ; blocktris.c:3879      JMP L_469
.org 0x3422
    LDI16 RP0,0x0001 ; blocktris.c:3880      LDI16 RP0,0x0001
.org 0x3426
    LDI R1,0x00 ; blocktris.c:3881      LDI R1,0
.org 0x3429
    ST [0x84F5],R0 ; blocktris.c:3882      ST [c_7374617465+0],R0
.org 0x342D
    LDI16 RP0,0x0017 ; blocktris.c:3883      LDI16 RP0,0x0017
.org 0x3431
    LDI R1,0x00 ; blocktris.c:3884      LDI R1,0
.org 0x3434
    PUSH16 RP0 ; blocktris.c:3885      PUSH16 RP0
.org 0x3436
    LDI16 RP0,0x001B ; blocktris.c:3886      LDI16 RP0,0x001B
.org 0x343A
    LDI R1,0x00 ; blocktris.c:3887      LDI R1,0
.org 0x343D
    PUSH16 RP0 ; blocktris.c:3888      PUSH16 RP0
.org 0x343F
    LDI16 RP0,0x381F ; blocktris.c:3889      LDI16 RP0,str_16
.org 0x3443
    PUSH16 RP0 ; blocktris.c:3890      PUSH16 RP0
.org 0x3445
    CALL 0x12B5 ; blocktris.c:3891      CALL c_746578745F6174
.org 0x3448
    ADJSP +6 ; blocktris.c:3892      ADJSP +6
.org 0x344A
    JMP 0x3450 ; blocktris.c:3894      JMP L_470
.org 0x344D
    CALL 0x2BA3 ; blocktris.c:3896      CALL c_73746172745F67616D65
.org 0x3450
    JMP 0x36CE ; blocktris.c:3899      JMP L_441
.org 0x3453
    LD R0,[0x84F5] ; blocktris.c:3902      LD R0,[c_7374617465]
.org 0x3457
    LDI R1,0x00 ; blocktris.c:3903      LDI R1,0
.org 0x345A
    LDI16 RP1,0x0001 ; blocktris.c:3904      LDI16 RP1,0x0001
.org 0x345E
    CMP16 RP0,RP1 ; blocktris.c:3905      CMP16 RP0,RP1
.org 0x3460
    BNE +3 ; blocktris.c:3906      BNE +3
.org 0x3462
    JMP 0x3468 ; blocktris.c:3907      JMP L_472
.org 0x3465
    JMP 0x36CE ; blocktris.c:3908      JMP L_441
.org 0x3468
    LDXI R0,[RP3+3] ; blocktris.c:3910      LDXI R0,[RP3+3]
.org 0x346B
    LDI R1,0x00 ; blocktris.c:3911      LDI R1,0
.org 0x346E
    LDI16 RP1,0x0011 ; blocktris.c:3912      LDI16 RP1,0x0011
.org 0x3472
    AND R0,R2 ; blocktris.c:3913      AND R0,R2
.org 0x3474
    AND R1,R3 ; blocktris.c:3914      AND R1,R3
.org 0x3476
    OR R0,R1 ; blocktris.c:3915      OR R0,R1
.org 0x3478
    BNE +3 ; blocktris.c:3916      BNE +3
.org 0x347A
    JMP 0x3480 ; blocktris.c:3917      JMP L_474
.org 0x347D
    CALL 0x2A21 ; blocktris.c:3918      CALL c_726F74617465
.org 0x3480
    LD R0,[0x84F8] ; blocktris.c:3920      LD R0,[c_726570656174]
.org 0x3484
    LDI R1,0x00 ; blocktris.c:3921      LDI R1,0
.org 0x3487
    OR R0,R1 ; blocktris.c:3922      OR R0,R1
.org 0x3489
    BNE +3 ; blocktris.c:3923      BNE +3
.org 0x348B
    JMP 0x349E ; blocktris.c:3924      JMP L_476
.org 0x348E
    LD R0,[0x84F8] ; blocktris.c:3925      LD R0,[c_726570656174]
.org 0x3492
    LDI R1,0x00 ; blocktris.c:3926      LDI R1,0
.org 0x3495
    DEC16 RP0 ; blocktris.c:3927      DEC16 RP0
.org 0x3497
    LDI R1,0x00 ; blocktris.c:3928      LDI R1,0
.org 0x349A
    ST [0x84F8],R0 ; blocktris.c:3929      ST [c_726570656174+0],R0
.org 0x349E
    LDXI R0,[RP3+2] ; blocktris.c:3931      LDXI R0,[RP3+2]
.org 0x34A1
    LDI R1,0x00 ; blocktris.c:3932      LDI R1,0
.org 0x34A4
    LDI16 RP1,0x00C0 ; blocktris.c:3933      LDI16 RP1,0x00C0
.org 0x34A8
    AND R0,R2 ; blocktris.c:3934      AND R0,R2
.org 0x34AA
    AND R1,R3 ; blocktris.c:3935      AND R1,R3
.org 0x34AC
    OR R0,R1 ; blocktris.c:3936      OR R0,R1
.org 0x34AE
    BNE +3 ; blocktris.c:3937      BNE +3
.org 0x34B0
    JMP 0x34F7 ; blocktris.c:3938      JMP L_480
.org 0x34B3
    LD R0,[0x84F8] ; blocktris.c:3939      LD R0,[c_726570656174]
.org 0x34B7
    LDI R1,0x00 ; blocktris.c:3940      LDI R1,0
.org 0x34BA
    OR R0,R1 ; blocktris.c:3941      OR R0,R1
.org 0x34BC
    LDI16 RP0,0x0000 ; blocktris.c:3942      LDI16 RP0,0
.org 0x34C0
    BNE +2 ; blocktris.c:3943      BNE +2
.org 0x34C2
    INC16 RP0 ; blocktris.c:3944      INC16 RP0
.org 0x34C4
    OR R0,R1 ; blocktris.c:3945      OR R0,R1
.org 0x34C6
    BEQ +3 ; blocktris.c:3946      BEQ +3
.org 0x34C8
    JMP 0x34E6 ; blocktris.c:3947      JMP L_482
.org 0x34CB
    LDXI R0,[RP3+3] ; blocktris.c:3948      LDXI R0,[RP3+3]
.org 0x34CE
    LDI R1,0x00 ; blocktris.c:3949      LDI R1,0
.org 0x34D1
    LDI16 RP1,0x00C0 ; blocktris.c:3950      LDI16 RP1,0x00C0
.org 0x34D5
    AND R0,R2 ; blocktris.c:3951      AND R0,R2
.org 0x34D7
    AND R1,R3 ; blocktris.c:3952      AND R1,R3
.org 0x34D9
    OR R0,R1 ; blocktris.c:3953      OR R0,R1
.org 0x34DB
    LDI16 RP0,0x0000 ; blocktris.c:3954      LDI16 RP0,0
.org 0x34DF
    BEQ +2 ; blocktris.c:3955      BEQ +2
.org 0x34E1
    INC16 RP0 ; blocktris.c:3956      INC16 RP0
.org 0x34E3
    JMP 0x34EA ; blocktris.c:3957      JMP L_483
.org 0x34E6
    LDI16 RP0,0x0001 ; blocktris.c:3959      LDI16 RP0,1
.org 0x34EA
    OR R0,R1 ; blocktris.c:3961      OR R0,R1
.org 0x34EC
    LDI16 RP0,0x0000 ; blocktris.c:3962      LDI16 RP0,0
.org 0x34F0
    BEQ +2 ; blocktris.c:3963      BEQ +2
.org 0x34F2
    INC16 RP0 ; blocktris.c:3964      INC16 RP0
.org 0x34F4
    JMP 0x34FB ; blocktris.c:3965      JMP L_481
.org 0x34F7
    LDI16 RP0,0x0000 ; blocktris.c:3967      LDI16 RP0,0
.org 0x34FB
    OR R0,R1 ; blocktris.c:3969      OR R0,R1
.org 0x34FD
    BNE +3 ; blocktris.c:3970      BNE +3
.org 0x34FF
    JMP 0x35D8 ; blocktris.c:3971      JMP L_478
.org 0x3502
    LDI16 RP0,0x0005 ; blocktris.c:3972      LDI16 RP0,0x0005
.org 0x3506
    LDI R1,0x00 ; blocktris.c:3973      LDI R1,0
.org 0x3509
    ST [0x84F8],R0 ; blocktris.c:3974      ST [c_726570656174+0],R0
.org 0x350D
    LDXI R0,[RP3+2] ; blocktris.c:3975      LDXI R0,[RP3+2]
.org 0x3510
    LDI R1,0x00 ; blocktris.c:3976      LDI R1,0
.org 0x3513
    LDI16 RP1,0x0040 ; blocktris.c:3977      LDI16 RP1,0x0040
.org 0x3517
    AND R0,R2 ; blocktris.c:3978      AND R0,R2
.org 0x3519
    AND R1,R3 ; blocktris.c:3979      AND R1,R3
.org 0x351B
    OR R0,R1 ; blocktris.c:3980      OR R0,R1
.org 0x351D
    BNE +3 ; blocktris.c:3981      BNE +3
.org 0x351F
    JMP 0x354E ; blocktris.c:3982      JMP L_487
.org 0x3522
    LD16 RP0,[0x8505] ; blocktris.c:3983      LD16 RP0,[c_7078]
.org 0x3526
    DEC16 RP0 ; blocktris.c:3984      DEC16 RP0
.org 0x3528
    PUSH16 RP0 ; blocktris.c:3985      PUSH16 RP0
.org 0x352A
    LD16 RP0,[0x8507] ; blocktris.c:3986      LD16 RP0,[c_7079]
.org 0x352E
    PUSH16 RP0 ; blocktris.c:3987      PUSH16 RP0
.org 0x3530
    LD R0,[0x84F2] ; blocktris.c:3988      LD R0,[c_726F74]
.org 0x3534
    LDI R1,0x00 ; blocktris.c:3989      LDI R1,0
.org 0x3537
    LDI R1,0x00 ; blocktris.c:3990      LDI R1,0
.org 0x353A
    PUSH16 RP0 ; blocktris.c:3991      PUSH16 RP0
.org 0x353C
    CALL 0x1F5E ; blocktris.c:3992      CALL c_66697473
.org 0x353F
    ADJSP +6 ; blocktris.c:3993      ADJSP +6
.org 0x3541
    OR R0,R1 ; blocktris.c:3994      OR R0,R1
.org 0x3543
    LDI16 RP0,0x0000 ; blocktris.c:3995      LDI16 RP0,0
.org 0x3547
    BEQ +2 ; blocktris.c:3996      BEQ +2
.org 0x3549
    INC16 RP0 ; blocktris.c:3997      INC16 RP0
.org 0x354B
    JMP 0x3552 ; blocktris.c:3998      JMP L_488
.org 0x354E
    LDI16 RP0,0x0000 ; blocktris.c:4000      LDI16 RP0,0
.org 0x3552
    OR R0,R1 ; blocktris.c:4002      OR R0,R1
.org 0x3554
    BNE +3 ; blocktris.c:4003      BNE +3
.org 0x3556
    JMP 0x3574 ; blocktris.c:4004      JMP L_485
.org 0x3559
    LD16 RP0,[0x8505] ; blocktris.c:4005      LD16 RP0,[c_7078]
.org 0x355D
    DEC16 RP0 ; blocktris.c:4006      DEC16 RP0
.org 0x355F
    ST16 [0x8505],RP0 ; blocktris.c:4007      ST16 [c_7078+0],RP0
.org 0x3563
    LDI16 RP0,0x0000 ; blocktris.c:4008      LDI16 RP0,0x0000
.org 0x3567
    LDI R1,0x00 ; blocktris.c:4009      LDI R1,0
.org 0x356A
    PUSH16 RP0 ; blocktris.c:4010      PUSH16 RP0
.org 0x356C
    CALL 0x1AD7 ; blocktris.c:4011      CALL c_656666656374
.org 0x356F
    ADJSP +2 ; blocktris.c:4012      ADJSP +2
.org 0x3571
    JMP 0x35D8 ; blocktris.c:4014      JMP L_486
.org 0x3574
    LDXI R0,[RP3+2] ; blocktris.c:4016      LDXI R0,[RP3+2]
.org 0x3577
    LDI R1,0x00 ; blocktris.c:4017      LDI R1,0
.org 0x357A
    LDI16 RP1,0x0080 ; blocktris.c:4018      LDI16 RP1,0x0080
.org 0x357E
    AND R0,R2 ; blocktris.c:4019      AND R0,R2
.org 0x3580
    AND R1,R3 ; blocktris.c:4020      AND R1,R3
.org 0x3582
    OR R0,R1 ; blocktris.c:4021      OR R0,R1
.org 0x3584
    BNE +3 ; blocktris.c:4022      BNE +3
.org 0x3586
    JMP 0x35B5 ; blocktris.c:4023      JMP L_492
.org 0x3589
    LD16 RP0,[0x8505] ; blocktris.c:4024      LD16 RP0,[c_7078]
.org 0x358D
    INC16 RP0 ; blocktris.c:4025      INC16 RP0
.org 0x358F
    PUSH16 RP0 ; blocktris.c:4026      PUSH16 RP0
.org 0x3591
    LD16 RP0,[0x8507] ; blocktris.c:4027      LD16 RP0,[c_7079]
.org 0x3595
    PUSH16 RP0 ; blocktris.c:4028      PUSH16 RP0
.org 0x3597
    LD R0,[0x84F2] ; blocktris.c:4029      LD R0,[c_726F74]
.org 0x359B
    LDI R1,0x00 ; blocktris.c:4030      LDI R1,0
.org 0x359E
    LDI R1,0x00 ; blocktris.c:4031      LDI R1,0
.org 0x35A1
    PUSH16 RP0 ; blocktris.c:4032      PUSH16 RP0
.org 0x35A3
    CALL 0x1F5E ; blocktris.c:4033      CALL c_66697473
.org 0x35A6
    ADJSP +6 ; blocktris.c:4034      ADJSP +6
.org 0x35A8
    OR R0,R1 ; blocktris.c:4035      OR R0,R1
.org 0x35AA
    LDI16 RP0,0x0000 ; blocktris.c:4036      LDI16 RP0,0
.org 0x35AE
    BEQ +2 ; blocktris.c:4037      BEQ +2
.org 0x35B0
    INC16 RP0 ; blocktris.c:4038      INC16 RP0
.org 0x35B2
    JMP 0x35B9 ; blocktris.c:4039      JMP L_493
.org 0x35B5
    LDI16 RP0,0x0000 ; blocktris.c:4041      LDI16 RP0,0
.org 0x35B9
    OR R0,R1 ; blocktris.c:4043      OR R0,R1
.org 0x35BB
    BNE +3 ; blocktris.c:4044      BNE +3
.org 0x35BD
    JMP 0x35D8 ; blocktris.c:4045      JMP L_490
.org 0x35C0
    LD16 RP0,[0x8505] ; blocktris.c:4046      LD16 RP0,[c_7078]
.org 0x35C4
    INC16 RP0 ; blocktris.c:4047      INC16 RP0
.org 0x35C6
    ST16 [0x8505],RP0 ; blocktris.c:4048      ST16 [c_7078+0],RP0
.org 0x35CA
    LDI16 RP0,0x0000 ; blocktris.c:4049      LDI16 RP0,0x0000
.org 0x35CE
    LDI R1,0x00 ; blocktris.c:4050      LDI R1,0
.org 0x35D1
    PUSH16 RP0 ; blocktris.c:4051      PUSH16 RP0
.org 0x35D3
    CALL 0x1AD7 ; blocktris.c:4052      CALL c_656666656374
.org 0x35D6
    ADJSP +2 ; blocktris.c:4053      ADJSP +2
.org 0x35D8
    LDXI R0,[RP3+4] ; blocktris.c:4059      LDXI R0,[RP3+4]
.org 0x35DB
    LDI R1,0x00 ; blocktris.c:4060      LDI R1,0
.org 0x35DE
    OR R0,R1 ; blocktris.c:4061      OR R0,R1
.org 0x35E0
    BEQ +3 ; blocktris.c:4062      BEQ +3
.org 0x35E2
    JMP 0x3600 ; blocktris.c:4063      JMP L_497
.org 0x35E5
    LDXI R0,[RP3+3] ; blocktris.c:4064      LDXI R0,[RP3+3]
.org 0x35E8
    LDI R1,0x00 ; blocktris.c:4065      LDI R1,0
.org 0x35EB
    LDI16 RP1,0x0002 ; blocktris.c:4066      LDI16 RP1,0x0002
.org 0x35EF
    AND R0,R2 ; blocktris.c:4067      AND R0,R2
.org 0x35F1
    AND R1,R3 ; blocktris.c:4068      AND R1,R3
.org 0x35F3
    OR R0,R1 ; blocktris.c:4069      OR R0,R1
.org 0x35F5
    LDI16 RP0,0x0000 ; blocktris.c:4070      LDI16 RP0,0
.org 0x35F9
    BEQ +2 ; blocktris.c:4071      BEQ +2
.org 0x35FB
    INC16 RP0 ; blocktris.c:4072      INC16 RP0
.org 0x35FD
    JMP 0x3604 ; blocktris.c:4073      JMP L_498
.org 0x3600
    LDI16 RP0,0x0001 ; blocktris.c:4075      LDI16 RP0,1
.org 0x3604
    OR R0,R1 ; blocktris.c:4077      OR R0,R1
.org 0x3606
    BNE +3 ; blocktris.c:4078      BNE +3
.org 0x3608
    JMP 0x364F ; blocktris.c:4079      JMP L_495
.org 0x360B
    LD16 RP0,[0x8505] ; blocktris.c:4081      LD16 RP0,[c_7078]
.org 0x360F
    PUSH16 RP0 ; blocktris.c:4082      PUSH16 RP0
.org 0x3611
    LD16 RP0,[0x8507] ; blocktris.c:4083      LD16 RP0,[c_7079]
.org 0x3615
    INC16 RP0 ; blocktris.c:4084      INC16 RP0
.org 0x3617
    PUSH16 RP0 ; blocktris.c:4085      PUSH16 RP0
.org 0x3619
    LD R0,[0x84F2] ; blocktris.c:4086      LD R0,[c_726F74]
.org 0x361D
    LDI R1,0x00 ; blocktris.c:4087      LDI R1,0
.org 0x3620
    LDI R1,0x00 ; blocktris.c:4088      LDI R1,0
.org 0x3623
    PUSH16 RP0 ; blocktris.c:4089      PUSH16 RP0
.org 0x3625
    CALL 0x1F5E ; blocktris.c:4090      CALL c_66697473
.org 0x3628
    ADJSP +6 ; blocktris.c:4091      ADJSP +6
.org 0x362A
    OR R0,R1 ; blocktris.c:4092      OR R0,R1
.org 0x362C
    BNE +3 ; blocktris.c:4093      BNE +3
.org 0x362E
    JMP 0x3649 ; blocktris.c:4094      JMP L_503
.org 0x3631
    LD16 RP0,[0x8507] ; blocktris.c:4095      LD16 RP0,[c_7079]
.org 0x3635
    INC16 RP0 ; blocktris.c:4096      INC16 RP0
.org 0x3637
    ST16 [0x8507],RP0 ; blocktris.c:4097      ST16 [c_7079+0],RP0
.org 0x363B
    LDI16 RP0,0x0002 ; blocktris.c:4098      LDI16 RP0,0x0002
.org 0x363F
    PUSH16 RP0 ; blocktris.c:4099      PUSH16 RP0
.org 0x3641
    CALL 0x256D ; blocktris.c:4100      CALL c_6164645F73636F7265
.org 0x3644
    ADJSP +2 ; blocktris.c:4101      ADJSP +2
.org 0x3646
    JMP 0x360B ; blocktris.c:4104      JMP L_501
.org 0x3649
    CALL 0x25D8 ; blocktris.c:4107      CALL c_6C6F636B
.org 0x364C
    JMP 0x36B9 ; blocktris.c:4109      JMP L_496
.org 0x364F
    LDI16 RP0,0x0030 ; blocktris.c:4111      LDI16 RP0,0x0030
.org 0x3653
    PUSH16 RP0 ; blocktris.c:4112      PUSH16 RP0
.org 0x3655
    LD R0,[0x84F6] ; blocktris.c:4113      LD R0,[c_6C6576656C]
.org 0x3659
    LDI R1,0x00 ; blocktris.c:4114      LDI R1,0
.org 0x365C
    DEC16 RP0 ; blocktris.c:4115      DEC16 RP0
.org 0x365E
    ADD16 RP0,RP0 ; blocktris.c:4116      ADD16 RP0,RP0
.org 0x3660
    MOV16 RP1,RP0 ; blocktris.c:4117      MOV16 RP1,RP0
.org 0x3662
    POP16 RP0 ; blocktris.c:4118      POP16 RP0
.org 0x3664
    SUB16 RP0,RP1 ; blocktris.c:4119      SUB16 RP0,RP1
.org 0x3666
    LDI R1,0x00 ; blocktris.c:4120      LDI R1,0
.org 0x3669
    LDI R1,0x00 ; blocktris.c:4121      LDI R1,0
.org 0x366C
    STXI [RP3+5],R0 ; blocktris.c:4122      STXI [RP3+5],R0
.org 0x366F
    LDXI R0,[RP3+2] ; blocktris.c:4123      LDXI R0,[RP3+2]
.org 0x3672
    LDI R1,0x00 ; blocktris.c:4124      LDI R1,0
.org 0x3675
    LDI16 RP1,0x0020 ; blocktris.c:4125      LDI16 RP1,0x0020
.org 0x3679
    AND R0,R2 ; blocktris.c:4126      AND R0,R2
.org 0x367B
    AND R1,R3 ; blocktris.c:4127      AND R1,R3
.org 0x367D
    OR R0,R1 ; blocktris.c:4128      OR R0,R1
.org 0x367F
    BNE +3 ; blocktris.c:4129      BNE +3
.org 0x3681
    JMP 0x368E ; blocktris.c:4130      JMP L_506
.org 0x3684
    LDI16 RP0,0x0003 ; blocktris.c:4131      LDI16 RP0,0x0003
.org 0x3688
    LDI R1,0x00 ; blocktris.c:4132      LDI R1,0
.org 0x368B
    STXI [RP3+5],R0 ; blocktris.c:4133      STXI [RP3+5],R0
.org 0x368E
    LD R0,[0x84F7] ; blocktris.c:4135      LD R0,[c_636C6F636B]
.org 0x3692
    LDI R1,0x00 ; blocktris.c:4136      LDI R1,0
.org 0x3695
    INC16 RP0 ; blocktris.c:4137      INC16 RP0
.org 0x3697
    LDI R1,0x00 ; blocktris.c:4138      LDI R1,0
.org 0x369A
    ST [0x84F7],R0 ; blocktris.c:4139      ST [c_636C6F636B+0],R0
.org 0x369E
    LDXI R2,[RP3+5] ; blocktris.c:4140      LDXI R2,[RP3+5]
.org 0x36A1
    LDI R3,0x00 ; blocktris.c:4141      LDI R3,0
.org 0x36A4
    CMP16 RP0,RP1 ; blocktris.c:4142      CMP16 RP0,RP1
.org 0x36A6
    BGE +3 ; blocktris.c:4143      BGE +3
.org 0x36A8
    JMP 0x36B9 ; blocktris.c:4144      JMP L_508
.org 0x36AB
    LDI16 RP0,0x0000 ; blocktris.c:4145      LDI16 RP0,0x0000
.org 0x36AF
    LDI R1,0x00 ; blocktris.c:4146      LDI R1,0
.org 0x36B2
    ST [0x84F7],R0 ; blocktris.c:4147      ST [c_636C6F636B+0],R0
.org 0x36B6
    CALL 0x29CF ; blocktris.c:4148      CALL c_646F776E
.org 0x36B9
    LD R0,[0x84F5] ; blocktris.c:4153      LD R0,[c_7374617465]
.org 0x36BD
    LDI R1,0x00 ; blocktris.c:4154      LDI R1,0
.org 0x36C0
    LDI16 RP1,0x0001 ; blocktris.c:4155      LDI16 RP1,0x0001
.org 0x36C4
    CMP16 RP0,RP1 ; blocktris.c:4156      CMP16 RP0,RP1
.org 0x36C6
    BEQ +3 ; blocktris.c:4157      BEQ +3
.org 0x36C8
    JMP 0x36CE ; blocktris.c:4158      JMP L_511
.org 0x36CB
    CALL 0x2286 ; blocktris.c:4159      CALL c_72656E646572
.org 0x36CE
    JMP 0x31FC ; blocktris.c:4163      JMP L_440
.org 0x36D1
    LDI16 RP0,0x0000 ; blocktris.c:4166      LDI16 RP0,0x0000
.org 0x36D5
    JMP 0x36DC ; blocktris.c:4167      JMP L_422
.org 0x36D8
    LDI16 RP0,0x0000 ; blocktris.c:4169      LDI16 RP0,0
.org 0x36DC
    LDI16 RP1,0x0010 ; blocktris.c:4171      LDI16 RP1,16
.org 0x36E0
    ADD16 RP3,RP1 ; blocktris.c:4172      ADD16 RP3,RP1
.org 0x36E2
    RET ; blocktris.c:4173      RET
.org 0x36E3
    HALT ; blocktris.c:4175      HALT
.org 0x36E4
    JR -3 ; blocktris.c:4176      JR __frame_fault
.org 0x36E6
    LDI16 RP2,0x0000 ; blocktris.c:4179      LDI16 RP2,0
.org 0x36EA
    SHR R3 ; blocktris.c:4181      SHR R3
.org 0x36EC
    RCR R2 ; blocktris.c:4182      RCR R2
.org 0x36EE
    BCC +2 ; blocktris.c:4183      BCC __mul_next
.org 0x36F0
    ADD16 RP2,RP0 ; blocktris.c:4184      ADD16 RP2,RP0
.org 0x36F2
    ADD16 RP0,RP0 ; blocktris.c:4186      ADD16 RP0,RP0
.org 0x36F4
    TEST R3,R3 ; blocktris.c:4187      TEST R3,R3
.org 0x36F6
    BNE -14 ; blocktris.c:4188      BNE __mul_loop
.org 0x36F8
    TEST R2,R2 ; blocktris.c:4189      TEST R2,R2
.org 0x36FA
    BNE -18 ; blocktris.c:4190      BNE __mul_loop
.org 0x36FC
    MOV16 RP0,RP2 ; blocktris.c:4191      MOV16 RP0,RP2
.org 0x36FE
    RET ; blocktris.c:4192      RET
.org 0x36FF
    PUSH16 RP3 ; blocktris.c:4197      PUSH16 RP3
.org 0x3701
    LDI R7,0x00 ; blocktris.c:4198      LDI R7,0
.org 0x3704
    TEST R1,R1 ; blocktris.c:4199      TEST R1,R1
.org 0x3706
    BPL +9 ; blocktris.c:4200      BPL __div_rhs
.org 0x3708
    NOT R0 ; blocktris.c:4201      NOT R0
.org 0x370A
    NOT R1 ; blocktris.c:4202      NOT R1
.org 0x370C
    INC16 RP0 ; blocktris.c:4203      INC16 RP0
.org 0x370E
    LDI R7,0x03 ; blocktris.c:4204      LDI R7,3
.org 0x3711
    TEST R3,R3 ; blocktris.c:4206      TEST R3,R3
.org 0x3713
    BPL +16 ; blocktris.c:4207      BPL __div_run
.org 0x3715
    NOT R2 ; blocktris.c:4208      NOT R2
.org 0x3717
    NOT R3 ; blocktris.c:4209      NOT R3
.org 0x3719
    INC16 RP1 ; blocktris.c:4210      INC16 RP1
.org 0x371B
    XORI R7,0x01 ; blocktris.c:4211      XORI R7,1
.org 0x371E
    JR +5 ; blocktris.c:4212      JR __div_run
.org 0x3720
    PUSH16 RP3 ; blocktris.c:4214      PUSH16 RP3
.org 0x3722
    LDI R7,0x00 ; blocktris.c:4215      LDI R7,0
.org 0x3725
    MOV R6,R2 ; blocktris.c:4217      MOV R6,R2
.org 0x3727
    OR R6,R3 ; blocktris.c:4218      OR R6,R3
.org 0x3729
    BEQ +46 ; blocktris.c:4219      BEQ __div_zero
.org 0x372B
    LDI R6,0x10 ; blocktris.c:4220      LDI R6,16
.org 0x372E
    LDI16 RP2,0x0000 ; blocktris.c:4221      LDI16 RP2,0
.org 0x3732
    ADD16 RP0,RP0 ; blocktris.c:4223      ADD16 RP0,RP0
.org 0x3734
    ADC16 RP2,RP2 ; blocktris.c:4224      ADC16 RP2,RP2
.org 0x3736
    CMP16 RP2,RP1 ; blocktris.c:4225      CMP16 RP2,RP1
.org 0x3738
    BLO +4 ; blocktris.c:4226      BLO __div_next
.org 0x373A
    SUB16 RP2,RP1 ; blocktris.c:4227      SUB16 RP2,RP1
.org 0x373C
    INC16 RP0 ; blocktris.c:4228      INC16 RP0
.org 0x373E
    DEC R6 ; blocktris.c:4230      DEC R6
.org 0x3740
    BNE -16 ; blocktris.c:4231      BNE __div_loop
.org 0x3742
    SHR R7 ; blocktris.c:4232      SHR R7
.org 0x3744
    BCC +6 ; blocktris.c:4233      BCC __div_sign_r
.org 0x3746
    NOT R0 ; blocktris.c:4234      NOT R0
.org 0x3748
    NOT R1 ; blocktris.c:4235      NOT R1
.org 0x374A
    INC16 RP0 ; blocktris.c:4236      INC16 RP0
.org 0x374C
    SHR R7 ; blocktris.c:4238      SHR R7
.org 0x374E
    BCC +6 ; blocktris.c:4239      BCC __div_done
.org 0x3750
    NOT R4 ; blocktris.c:4240      NOT R4
.org 0x3752
    NOT R5 ; blocktris.c:4241      NOT R5
.org 0x3754
    INC16 RP2 ; blocktris.c:4242      INC16 RP2
.org 0x3756
    POP16 RP3 ; blocktris.c:4244      POP16 RP3
.org 0x3758
    RET ; blocktris.c:4245      RET
.org 0x3759
    HALT ; blocktris.c:4247      HALT
.org 0x375A
    JR -3 ; blocktris.c:4248      JR __div_zero
.org 0x375C
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x3766
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52,0x45,0x54,0x52,0x59,0x00
.org 0x3775
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x377F
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x378A
    .byte 0x53,0x43,0x4F,0x52,0x45,0x00
.org 0x3790
    .byte 0x4C,0x49,0x4E,0x45,0x53,0x00
.org 0x3796
    .byte 0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x379C
    .byte 0x42,0x45,0x53,0x54,0x00
.org 0x37A1
    .byte 0x4E,0x45,0x58,0x54,0x00
.org 0x37A6
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x55,0x50,0x20
.org 0x37B6
    .byte 0x52,0x4F,0x54,0x41,0x54,0x45,0x00
.org 0x37BD
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x44,0x52,0x4F,0x50,0x20,0x20,0x53,0x54,0x41,0x52
.org 0x37CD
    .byte 0x54,0x20,0x50,0x41,0x55,0x53,0x45,0x00
.org 0x37D5
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x37E0
    .byte 0x41,0x48,0x4E,0x20,0x38,0x20,0x43,0x48,0x49,0x50,0x54,0x55,0x4E,0x45,0x20,0x45
.org 0x37F0
    .byte 0x44,0x49,0x54,0x49,0x4F,0x4E,0x00
.org 0x37F7
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x3807
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x380C
    .byte 0x54,0x41,0x42,0x20,0x54,0x4F,0x20,0x45,0x58,0x49,0x54,0x00
.org 0x3818
    .byte 0x50,0x41,0x55,0x53,0x45,0x44,0x00
.org 0x381F
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x3826
    .byte 0xF0,0x00,0x44,0x44,0x00,0x0F,0x22,0x22,0x66,0x00,0x66,0x00,0x66,0x00,0x66,0x00
.org 0x3836
    .byte 0x72,0x00,0x62,0x02,0x70,0x02,0x32,0x02,0x36,0x00,0x62,0x04,0x60,0x03,0x31,0x02
.org 0x3846
    .byte 0x63,0x00,0x64,0x02,0x30,0x06,0x32,0x01,0x71,0x00,0x26,0x02,0x70,0x04,0x22,0x03
.org 0x3856
    .byte 0x74,0x00,0x22,0x06,0x70,0x01,0x23,0x02
.org 0x385E
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x386E
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x387E
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x388E
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x389E
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x38AE
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x38BE
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x38CE
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x38DE
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x38EE
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x38FE
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x390E
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x391E
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x392E
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x393E
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x394E
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x395A
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x396A
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x397A
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x398A
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x399A
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x39AA
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x39BA
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x39CA
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x39DA
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x39EA
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x39F0
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3A00
    .byte 0x1E,0x1C,0x1B,0x00,0x17,0x1B,0x1E,0x00,0x23,0x1E,0x1C,0x1B,0x17,0x00,0x12,0x00
.org 0x3A10
    .byte 0x1E,0x00,0x25,0x22,0x25,0x00,0x2A,0x25,0x22,0x25,0x1E,0x00,0x19,0x1E,0x25,0x00
.org 0x3A20
    .byte 0x20,0x1E,0x1D,0x00,0x19,0x1D,0x20,0x00,0x25,0x20,0x1E,0x1D,0x19,0x00,0x14,0x00
.org 0x3A30
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3A40
    .byte 0x27,0x25,0x23,0x00,0x20,0x23,0x27,0x00,0x2C,0x27,0x25,0x23,0x20,0x00,0x1B,0x00
.org 0x3A50
    .byte 0x16,0x00,0x1D,0x1A,0x1D,0x00,0x22,0x1D,0x1A,0x1D,0x16,0x00,0x11,0x16,0x1D,0x00
.org 0x3A60
    .byte 0x22,0x20,0x1E,0x00,0x1B,0x1E,0x22,0x00,0x27,0x22,0x20,0x1E,0x1B,0x00,0x16,0x00
.org 0x3A70
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3A80
    .byte 0x0B,0x00,0x0B,0x00,0x17,0x00,0x0B,0x00,0x12,0x00,0x0B,0x00,0x17,0x00,0x12,0x00
.org 0x3A90
    .byte 0x12,0x00,0x12,0x00,0x1E,0x00,0x12,0x00,0x19,0x00,0x12,0x00,0x1E,0x00,0x19,0x00
.org 0x3AA0
    .byte 0x0D,0x00,0x0D,0x00,0x19,0x00,0x0D,0x00,0x14,0x00,0x0D,0x00,0x19,0x00,0x14,0x00
.org 0x3AB0
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3AC0
    .byte 0x14,0x00,0x14,0x00,0x20,0x00,0x14,0x00,0x1B,0x00,0x14,0x00,0x20,0x00,0x1B,0x00
.org 0x3AD0
    .byte 0x0A,0x00,0x0A,0x00,0x16,0x00,0x0A,0x00,0x11,0x00,0x0A,0x00,0x16,0x00,0x11,0x00
.org 0x3AE0
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3AF0
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3B00
    .byte 0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23
.org 0x3B10
    .byte 0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A
.org 0x3B20
    .byte 0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25
.org 0x3B30
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3B40
    .byte 0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C
.org 0x3B50
    .byte 0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22
.org 0x3B60
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3B70
    .byte 0x00,0x00,0x12,0x01,0xFF,0x05,0xFF,0x0E,0xCF,0x08,0x5F,0x02,0x3F,0x0F,0x9F,0x04
.org 0x3B80
    .byte 0xF0,0x0F,0xFF,0x0F,0x44,0x04,0x77,0x07,0xAA,0x0A,0xCC,0x0C,0xEE,0x0E,0xFF,0x0F
