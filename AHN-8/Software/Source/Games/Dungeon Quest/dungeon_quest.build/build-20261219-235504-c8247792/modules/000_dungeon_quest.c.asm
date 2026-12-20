; AHN-8 C relocatable module
.extern c_61686E385F6B6579
.global c_61646472657373
.global c_74696C65
.global c_676C797068
.global c_746578745F6174
.global c_6E756D626572
.global c_707574
.global c_706F73
.global c_7465727261696E
.global c_63656C6C
.global c_626C616E6B
.global c_6C6F61645F617274
.global c_766F696365
.global c_736F756E64
.global c_67616D65706C61795F6D75736963
.global c_6B696C6C5F766F696365
.global c_656666656374
.global c_73686F745F757064617465
.global c_73686F74
.global c_73696C656E6365
.global c_7468656D655F6E6F7465
.global c_7468656D655F6D75736963
.global c_7365747570
.global c_66616E666172655F6D75736963
.global c_6D75736963
.global c_6B6579626F617264
.global c_696E74726F5F616E696D6174696F6E
.global c_687564
.global c_73637265656E
.global c_656E656D795F6174
.global c_68757274
.global c_656E656D795F73746570
.global c_656E656D696573
.global c_61696D
.global c_73686F6F74
.global c_62756C6C657473
.global c_6D6F7665
.global c_6D61696E
.global c_617274
.global c_666F6E745F726F7773
.global c_6E6F746573
.global c_636F6C6F7273
.global c_6D656C6F6479
.global c_666C6F6F7230
.global c_666C6F6F7231
.global c_666C6F6F7232
.global c_776F726C64
.global c_6C6576656C
.global c_6870
.global c_67656D73
.global c_6B6579
.global c_7374617465
.global c_7078
.global c_7079
.global c_62656174
.global c_6D69
.global c_70726576
.global c_64656C6179
.global c_6578
.global c_6579
.global c_6568
.global c_7475726E73
.global c_6278
.global c_6279
.global c_6264
.global c_616374697665
.global c_666163696E67
.global c_666972655F64656C6179
.global c_656E656D795F636C6F636B
.global c_62756C6C65745F636C6F636B
.global c_696E76756C
.global c_6B696C6C73
.global c_66785F6C656674
.global c_7468656D655F73746570
.global c_7468656D655F636C6F636B
.global c_696E74726F5F7469636B
.global c_73706163655F646F776E
.global c_6B65795F627265616B
.global c_6B65795F657874
.global c_62746172676574
.global c_73686F745F6C656674
.global c_66616E666172655F73746570
.global c_66616E666172655F636C6F636B
.global c_73686F745F7069746368
.global c_7468656D655F7069746368
.global c_7468656D655F73636F7265
.global c_66616E66617265
.section .bss
c_617274:
.space 288
c_666F6E745F726F7773:
.space 252
c_6E6F746573:
.space 48
c_636F6C6F7273:
.space 32
c_6D656C6F6479:
.space 16
c_666C6F6F7230:
.space 806
c_666C6F6F7231:
.space 806
c_666C6F6F7232:
.space 806
c_776F726C64:
.space 805
c_6C6576656C:
.space 1
c_6870:
.space 1
c_67656D73:
.space 1
c_6B6579:
.space 1
c_7374617465:
.space 1
c_7078:
.space 1
c_7079:
.space 1
c_62656174:
.space 1
c_6D69:
.space 1
c_70726576:
.space 1
c_64656C6179:
.space 1
c_6578:
.space 7
c_6579:
.space 7
c_6568:
.space 7
c_7475726E73:
.space 1
c_6278:
.space 4
c_6279:
.space 4
c_6264:
.space 4
c_616374697665:
.space 4
c_666163696E67:
.space 1
c_666972655F64656C6179:
.space 1
c_656E656D795F636C6F636B:
.space 1
c_62756C6C65745F636C6F636B:
.space 1
c_696E76756C:
.space 1
c_6B696C6C73:
.space 1
c_66785F6C656674:
.space 1
c_7468656D655F73746570:
.space 1
c_7468656D655F636C6F636B:
.space 1
c_696E74726F5F7469636B:
.space 1
c_73706163655F646F776E:
.space 1
c_6B65795F627265616B:
.space 1
c_6B65795F657874:
.space 1
c_62746172676574:
.space 4
c_73686F745F6C656674:
.space 1
c_66616E666172655F73746570:
.space 1
c_66616E666172655F636C6F636B:
.space 1
c_73686F745F7069746368:
.space 18
c_7468656D655F7069746368:
.space 150
c_7468656D655F73636F7265:
.space 320
c_66616E66617265:
.space 48
.section .text
__module_init:
; C dungeon_quest.c:12  uint8_t art[288]={17,17,17,17,17,17,17,17,17,33,17,17,17,17,17,17,17,17,17,17,17,17,18,17,17,17,17,17,17,17,17,17,68,68,
    LDI16 RP0,c_617274
    LDI16 RP1,init_0
    LDI16 RP2,288
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C dungeon_quest.c:13  uint8_t font_rows[252]={
    LDI16 RP0,c_666F6E745F726F7773
    LDI16 RP1,init_1
    LDI16 RP2,252
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
; C dungeon_quest.c:31  uint8_t notes[48]={
    LDI16 RP0,c_6E6F746573
    LDI16 RP1,init_2
    LDI16 RP2,48
    PUSH16 RP3
L_3:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_3
    POP16 RP3
; C dungeon_quest.c:36  uint8_t colors[32]={0,0,18,1,35,2,52,3,69,4,103,6,137,8,171,10,205,12,239,14,207,12,142,3,79,2,175,5,255,10,255,15};
    LDI16 RP0,c_636F6C6F7273
    LDI16 RP1,init_3
    LDI16 RP2,32
    PUSH16 RP3
L_4:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_4
    POP16 RP3
; C dungeon_quest.c:37  uint8_t melody[16]={3,0,6,8,5,0,8,10,3,6,8,0,2,5,7,0};
    LDI16 RP0,c_6D656C6F6479
    LDI16 RP1,init_4
    LDI16 RP2,16
    PUSH16 RP3
L_5:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_5
    POP16 RP3
; C dungeon_quest.c:38  const char floor0[806]="####################################.#....M....#..G#.........M.#.....##.#.#.#####.#.#.#.#.#.###.
    LDI16 RP0,c_666C6F6F7230
    LDI16 RP1,init_5
    LDI16 RP2,806
    PUSH16 RP3
L_6:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_6
    POP16 RP3
; C dungeon_quest.c:39  const char floor1[806]="####################################...#...........#.....#.#.....#...####.#.#.###.###.#.###.#.#.
    LDI16 RP0,c_666C6F6F7231
    LDI16 RP1,init_6
    LDI16 RP2,806
    PUSH16 RP3
L_7:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_7
    POP16 RP3
; C dungeon_quest.c:40  const char floor2[806]="####################################.#.#.............M...#.....#..G..##.#.#.#######.#####.###.#.
    LDI16 RP0,c_666C6F6F7232
    LDI16 RP1,init_7
    LDI16 RP2,806
    PUSH16 RP3
L_8:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_8
    POP16 RP3
; C dungeon_quest.c:78  uint8_t shot_pitch[18]={0,0,9,0,0,6,0,0,4,0,128,2,0,128,1,0,192,0};
    LDI16 RP0,c_73686F745F7069746368
    LDI16 RP1,init_8
    LDI16 RP2,18
    PUSH16 RP3
L_9:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_9
    POP16 RP3
; C dungeon_quest.c:95  uint8_t theme_pitch[150]={0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131,112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,15
    LDI16 RP0,c_7468656D655F7069746368
    LDI16 RP1,init_9
    LDI16 RP2,150
    PUSH16 RP3
L_10:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_10
    POP16 RP3
; C dungeon_quest.c:96  uint8_t theme_score[320]={34,0,37,39,41,39,37,34,30,0,34,35,37,35,34,30,34,37,42,0,41,37,34,0,32,34,37,41,39,37,32,0,39,
    LDI16 RP0,c_7468656D655F73636F7265
    LDI16 RP1,init_10
    LDI16 RP2,320
    PUSH16 RP3
L_11:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_11
    POP16 RP3
; C dungeon_quest.c:100  uint8_t fanfare[48]={34,38,41,46,41,46,48,46,46,0,0,0,22,22,29,34,29,34,36,34,34,0,0,0,15,0,22,0,17,0,22,0,15,0,0,0,26,2
    LDI16 RP0,c_66616E66617265
    LDI16 RP1,init_11
    LDI16 RP2,48
    PUSH16 RP3
L_12:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_12
    POP16 RP3
    RET

c_61646472657373:
; C dungeon_quest.c:50  void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_14:
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74696C65:
; C dungeon_quest.c:51  void tile(uint8_t t) { VD=t; VD=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_17:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_676C797068:
; C dungeon_quest.c:52  uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_20:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_24
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,0
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x0020
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_19
L_22:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_28
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,0
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x003A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_19
L_26:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_19
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746578745F6174:
; C dungeon_quest.c:53  void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) 
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_31:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    JR L_37
L_34:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_676C797068
    ADJSP +2
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_38:
L_35:
L_37:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE L_34
; relaxed conditional jump
L_36:
L_33:
L_32:
    LDI16 RP0,0
L_30:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6E756D626572:
; C dungeon_quest.c:54  void number(uint8_t x,uint8_t y,uint8_t n) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile((uint8_t)(
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_40:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x003A
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDI16 RP0,0x003A
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_41:
    LDI16 RP0,0
L_39:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_707574:
; C dungeon_quest.c:55  void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)(y+4)<<7)+((uint16_t)(x+2)<<1))); tile(t); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_43:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_44:
    LDI16 RP0,0
L_42:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_706F73:
; C dungeon_quest.c:56  uint16_t pos(uint8_t x,uint8_t y) { return (uint16_t)y*35+x; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_46:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0023
    CALL __mul
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_45
L_47:
    LDI16 RP0,0
L_45:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7465727261696E:
; C dungeon_quest.c:57  uint8_t terrain(uint8_t x,uint8_t y) { uint8_t c=world[pos(x,y)]; if(c=='#') return 1; if(c=='E') return 2; if(c=='G') r
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_49:
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_51:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BNE L_52
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_48
L_52:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_54
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    JR L_48
L_54:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0047
    CMP16 RP0,RP1
    BNE L_56
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    JR L_48
L_56:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x004B
    CMP16 RP0,RP1
    BNE L_58
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    JR L_48
L_58:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0048
    CMP16 RP0,RP1
    BNE L_60
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    JR L_48
L_60:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_48
L_50:
    LDI16 RP0,0
L_48:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_63656C6C:
; C dungeon_quest.c:58  void cell(uint8_t x,uint8_t y) { uint8_t i; if(x==px && y==py) { put(x,y,6); return; } for(i=0;i<7;++i) if(eh[i] && ex[i
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_63:
L_65:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_7078]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_68
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_7079]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_69
L_68:
    LDI16 RP0,0
L_69:
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0
    JMP L_62
L_70:
L_66:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_75
L_72:
    LDI16 RP0,c_6568
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_80
; relaxed conditional jump
    LDI16 RP0,c_6578
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_81
L_80:
    LDI16 RP0,0
L_81:
    OR R0,R1
    BEQ L_78
; relaxed conditional jump
    LDI16 RP0,c_6579
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_79
L_78:
    LDI16 RP0,0
L_79:
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0
    JMP L_62
L_82:
L_76:
L_73:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_75:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_72
L_74:
L_71:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_87
L_84:
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDI16 RP0,c_6278
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_93
L_92:
    LDI16 RP0,0
L_93:
    OR R0,R1
    BEQ L_90
; relaxed conditional jump
    LDI16 RP0,c_6279
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_91
L_90:
    LDI16 RP0,0
L_91:
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0
    JR L_62
L_94:
L_88:
L_85:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_87:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_84
L_86:
L_83:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7465727261696E
    ADJSP +4
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_64:
    LDI16 RP0,0
L_62:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_626C616E6B:
; C dungeon_quest.c:59  void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_96:
L_98:
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xD600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_103
L_100:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_101:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_103:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0780
    CMP16 RP0,RP1
    BLO L_100
; relaxed conditional jump
L_102:
L_99:
L_97:
    LDI16 RP0,0
L_95:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C6F61645F617274:
; C dungeon_quest.c:60  void load_art(void) { uint16_t i; uint8_t t,y,bits,k,packed; address(0x9600); for(i=0;i<288;++i) VD=art[i]; address(0x9A
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_105:
L_107:
L_108:
L_109:
L_110:
L_111:
L_112:
    LDI16 RP0,0x9600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_117
L_114:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,c_617274
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_115:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_117:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0120
    CMP16 RP0,RP1
    BLO L_114
; relaxed conditional jump
L_116:
L_113:
    LDI16 RP0,0x9A00
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_122
L_119:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_128
L_125:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_130
; relaxed conditional jump
    LDI16 RP0,c_666F6E745F726F7773
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_130:
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_136
L_133:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_138
; relaxed conditional jump
    LDI16 RP0,0x00F0
    LDI R1,0
    STXI [RP3+6],R0
L_138:
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_140
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    ORI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
L_140:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_137:
L_134:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_136:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_133
L_135:
L_132:
L_129:
L_126:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_128:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_125
L_127:
L_124:
L_123:
L_120:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_122:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0024
    CMP16 RP0,RP1
    BGE +3
    JMP L_119
L_121:
L_118:
L_106:
    LDI16 RP0,0
L_104:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_766F696365:
; C dungeon_quest.c:61  void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+8]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+3],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_143:
; C dungeon_quest.c:62  AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF214
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF215
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF216
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:63  (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    LDI16 RP0,0xF217
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF218
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF219
    PUSH16 RP0
    LDI16 RP0,0x00A0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:64  (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t
    LDI16 RP0,0xF21A
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21B
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21C
    PUSH16 RP0
    LDI16 RP0,0x001E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21D
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:65  (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_
    LDI16 RP0,0xF21E
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21F
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF220
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF221
    PUSH16 RP0
    LDI16 RP0,0x0078
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF222
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_144:
    LDI16 RP0,0
L_142:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_736F756E64:
; C dungeon_quest.c:67  void sound(uint8_t v,uint8_t note) {
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_146:
; C dungeon_quest.c:68  uint8_t n=(uint8_t)(note*3); AVOICE=v;
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_148:
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:69  if(!note) { (*(volatile uint8_t *)0xF213)=4; return; }
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_149
; relaxed conditional jump
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0
    JMP L_145
L_151:
L_149:
; C dungeon_quest.c:70  (*(volatile uint8_t *)0xF210)=notes[n]; (*(volatile uint8_t *)0xF211)=notes[n+1]; (*(volatile uint8_t *)0xF212)=notes[n+
    LDI16 RP0,0xF210
    PUSH16 RP0
    LDI16 RP0,c_6E6F746573
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF211
    PUSH16 RP0
    LDI16 RP0,c_6E6F746573
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF212
    PUSH16 RP0
    LDI16 RP0,c_6E6F746573
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_147:
    LDI16 RP0,0
L_145:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_67616D65706C61795F6D75736963:
; C dungeon_quest.c:73  void gameplay_music(void) { if(beat) { --beat; return; } beat=13; sound(0,melody[mi]); if(!(mi&3)) sound(1,(uint8_t)(1+(
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_153:
    LD R0,[c_62656174]
    LDI R1,0
    OR R0,R1
    BEQ L_155
; relaxed conditional jump
    LD R0,[c_62656174]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_62656174+0],R0
    LDI16 RP0,0
    JMP L_152
L_157:
L_155:
    LDI16 RP0,0x000D
    LDI R1,0
    ST [c_62656174+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6D656C6F6479
    LD R2,[c_6D69]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
    LD R0,[c_6D69]
    LDI R1,0
    ANDI R0,3
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_158
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LD R0,[c_6D69]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_158:
    LD R0,[c_6D69]
    LDI R1,0
    INC16 RP0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    LDI R1,0
    ST [c_6D69+0],R0
L_154:
    LDI16 RP0,0
L_152:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6B696C6C5F766F696365:
; C dungeon_quest.c:75  void kill_voice(uint8_t v) { AVOICE=v; (*(volatile uint8_t *)0xF213)=8; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_161:
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_162:
    LDI16 RP0,0
L_160:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656666656374:
; C dungeon_quest.c:76  void effect(uint8_t n) { kill_voice(2); sound(2,n); fx_left=6; }
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_164:
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
    LDI16 RP0,0x0006
    LDI R1,0
    ST [c_66785F6C656674+0],R0
L_165:
    LDI16 RP0,0
L_163:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_73686F745F757064617465:
; C dungeon_quest.c:79  void shot_update(void) {
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_167:
L_169:
; C dungeon_quest.c:81  if(!shot_left) return;
    LD R0,[c_73686F745F6C656674]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_170
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_166
L_170:
; C dungeon_quest.c:82  a=(uint8_t)((6-shot_left)*3);
    LDI16 RP0,0x0006
    LD R2,[c_73686F745F6C656674]
    LDI R3,0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
; C dungeon_quest.c:83  AVOICE=6;
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:84  (*(volatile uint8_t *)0xF210)=shot_pitch[a];
    LDI16 RP0,0xF210
    PUSH16 RP0
    LDI16 RP0,c_73686F745F7069746368
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:85  (*(volatile uint8_t *)0xF211)=shot_pitch[a+1];
    LDI16 RP0,0xF211
    PUSH16 RP0
    LDI16 RP0,c_73686F745F7069746368
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:86  (*(volatile uint8_t *)0xF212)=shot_pitch[a+2];
    LDI16 RP0,0xF212
    PUSH16 RP0
    LDI16 RP0,c_73686F745F7069746368
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:87  (*(volatile uint8_t *)0xF215)=(uint8_t)(shot_left*25);
    LDI16 RP0,0xF215
    PUSH16 RP0
    LD R0,[c_73686F745F6C656674]
    LDI R1,0
    LDI16 RP1,0x0019
    CALL __mul
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:88  (*(volatile uint8_t *)0xF218)=(uint8_t)(shot_left*24);
    LDI16 RP0,0xF218
    PUSH16 RP0
    LD R0,[c_73686F745F6C656674]
    LDI R1,0
    LDI16 RP1,0x0018
    CALL __mul
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dungeon_quest.c:89  if(shot_left==6) (*(volatile uint8_t *)0xF213)=3;
    LD R0,[c_73686F745F6C656674]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_172
; relaxed conditional jump
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_172:
; C dungeon_quest.c:90  --shot_left;
    LD R0,[c_73686F745F6C656674]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_73686F745F6C656674+0],R0
L_168:
    LDI16 RP0,0
L_166:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_73686F74:
; C dungeon_quest.c:92  void shot(void) { kill_voice(6); shot_left=6; shot_update(); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_175:
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LDI16 RP0,0x0006
    LDI R1,0
    ST [c_73686F745F6C656674+0],R0
    CALL c_73686F745F757064617465
L_176:
    LDI16 RP0,0
L_174:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_73696C656E6365:
; C dungeon_quest.c:94  void silence(void) { uint8_t v; for(v=0;v<8;++v) kill_voice(v); fx_left=0; shot_left=0; fanfare_step=0; fanfare_clock=0;
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_178:
L_180:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_185
L_182:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
L_183:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_185:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_182
; relaxed conditional jump
L_184:
L_181:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_66785F6C656674+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73686F745F6C656674+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_66616E666172655F73746570+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_66616E666172655F636C6F636B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_62656174+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D69+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7468656D655F73746570+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7468656D655F636C6F636B+0],R0
L_179:
    LDI16 RP0,0
L_177:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7468656D655F6E6F7465:
; C dungeon_quest.c:97  void theme_note(uint8_t v,uint8_t n) { uint16_t a; if(!n) { kill_voice(v); return; } a=(uint16_t)n*3; AVOICE=v; (*(volat
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_187:
L_189:
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_190
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LDI16 RP0,0
    JMP L_186
L_192:
L_190:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF210
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F7069746368
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF211
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F7069746368
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF212
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F7069746368
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_188:
    LDI16 RP0,0
L_186:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_7468656D655F6D75736963:
; C dungeon_quest.c:98  void theme_music(void) { if(theme_clock) { --theme_clock; return; } theme_clock=14; theme_note(0,theme_score[theme_step]
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_194:
    LD R0,[c_7468656D655F636C6F636B]
    LDI R1,0
    OR R0,R1
    BEQ L_196
; relaxed conditional jump
    LD R0,[c_7468656D655F636C6F636B]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_7468656D655F636C6F636B+0],R0
    LDI16 RP0,0
    JMP L_193
L_198:
L_196:
    LDI16 RP0,0x000E
    LDI R1,0
    ST [c_7468656D655F636C6F636B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F73636F7265
    LD R2,[c_7468656D655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F73636F7265
    PUSH16 RP0
    LDI16 RP0,0x0040
    LD R2,[c_7468656D655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F73636F7265
    PUSH16 RP0
    LDI16 RP0,0x0080
    LD R2,[c_7468656D655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LD R0,[c_7468656D655F73746570]
    LDI R1,0
    ANDI R0,3
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_199
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F73636F7265
    PUSH16 RP0
    LDI16 RP0,0x00C0
    LD R2,[c_7468656D655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F73636F7265
    PUSH16 RP0
    LDI16 RP0,0x0100
    LD R2,[c_7468656D655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_201:
L_199:
    LD R0,[c_7468656D655F73746570]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    LDI R1,0
    ST [c_7468656D655F73746570+0],R0
L_195:
    LDI16 RP0,0
L_193:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_7365747570:
; C dungeon_quest.c:101  void setup(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_203:
L_205:
L_206:
L_207:
L_208:
L_209:
; C dungeon_quest.c:116  void setup(void) { const char *s; uint16_t i; uint8_t x,y,n; s=floor0; if(level==1) s=floor1; if(level==2) s=floor2; n=0
    LDI16 RP0,c_666C6F6F7230
    STXI16 [RP3+0],RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_210
; relaxed conditional jump
    LDI16 RP0,c_666C6F6F7231
    STXI16 [RP3+0],RP0
L_210:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_212
; relaxed conditional jump
    LDI16 RP0,c_666C6F6F7232
    STXI16 [RP3+0],RP0
L_212:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JMP L_218
L_215:
    LDI16 RP0,c_776F726C64
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_776F726C64
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x004D
    CMP16 RP0,RP1
    BEQ +3
    JMP L_220
    LDI16 RP0,c_6578
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0023
    CALL __udiv
    MOV16 RP0,RP2
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0023
    CALL __udiv
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6568
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    LDI16 RP0,c_776F726C64
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_222:
L_220:
L_219:
L_216:
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_218:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0325
    CMP16 RP0,RP1
    BHS +3
    JMP L_215
L_217:
L_214:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7078+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7079+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B6579+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7475726E73+0],R0
    LDI16 RP0,0x0080
    LDI R1,0
    ST [c_666163696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666972655F64656C6179+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656E656D795F636C6F636B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_62756C6C65745F636C6F636B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_696E76756C+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_64656C6179+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
    JR L_227
L_224:
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_225:
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
L_227:
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_224
; relaxed conditional jump
L_226:
L_223:
    CALL c_626C616E6B
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JR L_232
L_229:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_237
L_234:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
L_235:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_237:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BLT L_234
; relaxed conditional jump
L_236:
L_233:
L_230:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_232:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0017
    CMP16 RP0,RP1
    BLT L_229
; relaxed conditional jump
L_231:
L_228:
    CALL c_687564
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_204:
    LDI16 RP0,0
L_202:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_66616E666172655F6D75736963:
; C dungeon_quest.c:102  void fanfare_music(void) {
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_239:
; C dungeon_quest.c:103  if(fanfare_clock) { --fanfare_clock; return; }
    LD R0,[c_66616E666172655F636C6F636B]
    LDI R1,0
    OR R0,R1
    BEQ L_241
; relaxed conditional jump
    LD R0,[c_66616E666172655F636C6F636B]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_66616E666172655F636C6F636B+0],R0
    LDI16 RP0,0
    JMP L_238
L_243:
L_241:
; C dungeon_quest.c:104  if(fanfare_step==12) { silence(); setup(); state=1; return; }
    LD R0,[c_66616E666172655F73746570]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BNE L_244
; relaxed conditional jump
    CALL c_73696C656E6365
    CALL c_7365747570
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
    LDI16 RP0,0
    JMP L_238
L_246:
L_244:
; C dungeon_quest.c:105  theme_note(0,fanfare[fanfare_step]);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_66616E66617265
    LD R2,[c_66616E666172655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
; C dungeon_quest.c:106  theme_note(1,fanfare[12+fanfare_step]);
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_66616E66617265
    PUSH16 RP0
    LDI16 RP0,0x000C
    LD R2,[c_66616E666172655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
; C dungeon_quest.c:107  theme_note(3,fanfare[24+fanfare_step]);
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_66616E66617265
    PUSH16 RP0
    LDI16 RP0,0x0018
    LD R2,[c_66616E666172655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
; C dungeon_quest.c:108  theme_note(4,fanfare[36+fanfare_step]);
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_66616E66617265
    PUSH16 RP0
    LDI16 RP0,0x0024
    LD R2,[c_66616E666172655F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
; C dungeon_quest.c:109  ++fanfare_step; fanfare_clock=8;
    LD R0,[c_66616E666172655F73746570]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_66616E666172655F73746570+0],R0
    LDI16 RP0,0x0008
    LDI R1,0
    ST [c_66616E666172655F636C6F636B+0],R0
L_240:
    LDI16 RP0,0
L_238:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D75736963:
; C dungeon_quest.c:111  void music(void) { if(shot_left) shot_update(); else kill_voice(6); if(fx_left) { --fx_left; if(!fx_left) kill_voice(2);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_248:
    LD R0,[c_73686F745F6C656674]
    LDI R1,0
    OR R0,R1
    BEQ L_250
; relaxed conditional jump
    CALL c_73686F745F757064617465
    JR L_251
L_250:
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
L_251:
    LD R0,[c_66785F6C656674]
    LDI R1,0
    OR R0,R1
    BEQ L_252
; relaxed conditional jump
    LD R0,[c_66785F6C656674]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_66785F6C656674+0],R0
    LD R0,[c_66785F6C656674]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_255
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
L_255:
L_254:
L_252:
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    BNE L_257
; relaxed conditional jump
    CALL c_7468656D655F6D75736963
    JR L_258
L_257:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_259
; relaxed conditional jump
    CALL c_67616D65706C61795F6D75736963
    JR L_260
L_259:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_261
; relaxed conditional jump
    CALL c_66616E666172655F6D75736963
L_261:
L_260:
L_258:
L_249:
    LDI16 RP0,0
L_247:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6B6579626F617264:
; C dungeon_quest.c:113  void keyboard(void) { uint16_t k; uint8_t i; for(i=0;i<8;++i) { k=ahn8_key(); if(k==65535) return; if(k==240) key_break=
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_264:
L_266:
L_267:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_272
L_269:
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_274
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_263
L_274:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_276
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6B65795F627265616B+0],R0
    JMP L_277
L_276:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_278
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6B65795F657874+0],R0
    JR L_279
L_278:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BNE L_283
; relaxed conditional jump
    LD R0,[c_6B65795F657874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_284
L_283:
    LDI16 RP0,0
L_284:
    OR R0,R1
    BEQ L_281
; relaxed conditional jump
    LD R0,[c_6B65795F627265616B]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    LDI R1,0
    ST [c_73706163655F646F776E+0],R0
L_281:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F627265616B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F657874+0],R0
L_280:
L_279:
L_277:
L_273:
L_270:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_272:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_269
L_271:
L_268:
L_265:
    LDI16 RP0,0
L_263:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_696E74726F5F616E696D6174696F6E:
; C dungeon_quest.c:114  void intro_animation(void) { uint8_t x; ++intro_tick; if(intro_tick&7) return; x=(uint8_t)((intro_tick>>3)&15); address(
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_286:
L_288:
    LD R0,[c_696E74726F5F7469636B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_696E74726F5F7469636B+0],R0
    LD R0,[c_696E74726F5F7469636B]
    LDI R1,0
    ANDI R0,7
    LDI R1,0
    OR R0,R1
    BEQ L_289
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_285
L_289:
    LD R0,[c_696E74726F5F7469636B]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0xD780
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDI16 RP0,0xD780
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000F
    ADD16 RP0,RP1
    ANDI R0,15
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDI16 RP0,0xE100
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDXI R2,[RP3+0]
    LDI R3,0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDI16 RP0,0xE100
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000F
    ADD16 RP0,RP1
    ANDI R0,15
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_287:
    LDI16 RP0,0
L_285:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_687564:
; C dungeon_quest.c:115  void hud(void) { text_at(2,1,"DEPTH"); number(8,1,(uint8_t)(level+1)); text_at(12,1,"HP"); number(15,1,hp); text_at(20,1
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_292:
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6870]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x0014
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_67656D73]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x001E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0022
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6B6579]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
L_293:
    LDI16 RP0,0
L_291:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73637265656E:
; C dungeon_quest.c:117  void screen(uint8_t mode) { state=mode; silence(); intro_tick=0; blank(); if(mode==0) { text_at(13,5,"DUNGEON QUEST"); t
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_295:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_73696C656E6365
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_696E74726F5F7469636B+0],R0
    CALL c_626C616E6B
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_297
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0014
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_299:
    JMP L_298
L_297:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_301
; relaxed conditional jump
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JR L_302
L_301:
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_302:
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_13
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_67656D73]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_14
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_300:
L_298:
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_296:
    LDI16 RP0,0
L_294:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_656E656D795F6174:
; C dungeon_quest.c:118  uint8_t enemy_at(uint8_t x,uint8_t y) { uint8_t i; for(i=0;i<7;++i) if(eh[i] && ex[i]==x && ey[i]==y) return i; return 2
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_304:
L_306:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_311
L_308:
    LDI16 RP0,c_6568
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_316
; relaxed conditional jump
    LDI16 RP0,c_6578
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_317
L_316:
    LDI16 RP0,0
L_317:
    OR R0,R1
    BEQ L_314
; relaxed conditional jump
    LDI16 RP0,c_6579
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_315
L_314:
    LDI16 RP0,0
L_315:
    OR R0,R1
    BEQ L_312
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    JR L_303
L_312:
L_309:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_311:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_308
L_310:
L_307:
    LDI16 RP0,0x00FF
    LDI R1,0
    JR L_303
L_305:
    LDI16 RP0,0
L_303:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_68757274:
; C dungeon_quest.c:120  void hurt(void) { if(invul) return; invul=45; if(hp) --hp; effect(1); if(!hp) screen(3); else hud(); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_319:
    LD R0,[c_696E76756C]
    LDI R1,0
    OR R0,R1
    BEQ L_321
; relaxed conditional jump
    LDI16 RP0,0
    JR L_318
L_321:
    LDI16 RP0,0x002D
    LDI R1,0
    ST [c_696E76756C+0],R0
    LD R0,[c_6870]
    LDI R1,0
    OR R0,R1
    BEQ L_323
; relaxed conditional jump
    LD R0,[c_6870]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6870+0],R0
L_323:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
    LD R0,[c_6870]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_325
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_73637265656E
    ADJSP +2
    JR L_326
L_325:
    CALL c_687564
L_326:
L_320:
    LDI16 RP0,0
L_318:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656E656D795F73746570:
; C dungeon_quest.c:121  uint8_t enemy_step(uint8_t i,uint8_t d) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_328:
L_330:
L_331:
L_332:
L_333:
; C dungeon_quest.c:122  uint8_t x,y,ox,oy; ox=ex[i]; oy=ey[i]; x=ox; y=oy;
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
; C dungeon_quest.c:123  if(d==16) --y; else if(d==32) ++y; else if(d==64) --x; else ++x;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BNE L_334
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JR L_335
L_334:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_336
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JR L_337
L_336:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BNE L_338
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JR L_339
L_338:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_339:
L_337:
L_335:
; C dungeon_quest.c:124  if(x==px && y==py) { hurt(); return 1; }
    LDXI R0,[RP3+2]
    LDI R1,0
    LD R2,[c_7078]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_342
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LD R2,[c_7079]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_343
L_342:
    LDI16 RP0,0
L_343:
    OR R0,R1
    BEQ L_340
; relaxed conditional jump
    CALL c_68757274
    LDI16 RP0,0x0001
    LDI R1,0
    JMP L_327
L_344:
L_340:
; C dungeon_quest.c:125  if(world[pos(x,y)]!='.' || enemy_at(x,y)!=255) return 0;
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_347
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F6174
    ADJSP +4
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_348
L_347:
    LDI16 RP0,1
L_348:
    OR R0,R1
    BEQ L_345
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_327
L_345:
; C dungeon_quest.c:126  ex[i]=x; ey[i]=y; cell(ox,oy); cell(x,y); return 1;
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_327
L_329:
    LDI16 RP0,0
L_327:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_656E656D696573:
; C dungeon_quest.c:128  void enemies(void) {
    LDI16 RP1,11
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_350:
L_352:
L_353:
L_354:
L_355:
L_356:
L_357:
L_358:
; C dungeon_quest.c:130  ++turns;
    LD R0,[c_7475726E73]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_7475726E73+0],R0
; C dungeon_quest.c:131  for(i=0;i<7;++i) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_363
L_360:
; C dungeon_quest.c:132  if(!eh[i]) continue;
    LDI16 RP0,c_6568
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_365
; relaxed conditional jump
    JMP L_361
L_365:
; C dungeon_quest.c:133  dx=(int)px-ex[i]; dy=(int)py-ey[i]; ax=dx; ay=dy;
    LD R0,[c_7078]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+3],RP0
    LD R0,[c_7079]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDXI16 RP0,[RP3+3]
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+5]
    STXI16 [RP3+9],RP0
; C dungeon_quest.c:134  if(ax<0) ax=-ax; if(ay<0) ay=-ay;
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_367
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+7],RP0
L_367:
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_369
; relaxed conditional jump
    LDXI16 RP0,[RP3+9]
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+9],RP0
L_369:
; C dungeon_quest.c:135  d=128; if(dx<0) d=64; e=32; if(dy<0) e=16;
    LDI16 RP0,0x0080
    LDI R1,0
    STXI [RP3+1],R0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_371
; relaxed conditional jump
    LDI16 RP0,0x0040
    LDI R1,0
    STXI [RP3+1],R0
L_371:
    LDI16 RP0,0x0020
    LDI R1,0
    STXI [RP3+2],R0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_373
; relaxed conditional jump
    LDI16 RP0,0x0010
    LDI R1,0
    STXI [RP3+2],R0
L_373:
; C dungeon_quest.c:136  if(ax+ay<=9) {
    LDXI16 RP0,[RP3+7]
    LDXI16 RP1,[RP3+9]
    ADD16 RP0,RP1
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLE +3
    JMP L_375
; C dungeon_quest.c:137  if(ax>=ay) { if(ax && enemy_step(i,d)) { if(state!=1) return; continue; } if(ay && enemy_step(i,e)) { if(state!=1) retur
    LDXI16 RP0,[RP3+7]
    LDXI16 RP1,[RP3+9]
    CMP16 RP0,RP1
    BGE +3
    JMP L_378
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_383
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F73746570
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_384
L_383:
    LDI16 RP0,0
L_384:
    OR R0,R1
    BEQ L_381
; relaxed conditional jump
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_386
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_349
L_386:
    JMP L_361
L_385:
L_381:
    LDXI16 RP0,[RP3+9]
    OR R0,R1
    BEQ L_390
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F73746570
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_391
L_390:
    LDI16 RP0,0
L_391:
    OR R0,R1
    BEQ L_388
; relaxed conditional jump
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_393
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_349
L_393:
    JMP L_361
L_392:
L_388:
L_380:
    JMP L_379
L_378:
; C dungeon_quest.c:138  else { if(ay && enemy_step(i,e)) { if(state!=1) return; continue; } if(ax && enemy_step(i,d)) { if(state!=1) return; con
    LDXI16 RP0,[RP3+9]
    OR R0,R1
    BEQ L_398
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F73746570
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_399
L_398:
    LDI16 RP0,0
L_399:
    OR R0,R1
    BEQ L_396
; relaxed conditional jump
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_401
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_349
L_401:
    JMP L_361
L_400:
L_396:
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_405
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F73746570
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_406
L_405:
    LDI16 RP0,0
L_406:
    OR R0,R1
    BEQ L_403
; relaxed conditional jump
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_408
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_349
L_408:
    JMP L_361
L_407:
L_403:
L_395:
L_379:
L_377:
L_375:
; C dungeon_quest.c:140  d=(uint8_t)((turns+i)&3); if(d==0) e=16; else if(d==1) e=32; else if(d==2) e=64; else e=128;
    LD R0,[c_7475726E73]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_410
; relaxed conditional jump
    LDI16 RP0,0x0010
    LDI R1,0
    STXI [RP3+2],R0
    JR L_411
L_410:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_412
; relaxed conditional jump
    LDI16 RP0,0x0020
    LDI R1,0
    STXI [RP3+2],R0
    JR L_413
L_412:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_414
; relaxed conditional jump
    LDI16 RP0,0x0040
    LDI R1,0
    STXI [RP3+2],R0
    JR L_415
L_414:
    LDI16 RP0,0x0080
    LDI R1,0
    STXI [RP3+2],R0
L_415:
L_413:
L_411:
; C dungeon_quest.c:141  enemy_step(i,e); if(state!=1) return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F73746570
    ADJSP +4
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_416
; relaxed conditional jump
    LDI16 RP0,0
    JR L_349
L_416:
L_364:
L_361:
; C dungeon_quest.c:131  for(i=0;i<7;++i) {
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_363:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_360
L_362:
L_359:
L_351:
    LDI16 RP0,0
L_349:
    LDI16 RP1,11
    ADD16 RP3,RP1
    RET

c_61696D:
; C dungeon_quest.c:145  uint8_t aim(void) { uint8_t i,best,visible,x,y; int dx,dy,ax,ay,sx,sy,d,score,bestscore; best=255; bestscore=32767; for(
    LDI16 RP1,23
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_419:
L_421:
L_422:
L_423:
L_424:
L_425:
L_426:
L_427:
L_428:
L_429:
L_430:
L_431:
L_432:
L_433:
L_434:
    LDI16 RP0,0x00FF
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x7FFF
    STXI16 [RP3+21],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_439
L_436:
    LDI16 RP0,c_6568
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_441
; relaxed conditional jump
    JMP L_437
L_441:
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LD R2,[c_7078]
    LDI R3,0
    SUB16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LD R2,[c_7079]
    LDI R3,0
    SUB16 RP0,RP1
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+5]
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+7]
    STXI16 [RP3+11],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_443
; relaxed conditional jump
    LDXI16 RP0,[RP3+9]
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+9],RP0
L_443:
    LDXI16 RP0,[RP3+11]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_445
; relaxed conditional jump
    LDXI16 RP0,[RP3+11]
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+11],RP0
L_445:
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+11]
    ADD16 RP0,RP1
    STXI16 [RP3+17],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    LDXI16 RP0,[RP3+9]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_451
; relaxed conditional jump
    LDXI16 RP0,[RP3+11]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_452
L_451:
    LDI16 RP0,1
L_452:
    OR R0,R1
    BNE L_449
; relaxed conditional jump
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_450
L_449:
    LDI16 RP0,1
L_450:
    OR R0,R1
    BNE +3
    JMP L_447
    LDI16 RP0,0x0000
    STXI16 [RP3+13],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+15],RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_454
; relaxed conditional jump
    LDI16 RP0,0x0001
    STXI16 [RP3+13],RP0
L_454:
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_456
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    STXI16 [RP3+13],RP0
L_456:
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_458
; relaxed conditional jump
    LDI16 RP0,0x0001
    STXI16 [RP3+15],RP0
L_458:
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_460
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    STXI16 [RP3+15],RP0
L_460:
    LD R0,[c_7078]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LD R0,[c_7079]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_466
L_463:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI16 RP1,[RP3+13]
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDXI16 RP1,[RP3+15]
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BEQ L_470
; relaxed conditional jump
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_471
L_470:
    LDI16 RP0,1
L_471:
    OR R0,R1
    BEQ L_468
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_465
L_472:
L_468:
L_467:
L_464:
L_466:
    LDXI R0,[RP3+3]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_473
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_474
L_473:
    LDI16 RP0,1
L_474:
    OR R0,R1
    BEQ +3
    JMP L_463
L_465:
L_462:
L_453:
L_447:
    LDXI16 RP0,[RP3+17]
    STXI16 [RP3+19],RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_475
; relaxed conditional jump
    LDXI16 RP0,[RP3+19]
    LDI16 RP1,0x0064
    ADD16 RP0,RP1
    STXI16 [RP3+19],RP0
L_475:
    LDXI16 RP0,[RP3+19]
    LDXI16 RP1,[RP3+21]
    CMP16 RP0,RP1
    BGE L_477
; relaxed conditional jump
    LDXI16 RP0,[RP3+19]
    STXI16 [RP3+21],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
L_479:
L_477:
L_440:
L_437:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_439:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_436
L_438:
L_435:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    JR L_418
L_420:
    LDI16 RP0,0
L_418:
    LDI16 RP1,23
    ADD16 RP3,RP1
    RET

c_73686F6F74:
; C dungeon_quest.c:146  void shoot(void) { uint8_t i; if(fire_delay) return; for(i=0;i<4;++i) if(!active[i]) { bx[i]=px; by[i]=py; bd[i]=facing;
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_481:
L_483:
    LD R0,[c_666972655F64656C6179]
    LDI R1,0
    OR R0,R1
    BEQ L_484
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_480
L_484:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_490
L_487:
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_491
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_7078]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_7079]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6264
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_666163696E67]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_62746172676574
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61696D
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x000A
    LDI R1,0
    ST [c_666972655F64656C6179+0],R0
    CALL c_73686F74
    LDI16 RP0,0
    JR L_480
L_493:
L_491:
L_488:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_490:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_487
L_489:
L_486:
L_482:
    LDI16 RP0,0
L_480:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62756C6C657473:
; C dungeon_quest.c:147  void bullets(void) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_495:
L_497:
L_498:
L_499:
L_500:
L_501:
L_502:
L_503:
; C dungeon_quest.c:149  for(i=0;i<4;++i) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_508
L_505:
; C dungeon_quest.c:150  if(!active[i]) continue;
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_510
; relaxed conditional jump
    JMP L_506
L_510:
; C dungeon_quest.c:151  ox=bx[i]; oy=by[i]; x=ox; y=oy; j=enemy_at(x,y); if(j!=255) { active[i]=0; --eh[j]; if(!eh[j]) ++kills; effect(6); cell(
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F6174
    ADJSP +4
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BNE +3
    JMP L_512
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6568
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6568
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_515
; relaxed conditional jump
    LD R0,[c_6B696C6C73]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6B696C6C73+0],R0
L_515:
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    JMP L_506
L_514:
L_512:
; C dungeon_quest.c:152  t=btarget[i]; if(t!=255 && eh[t]) { if(ex[t]>x) ++x; else if(ex[t]<x) --x; if(ey[t]>y) ++y; else if(ey[t]<y) --y; } else
    LDI16 RP0,c_62746172676574
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BEQ L_519
; relaxed conditional jump
    LDI16 RP0,c_6568
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_520
L_519:
    LDI16 RP0,0
L_520:
    OR R0,R1
    BNE +3
    JMP L_517
    LDI16 RP0,c_6578
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    BLE L_522
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JR L_523
L_522:
    LDI16 RP0,c_6578
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_524
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_524:
L_523:
    LDI16 RP0,c_6579
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BLE L_526
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JR L_527
L_526:
    LDI16 RP0,c_6579
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_528
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_528:
L_527:
L_521:
    JMP L_518
L_517:
    LDI16 RP0,c_6264
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BNE L_531
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JR L_532
L_531:
    LDI16 RP0,c_6264
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_533
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JR L_534
L_533:
    LDI16 RP0,c_6264
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BNE L_535
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JR L_536
L_535:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_536:
L_534:
L_532:
L_530:
L_518:
; C dungeon_quest.c:153  if(x>=W || y>=H) { active[i]=0; cell(ox,oy); continue; }
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BGE L_539
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0017
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_540
L_539:
    LDI16 RP0,1
L_540:
    OR R0,R1
    BEQ L_537
; relaxed conditional jump
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    JMP L_506
L_541:
L_537:
; C dungeon_quest.c:154  if(x!=ox && y!=oy && (world[pos(x,oy)]=='#' || world[pos(ox,y)]=='#')) { active[i]=0; cell(ox,oy); continue; }
    LDXI R0,[RP3+1]
    LDI R1,0
    LDXI R2,[RP3+3]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_546
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_547
L_546:
    LDI16 RP0,0
L_547:
    OR R0,R1
    BNE +3
    JMP L_544
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BEQ L_548
; relaxed conditional jump
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_549
L_548:
    LDI16 RP0,1
L_549:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_545
L_544:
    LDI16 RP0,0
L_545:
    OR R0,R1
    BEQ L_542
; relaxed conditional jump
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    JMP L_506
L_550:
L_542:
; C dungeon_quest.c:155  active[i]=0; cell(ox,oy);
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
; C dungeon_quest.c:156  if(world[pos(x,y)]=='#' || world[pos(x,y)]=='E') continue;
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BEQ L_553
; relaxed conditional jump
    LDI16 RP0,c_776F726C64
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_554
L_553:
    LDI16 RP0,1
L_554:
    OR R0,R1
    BEQ L_551
; relaxed conditional jump
    JMP L_506
L_551:
; C dungeon_quest.c:157  j=enemy_at(x,y); if(j!=255) { --eh[j]; if(!eh[j]) ++kills; effect(6); cell(x,y); continue; }
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F6174
    ADJSP +4
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BEQ L_555
; relaxed conditional jump
    LDI16 RP0,c_6568
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6568
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_558
; relaxed conditional jump
    LD R0,[c_6B696C6C73]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6B696C6C73+0],R0
L_558:
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    JR L_506
L_557:
L_555:
; C dungeon_quest.c:158  bx[i]=x; by[i]=y; active[i]=1; cell(x,y);
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_616374697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
L_509:
L_506:
; C dungeon_quest.c:149  for(i=0;i<4;++i) {
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_508:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_505
L_507:
L_504:
L_496:
    LDI16 RP0,0
L_494:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6D6F7665:
; C dungeon_quest.c:161  void move(uint8_t dir) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_561:
L_563:
L_564:
L_565:
L_566:
L_567:
L_568:
; C dungeon_quest.c:162  uint8_t x,y,c,ox,oy; uint16_t a; x=px; y=py;
    LD R0,[c_7078]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LD R0,[c_7079]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
; C dungeon_quest.c:163  if(dir&16) { --y; facing=16; } else if(dir&32) { ++y; facing=32; } else if(dir&64) { --x; facing=64; } else if(dir&128) 
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_569
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0010
    LDI R1,0
    ST [c_666163696E67+0],R0
L_571:
    JMP L_570
L_569:
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_572
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0020
    LDI R1,0
    ST [c_666163696E67+0],R0
L_574:
    JR L_573
L_572:
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_575
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0040
    LDI R1,0
    ST [c_666163696E67+0],R0
L_577:
    JR L_576
L_575:
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_578
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0080
    LDI R1,0
    ST [c_666163696E67+0],R0
L_580:
    JR L_579
L_578:
    LDI16 RP0,0
    JMP L_560
L_579:
L_576:
L_573:
L_570:
; C dungeon_quest.c:164  a=pos(x,y); c=world[a]; if(c=='#') return;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_706F73
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDI16 RP0,c_776F726C64
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BNE L_581
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_560
L_581:
; C dungeon_quest.c:165  if(enemy_at(x,y)!=255) { hurt(); return; }
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656E656D795F6174
    ADJSP +4
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BEQ L_583
; relaxed conditional jump
    CALL c_68757274
    LDI16 RP0,0
    JMP L_560
L_585:
L_583:
; C dungeon_quest.c:166  if(c=='E') { if(!key) return; if(level==2) { screen(2); return; } ++level; silence(); state=4; blank(); text_at(12,9,"VA
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BEQ +3
    JMP L_586
    LD R0,[c_6B6579]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_589
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_560
L_589:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_591
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_73637265656E
    ADJSP +2
    LDI16 RP0,0
    JMP L_560
L_593:
L_591:
    LD R0,[c_6C6576656C]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6C6576656C+0],R0
    CALL c_73696C656E6365
    LDI16 RP0,0x0004
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_626C616E6B
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_15
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_16
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0
    JMP L_560
L_588:
L_586:
; C dungeon_quest.c:167  ox=px; oy=py; px=x; py=y;
    LD R0,[c_7078]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LD R0,[c_7079]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    ST [c_7078+0],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    ST [c_7079+0],R0
; C dungeon_quest.c:168  if(c=='K') { key=1; effect(15); } if(c=='G') { ++gems; effect(12); } if(c=='H') { hp+=3; if(hp>12) hp=12; effect(10); }
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x004B
    CMP16 RP0,RP1
    BNE L_594
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6B6579+0],R0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_596:
L_594:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0047
    CMP16 RP0,RP1
    BNE L_597
; relaxed conditional jump
    LD R0,[c_67656D73]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_67656D73+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_599:
L_597:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0048
    CMP16 RP0,RP1
    BNE L_600
; relaxed conditional jump
    LD R0,[c_6870]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDI R1,0
    ST [c_6870+0],R0
    LD R0,[c_6870]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLE L_603
; relaxed conditional jump
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_6870+0],R0
L_603:
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_602:
L_600:
; C dungeon_quest.c:169  world[a]='.'; cell(ox,oy); cell(x,y); if(c!='.') hud();
    LDI16 RP0,c_776F726C64
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63656C6C
    ADJSP +4
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BEQ L_605
; relaxed conditional jump
    CALL c_687564
L_605:
L_562:
    LDI16 RP0,0
L_560:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C dungeon_quest.c:171  int main(void) { uint8_t pad,high,start,dir; uint16_t i; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile uint8_t *
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_608:
L_610:
L_611:
L_612:
L_613:
L_614:
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF108
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF109
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_619
L_616:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_617:
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_619:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO L_616
; relaxed conditional jump
L_618:
L_615:
    CALL c_6C6F61645F617274
    LDI16 RP0,0xF110
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF111
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_624
L_621:
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDI16 RP0,c_636F6C6F7273
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_622:
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_624:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO L_621
; relaxed conditional jump
L_623:
L_620:
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF201
    PUSH16 RP0
    LDI16 RP0,0x00B4
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0064
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x005C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001E
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x005A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00AC
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x002D
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x009B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0030
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0041
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0041
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0037
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0037
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00B9
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0030
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00DC
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0096
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0030
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0090
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_73637265656E
    ADJSP +2
    JMP L_629
L_626:
    JR L_635
L_632:
L_636:
L_633:
L_635:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_632
; relaxed conditional jump
L_634:
L_631:
    JR L_641
L_638:
L_642:
L_639:
L_641:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_638
; relaxed conditional jump
L_640:
L_637:
    CALL c_6D75736963
    CALL c_6B6579626F617264
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    BNE L_643
; relaxed conditional jump
    CALL c_696E74726F5F616E696D6174696F6E
L_643:
    LDI16 RP0,0xF410
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0xF411
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_645
; relaxed conditional jump
    CALL c_73696C656E6365
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    JMP L_607
L_647:
L_645:
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,240
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE +3
    JMP L_648
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ L_655
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_656
L_655:
    LDI16 RP0,0
L_656:
    OR R0,R1
    BEQ L_653
; relaxed conditional jump
    LD R0,[c_70726576]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_654
L_653:
    LDI16 RP0,0
L_654:
    OR R0,R1
    BEQ L_651
; relaxed conditional jump
    CALL c_73696C656E6365
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_6870+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_67656D73+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B696C6C73+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_7365747570
L_657:
L_651:
L_650:
    JMP L_649
L_648:
    LD R0,[c_64656C6179]
    LDI R1,0
    OR R0,R1
    BEQ L_659
; relaxed conditional jump
    LD R0,[c_64656C6179]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_64656C6179+0],R0
L_659:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_663
; relaxed conditional jump
    LD R0,[c_64656C6179]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_665
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_70726576]
    LDI R1,0
    ANDI R0,240
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_666
L_665:
    LDI16 RP0,1
L_666:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_664
L_663:
    LDI16 RP0,0
L_664:
    OR R0,R1
    BEQ L_661
; relaxed conditional jump
    LDI16 RP0,0x0006
    LDI R1,0
    ST [c_64656C6179+0],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D6F7665
    ADJSP +2
L_667:
L_661:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_668
    LD R0,[c_696E76756C]
    LDI R1,0
    OR R0,R1
    BEQ L_671
; relaxed conditional jump
    LD R0,[c_696E76756C]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_696E76756C+0],R0
L_671:
    LD R0,[c_666972655F64656C6179]
    LDI R1,0
    OR R0,R1
    BEQ L_673
; relaxed conditional jump
    LD R0,[c_666972655F64656C6179]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_666972655F64656C6179+0],R0
L_673:
    LD R0,[c_73706163655F646F776E]
    LDI R1,0
    OR R0,R1
    BNE L_679
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_680
L_679:
    LDI16 RP0,1
L_680:
    OR R0,R1
    BNE L_677
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_678
L_677:
    LDI16 RP0,1
L_678:
    OR R0,R1
    BEQ L_675
; relaxed conditional jump
    CALL c_73686F6F74
L_675:
    LD R0,[c_62756C6C65745F636C6F636B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_62756C6C65745F636C6F636B+0],R0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLT L_681
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_62756C6C65745F636C6F636B+0],R0
    CALL c_62756C6C657473
L_683:
L_681:
    LD R0,[c_656E656D795F636C6F636B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_656E656D795F636C6F636B+0],R0
    PUSH16 RP0
    LDI16 RP0,0x0012
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_684
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656E656D795F636C6F636B+0],R0
    CALL c_656E656D696573
L_686:
L_684:
L_670:
L_668:
L_658:
L_649:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_70726576+0],R0
L_630:
L_627:
L_629:
    LDI16 RP0,0x0001
    OR R0,R1
    BEQ +3
    JMP L_626
L_628:
L_625:
    LDI16 RP0,0x0000
    JR L_607
L_609:
    LDI16 RP0,0
L_607:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; 16-bit shift and add. Return low product in RP0.
__mul:
    LDI16 RP2,0
__mul_loop:
    SHR R3
    RCR R2
    BCC __mul_next
    ADD16 RP2,RP0
__mul_next:
    ADD16 RP0,RP0
    TEST R3,R3
    BNE __mul_loop
    TEST R2,R2
    BNE __mul_loop
    MOV16 RP0,RP2
    RET
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
str_0:
    .byte 68,69,80,84,72,0
str_1:
    .byte 72,80,0
str_2:
    .byte 71,69,77,83,0
str_3:
    .byte 75,69,89,0
str_4:
    .byte 65,82,82,79,87,83,32,77,79,86,69,32,32,83,80,65
    .byte 67,69,32,70,73,82,69,0
str_5:
    .byte 68,85,78,71,69,79,78,32,81,85,69,83,84,0
str_6:
    .byte 84,72,69,32,84,72,82,69,69,32,86,65,85,76,84,83
    .byte 32,79,70,32,65,83,72,0
str_7:
    .byte 70,73,78,68,32,84,72,69,32,75,69,89,32,79,78,32
    .byte 69,65,67,72,32,70,76,79,79,82,0
str_8:
    .byte 83,80,65,67,69,32,84,79,32,65,85,84,79,32,65,73
    .byte 77,32,65,78,68,32,70,73,82,69,0
str_9:
    .byte 71,69,77,83,32,83,67,79,82,69,32,32,80,79,84,73
    .byte 79,78,83,32,72,69,65,76,0
str_10:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,84,79,32,83
    .byte 84,65,82,84,0
str_11:
    .byte 84,72,69,32,86,65,85,76,84,83,32,65,82,69,32,67
    .byte 79,78,81,85,69,82,69,68,0
str_12:
    .byte 76,79,83,84,32,73,78,32,84,72,69,32,68,65,82,75
    .byte 0
str_13:
    .byte 71,69,77,83,32,70,79,85,78,68,0
str_14:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,84,79,32,82
    .byte 69,84,82,89,0
str_15:
    .byte 86,65,85,76,84,32,67,76,69,65,82,69,68,0
str_16:
    .byte 69,78,84,69,82,73,78,71,32,68,69,80,84,72,0
init_0:
    .byte 17,17,17,17,17,17,17,17,17,33,17,17,17,17,17,17
    .byte 17,17,17,17,17,17,18,17,17,17,17,17,17,17,17,17
    .byte 68,68,68,68,69,85,69,85,69,85,69,85,68,68,68,68
    .byte 85,69,85,69,85,69,85,69,68,68,68,68,51,51,51,51
    .byte 51,51,51,51,54,102,102,99,54,119,119,99,54,118,118,99
    .byte 54,119,119,99,54,118,118,99,54,102,102,99,51,51,51,51
    .byte 17,17,17,17,17,17,17,17,17,25,17,17,17,153,145,17
    .byte 17,25,17,17,17,25,17,17,17,17,17,17,17,17,17,17
    .byte 17,17,17,17,17,26,161,17,17,170,170,17,17,175,170,17
    .byte 17,26,161,17,17,26,161,17,17,17,17,17,17,17,17,17
    .byte 17,17,17,17,17,28,193,17,17,28,193,17,28,204,204,193
    .byte 28,204,204,193,17,28,193,17,17,28,193,17,17,17,17,17
    .byte 17,17,17,17,17,136,136,17,24,255,255,129,24,248,143,129
    .byte 24,136,136,129,17,136,136,17,17,129,24,17,17,17,17,17
    .byte 17,17,17,17,17,27,177,17,17,187,187,17,27,251,251,177
    .byte 27,187,187,177,17,187,187,17,27,27,177,177,17,17,17,17
    .byte 17,17,17,17,17,17,17,17,17,31,241,17,17,255,255,17
    .byte 17,255,255,17,17,31,241,17,17,17,17,17,17,17,17,17
init_1:
    .byte 14,17,17,31,17,17,17,30,17,17,30,17,17,30,14,17
    .byte 16,16,16,17,14,30,17,17,17,17,17,30,31,16,16,30
    .byte 16,16,31,31,16,16,30,16,16,16,14,17,16,23,17,17
    .byte 15,17,17,17,31,17,17,17,14,4,4,4,4,4,14,7
    .byte 2,2,2,18,18,12,17,18,20,24,20,18,17,16,16,16
    .byte 16,16,16,31,17,27,21,21,17,17,17,17,25,21,19,17
    .byte 17,17,14,17,17,17,17,17,14,30,17,17,30,16,16,16
    .byte 14,17,17,17,21,18,13,30,17,17,30,20,18,17,15,16
    .byte 16,14,1,1,30,31,4,4,4,4,4,4,17,17,17,17
    .byte 17,17,14,17,17,17,17,17,10,4,17,17,17,21,21,27
    .byte 17,17,17,10,4,10,17,17,17,17,10,4,4,4,4,31
    .byte 1,2,4,8,16,31,14,17,19,21,25,17,14,4,12,4
    .byte 4,4,4,14,14,17,1,2,4,8,31,30,1,1,14,1
    .byte 1,30,2,6,10,18,31,2,2,31,16,16,30,1,1,30
    .byte 14,16,16,30,17,17,14,31,1,2,4,8,8,8,14,17
    .byte 17,14,17,17,14,14,17,17,15,1,1,14
init_2:
    .byte 0,0,0,154,178,0,122,200,0,7,225,0,154,11,1,53
    .byte 101,1,52,23,2,81,162,2,106,202,2,231,33,3,26,132
    .byte 3,160,185,3,105,46,4,126,177,4,161,68,5,211,148,5
init_3:
    .byte 0,0,18,1,35,2,52,3,69,4,103,6,137,8,171,10
    .byte 205,12,239,14,207,12,142,3,79,2,175,5,255,10,255,15
init_4:
    .byte 3,0,6,8,5,0,8,10,3,6,8,0,2,5,7,0
init_5:
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,46,35,46,46,46,46,77,46,46,46,46,35
    .byte 46,46,71,35,46,46,46,46,46,46,46,46,46,77,46,35
    .byte 46,46,46,46,46,35,35,46,35,46,35,46,35,35,35,35
    .byte 35,46,35,46,35,46,35,46,35,46,35,46,35,35,35,46
    .byte 35,46,35,35,35,75,35,46,35,35,46,35,71,46,46,46
    .byte 46,35,46,35,46,35,69,35,46,46,46,46,46,35,46,35
    .byte 46,46,46,35,46,46,46,46,46,35,46,35,35,46,35,46
    .byte 35,35,35,46,46,46,35,46,35,35,35,35,35,46,46,46
    .byte 35,46,35,46,35,46,35,35,35,35,35,35,35,46,35,35
    .byte 46,35,46,35,46,35,46,35,46,46,46,46,46,46,46,35
    .byte 72,46,46,46,46,46,46,35,46,35,46,46,46,46,46,35
    .byte 46,35,35,46,35,46,35,46,35,46,35,35,35,35,35,35
    .byte 35,46,35,35,35,35,35,35,35,35,35,46,35,35,35,35
    .byte 46,46,35,77,35,35,46,35,46,46,46,35,46,46,46,35
    .byte 46,46,46,46,46,46,46,46,46,46,46,72,46,71,46,35
    .byte 46,46,46,46,46,35,46,35,35,46,35,35,35,35,35,35
    .byte 35,46,35,35,35,46,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,46,35,35,35,46,35,46,35,35,46,46,46,46
    .byte 46,46,46,35,46,46,46,35,46,35,46,46,46,35,46,46
    .byte 46,46,46,46,46,46,46,35,46,46,46,35,46,35,35,35
    .byte 35,35,35,35,35,46,35,35,46,46,35,46,35,46,35,46
    .byte 35,77,35,35,35,46,35,35,35,35,35,46,35,35,35,46
    .byte 35,35,46,46,46,46,46,35,46,35,46,46,46,35,46,46
    .byte 46,35,46,46,46,46,46,46,46,46,46,46,46,46,46,35
    .byte 46,46,46,35,35,72,46,46,35,35,35,46,46,46,35,35
    .byte 35,35,35,35,35,35,35,46,35,46,35,35,35,46,35,35
    .byte 35,35,35,46,35,35,35,35,46,35,46,46,46,35,46,35
    .byte 46,46,46,35,46,46,46,46,46,35,46,35,46,35,46,35
    .byte 46,35,46,46,46,46,46,35,46,35,35,35,35,35,35,46
    .byte 35,46,35,35,35,46,35,46,35,35,35,46,35,35,35,46
    .byte 35,46,35,46,35,46,35,46,35,77,35,46,35,35,46,46
    .byte 46,46,46,35,46,46,46,35,46,46,46,35,46,46,46,35
    .byte 46,46,46,35,46,46,46,35,46,46,46,35,46,46,46,35
    .byte 35,71,35,35,35,35,35,35,35,46,35,46,35,35,35,77
    .byte 35,46,35,46,35,35,35,46,35,35,35,46,35,46,35,35
    .byte 35,46,35,35,46,35,46,46,46,35,46,46,46,35,46,46
    .byte 46,35,46,35,46,46,46,35,46,46,46,35,46,46,46,35
    .byte 46,46,46,46,46,35,35,77,35,46,46,46,35,46,35,46
    .byte 35,35,35,46,35,46,35,46,35,46,35,35,35,35,35,46
    .byte 35,35,35,46,35,35,35,35,35,35,46,35,46,35,46,35
    .byte 46,46,46,35,46,46,46,35,46,35,46,46,46,35,46,46
    .byte 46,35,46,35,46,46,46,71,46,46,46,35,35,46,35,46
    .byte 35,46,35,35,35,46,35,35,35,35,35,46,35,46,35,46
    .byte 35,46,35,46,35,46,35,46,35,35,35,35,35,46,35,35
    .byte 46,46,46,35,46,46,46,46,46,46,46,46,46,46,46,35
    .byte 46,46,46,46,46,35,46,46,46,46,46,35,46,46,46,46
    .byte 46,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,0
init_6:
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,46,46,46,35,46,46,46,46,46,46,46,46
    .byte 46,46,46,35,46,46,46,46,46,35,46,35,46,46,46,46
    .byte 46,35,46,46,46,35,35,35,35,46,35,46,35,46,35,35
    .byte 35,46,35,35,35,46,35,46,35,35,35,46,35,46,35,46
    .byte 46,46,46,46,35,46,35,46,35,35,46,35,46,35,46,35
    .byte 46,46,46,46,46,35,46,46,46,35,46,35,46,46,72,35
    .byte 46,46,46,35,46,35,46,35,46,35,69,35,35,46,35,46
    .byte 35,46,35,46,46,46,35,46,35,35,35,46,35,46,35,71
    .byte 35,35,35,46,35,35,35,46,35,46,35,46,35,35,35,35
    .byte 46,46,46,35,46,35,46,46,46,35,46,46,46,35,46,35
    .byte 46,35,46,35,46,46,46,35,46,46,46,35,46,35,75,46
    .byte 46,35,35,46,35,35,35,46,35,35,35,35,35,35,35,46
    .byte 35,46,35,46,35,46,35,35,35,35,35,46,35,46,35,77
    .byte 35,46,35,46,35,35,46,46,46,35,46,46,46,35,46,46
    .byte 46,35,77,35,46,46,46,35,46,46,46,46,46,46,46,46
    .byte 46,35,46,46,46,46,46,35,35,35,35,46,35,35,46,35
    .byte 35,46,35,46,35,46,35,35,35,35,35,35,35,35,35,46
    .byte 35,35,35,46,35,35,35,35,35,46,35,35,46,46,46,46
    .byte 46,46,46,35,46,35,46,46,46,35,46,46,46,46,46,46
    .byte 46,35,46,46,46,46,46,46,46,35,46,46,46,35,35,46
    .byte 35,35,35,35,35,46,35,46,35,35,35,35,35,35,35,46
    .byte 35,35,35,35,35,46,35,35,35,35,35,46,46,46,35,35
    .byte 35,35,46,46,46,46,46,46,46,35,46,35,46,46,46,46
    .byte 46,46,71,35,46,46,46,46,46,46,72,46,46,35,46,46
    .byte 46,35,46,35,35,46,35,35,35,35,35,35,35,46,35,46
    .byte 35,35,35,46,35,35,35,46,35,35,35,35,35,35,35,46
    .byte 35,35,46,35,35,46,35,35,46,46,46,35,46,46,46,46
    .byte 46,35,77,46,46,46,46,35,46,46,46,35,46,46,46,46
    .byte 46,35,46,35,46,46,46,46,46,35,35,35,35,46,35,46
    .byte 35,46,35,46,35,35,35,46,35,46,35,46,35,35,35,46
    .byte 35,35,35,46,35,46,35,35,35,46,35,46,35,35,46,35
    .byte 46,46,46,35,46,35,46,46,46,46,46,35,46,46,46,46
    .byte 46,77,46,46,46,35,46,35,46,35,46,46,46,35,46,35
    .byte 35,46,35,35,35,35,35,46,35,35,35,46,35,46,35,35
    .byte 35,35,35,35,35,46,35,35,35,46,35,46,35,46,35,35
    .byte 35,46,35,35,46,46,46,46,46,35,46,46,46,35,46,35
    .byte 46,46,46,46,46,46,71,46,46,35,46,46,46,35,46,35
    .byte 46,35,46,46,46,35,35,46,35,35,35,35,35,35,35,46
    .byte 35,35,35,35,35,46,35,46,35,35,35,35,35,46,35,35
    .byte 35,46,35,46,35,35,35,35,35,35,46,46,46,35,46,46
    .byte 46,35,46,46,46,77,46,46,77,35,46,46,46,35,77,46
    .byte 46,35,46,46,71,35,46,46,46,46,46,35,35,46,35,46
    .byte 35,46,35,46,35,35,35,35,35,35,35,46,35,35,35,35
    .byte 35,46,35,35,35,46,35,35,35,35,35,35,35,46,35,35
    .byte 46,35,46,46,46,35,46,46,46,72,46,46,46,46,46,46
    .byte 46,46,46,71,46,35,46,46,46,46,46,46,46,46,46,46
    .byte 46,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,0
init_7:
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,46,35,46,35,46,46,46,46,46,46,46,46
    .byte 46,46,46,46,46,77,46,46,46,35,46,46,46,46,46,35
    .byte 46,46,71,46,46,35,35,46,35,46,35,46,35,35,35,35
    .byte 35,35,35,46,35,35,35,35,35,46,35,35,35,46,35,46
    .byte 35,46,35,46,35,35,35,46,35,35,46,35,77,72,46,46
    .byte 46,46,46,46,46,35,46,46,46,46,46,35,46,35,46,46
    .byte 46,35,46,35,46,35,46,46,46,46,46,35,35,46,35,35
    .byte 35,35,35,46,35,35,35,35,35,35,35,35,35,46,35,35
    .byte 35,46,35,35,35,46,35,46,35,35,35,46,77,46,35,35
    .byte 46,46,46,46,46,35,46,35,46,46,46,46,46,46,46,35
    .byte 46,46,46,46,46,35,46,46,46,35,46,46,46,46,46,35
    .byte 46,35,35,35,46,35,35,46,35,35,35,46,35,35,35,35
    .byte 35,46,35,35,35,35,35,46,35,46,35,35,35,35,35,46
    .byte 35,35,35,46,35,35,46,46,46,35,46,46,46,46,46,35
    .byte 46,46,46,35,46,46,46,46,46,35,46,71,46,35,46,46
    .byte 46,46,46,46,46,35,46,35,35,46,35,46,35,46,35,35
    .byte 35,35,35,46,35,46,35,35,35,35,35,46,35,35,35,46
    .byte 35,35,35,46,35,35,35,35,35,46,35,35,46,35,46,46
    .byte 46,46,46,46,46,35,46,35,46,46,46,46,46,35,46,46
    .byte 46,46,46,46,46,35,46,35,46,46,46,46,46,35,35,46
    .byte 35,35,35,46,35,35,35,35,35,46,35,35,35,46,35,35
    .byte 35,35,35,46,35,35,35,46,35,46,35,46,35,35,35,35
    .byte 35,35,46,46,46,35,46,46,46,46,46,46,46,35,46,46
    .byte 46,35,46,46,46,46,71,35,46,46,46,35,46,71,46,35
    .byte 46,46,69,35,35,46,35,46,35,35,35,46,35,35,35,35
    .byte 35,46,35,46,35,46,35,35,35,35,35,46,35,35,35,46
    .byte 35,46,35,46,35,46,35,35,46,35,46,46,46,35,46,46
    .byte 46,35,46,46,46,35,46,46,46,35,46,46,46,46,46,35
    .byte 46,46,46,35,46,46,46,46,46,35,35,46,35,35,35,46
    .byte 35,35,35,46,35,46,35,35,35,72,35,46,35,46,35,35
    .byte 35,35,35,46,35,46,35,35,35,35,35,46,35,35,46,46
    .byte 46,46,46,35,46,46,46,35,46,35,46,35,46,46,46,35
    .byte 46,46,46,46,46,46,46,35,46,35,46,46,46,35,46,35
    .byte 35,35,35,46,35,46,35,46,35,35,35,46,35,46,35,46
    .byte 35,46,35,35,35,46,35,35,35,35,35,46,35,46,35,77
    .byte 35,46,35,35,46,35,46,35,46,35,46,46,46,35,46,35
    .byte 46,46,46,35,46,46,46,35,77,46,46,46,46,46,46,46
    .byte 46,35,46,35,46,35,35,46,35,46,35,46,35,46,35,46
    .byte 35,46,35,46,35,35,35,35,35,46,35,35,35,35,35,35
    .byte 35,35,35,35,35,46,46,72,35,35,46,35,46,35,46,35
    .byte 77,35,46,35,46,35,46,35,71,46,46,46,46,46,46,46
    .byte 46,46,46,46,46,35,46,46,46,35,46,35,35,46,35,46
    .byte 35,46,46,46,35,46,35,46,35,35,35,46,35,46,35,35
    .byte 35,35,35,35,35,35,35,77,35,46,35,35,35,46,35,35
    .byte 46,46,46,46,46,46,46,46,46,35,46,46,75,46,46,35
    .byte 46,46,46,46,46,46,46,46,46,46,46,46,46,35,46,46
    .byte 46,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
    .byte 35,35,35,35,35,0
init_8:
    .byte 0,0,9,0,0,6,0,0,4,0,128,2,0,128,1,0
    .byte 192,0
init_9:
    .byte 0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131
    .byte 112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,150
    .byte 0,30,159,0,148,168,0,154,178,0,57,189,0,122,200,0
    .byte 101,212,0,7,225,0,104,238,0,149,252,0,154,11,1,132
    .byte 27,1,96,44,1,60,62,1,40,81,1,53,101,1,114,122
    .byte 1,243,144,1,203,168,1,13,194,1,208,220,1,42,249,1
    .byte 52,23,2,8,55,2,191,88,2,120,124,2,81,162,2,106
    .byte 202,2,229,244,2,231,33,3,150,81,3,26,132,3,160,185
    .byte 3,85,242,3,105,46,4,15,110,4,126,177,4,240,248,4
    .byte 161,68,5,211,148,5
init_10:
    .byte 34,0,37,39,41,39,37,34,30,0,34,35,37,35,34,30
    .byte 34,37,42,0,41,37,34,0,32,34,37,41,39,37,32,0
    .byte 39,41,42,46,44,42,41,39,35,39,44,0,42,39,35,0
    .byte 34,38,41,46,44,41,38,34,39,0,34,30,27,0,0,0
    .byte 3,0,15,0,3,0,15,0,0,0,11,0,0,0,11,0
    .byte 6,0,18,0,6,0,18,0,1,0,13,0,1,0,13,0
    .byte 3,0,15,0,3,0,15,0,8,0,20,0,8,0,20,0
    .byte 0,0,10,0,0,0,10,0,3,0,15,0,3,0,15,0
    .byte 15,18,22,18,15,18,22,18,11,15,18,15,11,15,18,15
    .byte 18,22,25,22,18,22,25,22,13,17,20,17,13,17,20,17
    .byte 15,18,22,18,15,18,22,18,20,23,27,23,20,23,27,23
    .byte 10,14,17,14,10,14,17,14,15,18,22,18,15,18,22,18
    .byte 18,0,0,0,22,0,0,0,15,0,0,0,18,0,0,0
    .byte 22,0,0,0,25,0,0,0,17,0,0,0,20,0,0,0
    .byte 18,0,0,0,22,0,0,0,23,0,0,0,27,0,0,0
    .byte 14,0,0,0,17,0,0,0,18,0,0,0,22,0,0,0
    .byte 22,0,0,0,27,0,0,0,18,0,0,0,23,0,0,0
    .byte 25,0,0,0,30,0,0,0,20,0,0,0,25,0,0,0
    .byte 22,0,0,0,27,0,0,0,27,0,0,0,32,0,0,0
    .byte 17,0,0,0,22,0,0,0,22,0,0,0,27,0,0,0
init_11:
    .byte 34,38,41,46,41,46,48,46,46,0,0,0,22,22,29,34
    .byte 29,34,36,34,34,0,0,0,15,0,22,0,17,0,22,0
    .byte 15,0,0,0,26,29,34,38,34,38,41,38,38,0,0,0
