; F.0.3 PSRAM diagnostic: verify warm retention before rerunning tests.
.org 0
.word 0x0010
.org 0x0004
.word sd_isr
.org 0x0010
    JMP sd_probe
    LD R1,[0xF000]
    LDI R2,0
    CMP R1,R2
    BEQ reset_bank_ok
    JMP fail
reset_bank_ok:
    LD R1,[0xF001]
    CMP R1,R2
    BEQ reset_overlay_ok
    JMP fail
reset_overlay_ok:
    LD R1,[0x8007]
    CMP R1,R2
    BNE reset_not_cold
    JMP cold_boot
reset_not_cold:
    LDI R2,0xC3
    CMP R1,R2
    BEQ warm_boot
    JMP fail
warm_boot:
    ; VDP pointers reset, backing memories retained across warm reset.
    LD R1,[0xF104]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_1
    JMP fail
vdp_ok_1:
    LD R1,[0xF105]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_2
    JMP fail
vdp_ok_2:
    LD R1,[0xF107]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_3
    JMP fail
vdp_ok_3:
    LD R1,[0xF110]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_4
    JMP fail
vdp_ok_4:
    LD R1,[0xF111]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_5
    JMP fail
vdp_ok_5:
    LD R1,[0xF100]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_6
    JMP fail
vdp_ok_6:
    LD R1,[0xF103]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_7
    JMP fail
vdp_ok_7:
    LD R1,[0xF10E]
    LDI R2,0xFF
    CMP R1,R2
    BEQ vdp_ok_8
    JMP fail
vdp_ok_8:
    LDI R0,0xFF
    ST [0xF104],R0
    LDI R0,0xFF
    ST [0xF105],R0
    LD R1,[0xF106]
    LDI R2,0xA6
    CMP R1,R2
    BEQ vdp_ok_9
    JMP fail
vdp_ok_9:
    LD R1,[0xF106]
    LDI R2,0x3D
    CMP R1,R2
    BEQ vdp_ok_10
    JMP fail
vdp_ok_10:
    LD R1,[0xF104]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_11
    JMP fail
vdp_ok_11:
    LD R1,[0xF105]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_12
    JMP fail
vdp_ok_12:
    LDI R0,0xFF
    ST [0xF110],R0
    LDI R0,0x01
    ST [0xF111],R0
    LD R1,[0xF112]
    LDI R2,0x0B
    CMP R1,R2
    BEQ vdp_ok_13
    JMP fail
vdp_ok_13:
    LD R1,[0xF112]
    LDI R2,0xC7
    CMP R1,R2
    BEQ vdp_ok_14
    JMP fail
vdp_ok_14:
    LD R1,[0x8000]
    LDI R2,0x12
    CMP R1,R2
    BEQ warm_fixed_ok
    JMP fail
warm_fixed_ok:
    LDI R0,1
    ST [0xF001],R0
    LD R1,[0x1000]
    LDI R2,0x11
    CMP R1,R2
    BEQ warm_program_ok
    JMP fail
warm_program_ok:
    LD R1,[0x7FFF]
    LDI R2,0x43
    CMP R1,R2
    BEQ warm_upper_ok
    JMP fail
warm_upper_ok:
    LDI R0,0x7F
    ST [0xF000],R0
    LD R1,[0xEFFF]
    LDI R2,0xDA
    CMP R1,R2
    BEQ warm_bank_ok
    JMP fail
warm_bank_ok:
    LDI R0,0
    ST [0xF000],R0
    ST [0xF001],R0
    JMP start_tests
cold_boot:
    ; Cold clear of both VDP backing stores.
    LD R1,[0xF106]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_15
    JMP fail
vdp_ok_15:
    LD R1,[0xF104]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_16
    JMP fail
vdp_ok_16:
    LD R1,[0xF112]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_17
    JMP fail
vdp_ok_17:
    LD R1,[0xF110]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_18
    JMP fail
vdp_ok_18:
    LDI R0,0xFF
    ST [0xF104],R0
    LDI R0,0xFF
    ST [0xF105],R0
    LD R1,[0xF106]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_19
    JMP fail
vdp_ok_19:
    LDI R0,0xFF
    ST [0xF110],R0
    LDI R0,0x01
    ST [0xF111],R0
    LD R1,[0xF112]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_20
    JMP fail
vdp_ok_20:
    ; zero checks only on cold boot
    LDI R0,1
    ST [0xF001],R0
    LD R1,[0x1000]
    LDI R2,0
    CMP R1,R2
    BEQ cold_program_ok
    JMP fail
cold_program_ok:
    LD R1,[0xE000]
    CMP R1,R2
    BEQ cold_bank_ok
    JMP fail
cold_bank_ok:
    ST [0xF001],R2
start_tests:
    LD R1,[0x0000]
    LDI R2,0x10
    CMP R1,R2
    BEQ ok1
    JMP fail
ok1:
    LDI R0,0xA7
    ST [0x0000],R0
    LD R1,[0x0000]
    LDI R2,0x10
    CMP R1,R2
    BEQ ok2
    JMP fail
ok2:
    LD R1,[0x1000]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok3
    JMP fail
ok3:
    LDI R0,0xAB
    ST [0x1000],R0
    LD R1,[0x1000]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok4
    JMP fail
ok4:
    LD R1,[0xF002]
    LDI R2,0x80
    CMP R1,R2
    BEQ ok5
    JMP fail
ok5:
    LD R1,[0xF003]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok6
    JMP fail
ok6:
    LDI R0,0x00
    ST [0xF002],R0
    LD R1,[0xF002]
    LDI R2,0x80
    CMP R1,R2
    BEQ ok7
    JMP fail
ok7:
    LDI R0,0xFF
    ST [0xF001],R0
    LD R1,[0xF001]
    LDI R2,0x01
    CMP R1,R2
    BEQ ok8
    JMP fail
ok8:
    LDI R0,0x11
    ST [0x1000],R0
    LD R1,[0x1000]
    LDI R2,0x11
    CMP R1,R2
    BEQ ok10
    JMP fail
ok10:
    LDI R0,0x00
    ST [0x1001],R0
    LD R1,[0x1001]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok11
    JMP fail
ok11:
    LDI R0,0x55
    ST [0x1002],R0
    LD R1,[0x1002]
    LDI R2,0x55
    CMP R1,R2
    BEQ ok12
    JMP fail
ok12:
    LDI R0,0x04
    ST [0x1003],R0
    LD R1,[0x1003]
    LDI R2,0x04
    CMP R1,R2
    BEQ ok13
    JMP fail
ok13:
    LDI R0,0x21
    ST [0x1FFF],R0
    LD R1,[0x1FFF]
    LDI R2,0x21
    CMP R1,R2
    BEQ ok14
    JMP fail
ok14:
    LDI R0,0x32
    ST [0x2000],R0
    LD R1,[0x2000]
    LDI R2,0x32
    CMP R1,R2
    BEQ ok15
    JMP fail
ok15:
    LDI R0,0x43
    ST [0x7FFF],R0
    LD R1,[0x7FFF]
    LDI R2,0x43
    CMP R1,R2
    BEQ ok16
    JMP fail
ok16:
    CALL 0x1000
    LDI R2,0x55
    CMP R0,R2
    BEQ ok17
    JMP fail
ok17:
    LDI R0,0x80
    ST [0xF001],R0
    LD R1,[0xF001]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok18
    JMP fail
ok18:
    LD R1,[0x1000]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok19
    JMP fail
ok19:
    LDI R0,0x01
    ST [0xF001],R0
    LD R1,[0x1000]
    LDI R2,0x11
    CMP R1,R2
    BEQ ok20
    JMP fail
ok20:
    LD R1,[0x7FFF]
    LDI R2,0x43
    CMP R1,R2
    BEQ ok21
    JMP fail
ok21:
    LDI R0,0x12
    ST [0x8000],R0
    LDI R0,0x34
    ST [0xDFFF],R0
    LD R1,[0x8000]
    LDI R2,0x12
    CMP R1,R2
    BEQ ok22
    JMP fail
ok22:
    LD R1,[0xDFFF]
    LDI R2,0x34
    CMP R1,R2
    BEQ ok23
    JMP fail
ok23:
    LDI R0,0x00
    ST [0xF000],R0
    LD R1,[0xF000]
    LDI R2,0x00
    CMP R1,R2
    BEQ ok24
    JMP fail
ok24:
    LDI R0,0x5A
    ST [0xE000],R0
    LDI R0,0xA5
    ST [0xEFFF],R0
    LDI R0,0x01
    ST [0xF000],R0
    LD R1,[0xF000]
    LDI R2,0x01
    CMP R1,R2
    BEQ ok26
    JMP fail
ok26:
    LDI R0,0x5B
    ST [0xE000],R0
    LDI R0,0xA4
    ST [0xEFFF],R0
    LDI R0,0x7F
    ST [0xF000],R0
    LD R1,[0xF000]
    LDI R2,0x7F
    CMP R1,R2
    BEQ ok28
    JMP fail
ok28:
    LDI R0,0x25
    ST [0xE000],R0
    LDI R0,0xDA
    ST [0xEFFF],R0
    LDI R0,0x7F
    ST [0xF000],R0
    LD R1,[0xE000]
    LDI R2,0x25
    CMP R1,R2
    BEQ ok30
    JMP fail
ok30:
    LD R1,[0xEFFF]
    LDI R2,0xDA
    CMP R1,R2
    BEQ ok31
    JMP fail
ok31:
    LDI R0,0x01
    ST [0xF000],R0
    LD R1,[0xE000]
    LDI R2,0x5B
    CMP R1,R2
    BEQ ok32
    JMP fail
ok32:
    LD R1,[0xEFFF]
    LDI R2,0xA4
    CMP R1,R2
    BEQ ok33
    JMP fail
ok33:
    LDI R0,0x00
    ST [0xF000],R0
    LD R1,[0xE000]
    LDI R2,0x5A
    CMP R1,R2
    BEQ ok34
    JMP fail
ok34:
    LD R1,[0xEFFF]
    LDI R2,0xA5
    CMP R1,R2
    BEQ ok35
    JMP fail
ok35:
    LDI R0,0x80
    ST [0xF000],R0
    LD R1,[0xF000]
    LDI R2,0x80
    CMP R1,R2
    BEQ ok36
    JMP fail
ok36:
    LDI R0,0x66
    ST [0xE000],R0
    LD R1,[0xE000]
    LDI R2,0xFF
    CMP R1,R2
    BEQ ok37
    JMP fail
ok37:
    LDI R0,0xFF
    ST [0xF000],R0
    LD R1,[0xF000]
    LDI R2,0xFF
    CMP R1,R2
    BEQ ok38
    JMP fail
ok38:
    LDI R0,0x66
    ST [0xE000],R0
    LD R1,[0xE000]
    LDI R2,0xFF
    CMP R1,R2
    BEQ ok39
    JMP fail
ok39:
    LDI R0,0x00
    ST [0xF000],R0
    LD R1,[0xE000]
    LDI R2,0x5A
    CMP R1,R2
    BEQ ok40
    JMP fail
ok40:
    LDI R0,0x52
    ST [0xFF01],R0
    LD R1,[0xFF01]
    LDI R2,0xFF
    CMP R1,R2
    BEQ ok41
    JMP fail
ok41:
    ; Main VDP MMIO exercises, real memory requests and committed pointer side effects.
    LDI R0,0xFF
    ST [0xF100],R0
    LD R1,[0xF100]
    LDI R2,0x07
    CMP R1,R2
    BEQ vdp_ok_21
    JMP fail
vdp_ok_21:
    LDI R0,0xFF
    ST [0xF103],R0
    LD R1,[0xF103]
    LDI R2,0x07
    CMP R1,R2
    BEQ vdp_ok_22
    JMP fail
vdp_ok_22:
    LDI R0,0x00
    ST [0xF103],R0
    LDI R0,0x56
    ST [0xF108],R0
    LDI R0,0xFF
    ST [0xF109],R0
    LD R1,[0xF108]
    LDI R2,0x56
    CMP R1,R2
    BEQ vdp_ok_23
    JMP fail
vdp_ok_23:
    LD R1,[0xF109]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_24
    JMP fail
vdp_ok_24:
    LDI R0,0xAB
    ST [0xF10A],R0
    LDI R0,0xFE
    ST [0xF10B],R0
    LD R1,[0xF10A]
    LDI R2,0xAB
    CMP R1,R2
    BEQ vdp_ok_25
    JMP fail
vdp_ok_25:
    LD R1,[0xF10B]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_26
    JMP fail
vdp_ok_26:
    LDI R0,0xFA
    ST [0xF10C],R0
    LD R1,[0xF10C]
    LDI R2,0x0A
    CMP R1,R2
    BEQ vdp_ok_27
    JMP fail
vdp_ok_27:
    LDI R0,0x3F
    ST [0xF10E],R0
    LD R1,[0xF10E]
    LDI R2,0x3F
    CMP R1,R2
    BEQ vdp_ok_28
    JMP fail
vdp_ok_28:
    LDI R0,0xA5
    ST [0xF10F],R0
    LD R1,[0xF10F]
    LDI R2,0xFF
    CMP R1,R2
    BEQ vdp_ok_29
    JMP fail
vdp_ok_29:
    LDI R0,0x00
    ST [0xF1FF],R0
    LD R1,[0xF1FF]
    LDI R2,0xFF
    CMP R1,R2
    BEQ vdp_ok_30
    JMP fail
vdp_ok_30:
    LDI R0,0xFE
    ST [0xF107],R0
    LD R1,[0xF107]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_31
    JMP fail
vdp_ok_31:
    LDI R0,0xFE
    ST [0xF104],R0
    LDI R0,0xFF
    ST [0xF105],R0
    LDI R0,0x59
    ST [0xF106],R0
    LD R1,[0xF106]
    LDI R2,0x59
    CMP R1,R2
    BEQ vdp_ok_32
    JMP fail
vdp_ok_32:
    LD R1,[0xF104]
    LDI R2,0xFE
    CMP R1,R2
    BEQ vdp_ok_33
    JMP fail
vdp_ok_33:
    LD R1,[0xF105]
    LDI R2,0xFF
    CMP R1,R2
    BEQ vdp_ok_34
    JMP fail
vdp_ok_34:
    LDI R0,0x02
    ST [0xF107],R0
    LDI R0,0x59
    ST [0xF106],R0
    LD R1,[0xF104]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_35
    JMP fail
vdp_ok_35:
    LD R1,[0xF105]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_36
    JMP fail
vdp_ok_36:
    LDI R0,0x03
    ST [0xF107],R0
    LDI R0,0x3D
    ST [0xF106],R0
    LD R1,[0xF104]
    LDI R2,0x80
    CMP R1,R2
    BEQ vdp_ok_37
    JMP fail
vdp_ok_37:
    LD R1,[0xF105]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_38
    JMP fail
vdp_ok_38:
    LDI R0,0x04
    ST [0xF107],R0
    LD R1,[0xF106]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_39
    JMP fail
vdp_ok_39:
    LD R1,[0xF104]
    LDI R2,0x20
    CMP R1,R2
    BEQ vdp_ok_40
    JMP fail
vdp_ok_40:
    LD R1,[0xF105]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_41
    JMP fail
vdp_ok_41:
    LDI R0,0x01
    ST [0xF107],R0
    LDI R0,0xFF
    ST [0xF104],R0
    LDI R0,0xFF
    ST [0xF105],R0
    LDI R0,0xA6
    ST [0xF106],R0
    LD R1,[0xF104]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_42
    JMP fail
vdp_ok_42:
    LD R1,[0xF105]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_43
    JMP fail
vdp_ok_43:
    LDI R0,0x3D
    ST [0xF106],R0
    LD R1,[0xF104]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_44
    JMP fail
vdp_ok_44:
    LDI R0,0xFF
    ST [0xF104],R0
    LDI R0,0xFF
    ST [0xF105],R0
    LD R1,[0xF106]
    LDI R2,0xA6
    CMP R1,R2
    BEQ vdp_ok_45
    JMP fail
vdp_ok_45:
    LD R1,[0xF106]
    LDI R2,0x3D
    CMP R1,R2
    BEQ vdp_ok_46
    JMP fail
vdp_ok_46:
    LDI R0,0xFF
    ST [0xF110],R0
    LDI R0,0xFF
    ST [0xF111],R0
    LD R1,[0xF111]
    LDI R2,0x01
    CMP R1,R2
    BEQ vdp_ok_47
    JMP fail
vdp_ok_47:
    LDI R0,0xFB
    ST [0xF112],R0
    LD R1,[0xF110]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_48
    JMP fail
vdp_ok_48:
    LD R1,[0xF111]
    LDI R2,0x00
    CMP R1,R2
    BEQ vdp_ok_49
    JMP fail
vdp_ok_49:
    LDI R0,0xC7
    ST [0xF112],R0
    LDI R0,0xFF
    ST [0xF110],R0
    LDI R0,0x01
    ST [0xF111],R0
    LD R1,[0xF112]
    LDI R2,0x0B
    CMP R1,R2
    BEQ vdp_ok_50
    JMP fail
vdp_ok_50:
    LD R1,[0xF112]
    LDI R2,0xC7
    CMP R1,R2
    BEQ vdp_ok_51
    JMP fail
vdp_ok_51:
    LDI R0,0xC3
    ST [0x8007],R0
    ; Also populate bitmap for sprite+bitmap mode.
    LDI R0,0
    ST [0xF100],R0
    ST [0xF104],R0
    ST [0xF105],R0
    LDI R0,1
    ST [0xF107],R0
    LDI16 RP2,38400
    LDI R0,0x12
sprite_bitmap_fill:
    ST [0xF106],R0
    DEC16 RP2
    BNE sprite_bitmap_fill
    ; Original reset diagnostic requires byte 0000 = 3D.
    LDI R0,0
    ST [0xF104],R0
    ST [0xF105],R0
    LDI R0,0x3D
    ST [0xF106],R0
    LDI R0,0x80
    ST [0xF104],R0
    LDI R0,0
    ST [0xF105],R0
    ST [0xF106],R0
    ; Populate all palette entries, patterns and tile-map entries from the CPU.
    LDI R0,0
    ST [0xF100],R0
    ST [0xF110],R0
    ST [0xF111],R0
tile_palette_loop:
    ST [0xF112],R0
    ST [0xF112],R0
    INC R0
    BNE tile_palette_loop
    ; Preserve the two original warm-reset diagnostic palette bytes.
    LDI R0,0
    ST [0xF110],R0
    ST [0xF111],R0
    LDI R0,0xC7
    ST [0xF112],R0
    LDI R0,0xFF
    ST [0xF110],R0
    LDI R0,1
    ST [0xF111],R0
    LDI R0,0x0B
    ST [0xF112],R0
    ; 512 patterns x 32 bytes. Each pattern varies by tile, row and byte.
    LDI R0,0
    ST [0xF104],R0
    LDI R0,0x96
    ST [0xF105],R0
    LDI R0,1
    ST [0xF107],R0
    LDI R3,2
    LDI R1,0
tile_pattern_bank:
    LDI R2,0
tile_pattern:
    MOV R0,R1
    ADD R0,R2
    LDI R4,32
tile_pattern_byte:
    ST [0xF106],R0
    INC R0
    DEC R4
    BNE tile_pattern_byte
    INC R2
    BNE tile_pattern
    ADDI R1,0x55
    DEC R3
    BNE tile_pattern_bank
    ; Auto-increment now points at D600. Populate 64 x 64 unique local entries.
    LDI R0,0
    LDI R1,0
    LDI R3,64
tile_map_row:
    LDI R4,64
tile_map_entry:
    ST [0xF106],R0
    ST [0xF106],R1
    INC R0
    ADDI R1,0x23
    DEC R4
    BNE tile_map_entry
    DEC R3
    BNE tile_map_row
    ; Load all 64 sprite descriptors from diagnostic ROM through guest MMIO.
    LDI16 RP0,sprite_table
    LDI16 RP2,512
sprite_table_copy:
    LDX R2,[RP0]
    ST [0xF106],R2
    INC16 RP0
    DEC16 RP2
    BNE sprite_table_copy
    ; Scroll 509,507 (wrap on both axes within the displayed frame).
    LDI R0,0xFD
    ST [0xF108],R0
    LDI R0,0xFB
    ST [0xF10A],R0
    LDI R0,1
    ST [0xF109],R0
    ST [0xF10B],R0
    LDI R0,4
    ST [0xF103],R0
    LDI R0,5
    ST [0xF100],R0
sprite_overflow_poll:
    LD R0,[0xF102]
    ANDI R0,4
    BEQ sprite_overflow_poll
    LDI R0,4
    ST [0xF102],R0
    LD R0,[0xF102]
    ANDI R0,4
    BNE sprite_overflow_poll
    ; F05.1: quiet stereo two-voice chord with ADSR after all diagnostics.
    LDI R0,0x5A
    ST [0xF201],R0
    LDI R0,0x00
    ST [0xF202],R0
    LDI R0,0x60
    ST [0xF210],R0
    LDI R0,0x2C
    ST [0xF211],R0
    LDI R0,0x01
    ST [0xF212],R0
    LDI R0,0x00
    ST [0xF214],R0
    LDI R0,0x6E
    ST [0xF215],R0
    LDI R0,0x30
    ST [0xF216],R0
    LDI R0,0x20
    ST [0xF217],R0
    LDI R0,0x26
    ST [0xF218],R0
    LDI R0,0x02
    ST [0xF21A],R0
    LDI R0,0x06
    ST [0xF21B],R0
    LDI R0,0x64
    ST [0xF21C],R0
    LDI R0,0x0A
    ST [0xF21D],R0
    LDI R0,0x03
    ST [0xF21F],R0
    LDI R0,0x08
    ST [0xF220],R0
    LDI R0,0xC0
    ST [0xF221],R0
    LDI R0,0x0C
    ST [0xF222],R0
    LDI R0,0x03
    ST [0xF213],R0
    LDI R0,0x01
    ST [0xF202],R0
    LDI R0,0x8F
    ST [0xF210],R0
    LDI R0,0xC2
    ST [0xF211],R0
    LDI R0,0x01
    ST [0xF212],R0
    LDI R0,0x00
    ST [0xF214],R0
    LDI R0,0x6E
    ST [0xF215],R0
    LDI R0,0xD0
    ST [0xF216],R0
    LDI R0,0x20
    ST [0xF217],R0
    LDI R0,0x37
    ST [0xF218],R0
    LDI R0,0x02
    ST [0xF21A],R0
    LDI R0,0x06
    ST [0xF21B],R0
    LDI R0,0x64
    ST [0xF21C],R0
    LDI R0,0x0A
    ST [0xF21D],R0
    LDI R0,0x03
    ST [0xF21F],R0
    LDI R0,0x08
    ST [0xF220],R0
    LDI R0,0xC0
    ST [0xF221],R0
    LDI R0,0x0C
    ST [0xF222],R0
    LDI R0,0x03
    ST [0xF213],R0
    LDI R0,0x01
    ST [0xF200],R0
    LD R1,[0xF216]
    LDI R2,208
    CMP R1,R2
    BNE audio_fail
audio_gate_poll:
    LD R1,[0xF203]
    LDI R2,3
    CMP R1,R2
    BNE audio_gate_poll
    JMP audio_pass
audio_fail:
    JMP fail
audio_pass:
    JMP sd_check
    ST [0xFF00],R0
tile_cpu_traffic:
    LD R0,[0x8008]
    LDI R1,0xA7
    CMP R0,R1
    BEQ tile_scroll_zero
    LDI R1,0xB7
    CMP R0,R1
    BEQ sprite_bitmap_mode
    LD R0,[0x8001]
    INC R0
    ST [0x8002],R0
    JMP input_poll
tile_scroll_zero:
    LDI R0,0
    ST [0x8008],R0
    ST [0xF108],R0
    ST [0xF109],R0
    ST [0xF10A],R0
    ST [0xF10B],R0
    LDI R0,0x2B
    ST [0xFF00],R0
    JMP tile_cpu_traffic
sprite_bitmap_mode:
    LDI R0,0
    ST [0x8008],R0
    LDI R0,7
    ST [0xF100],R0
    LDI R0,0x2C
    ST [0xFF00],R0
    JMP tile_cpu_traffic
fail:
    LDI R0,0x15
    ST [0xFF00],R0
    HALT

sprite_table:
    .byte 0xF9,0xFF,0x20,0x00,0x03,0x06,0x03,0xA5,0x00,0x00,0x20,0x00,0x16,0x28,0x03,0xA5
    .byte 0x06,0x00,0x20,0x00,0x29,0x4A,0x03,0xA5,0x06,0x00,0x20,0x00,0x3C,0x6C,0x03,0xA5
    .byte 0x18,0x00,0x20,0x00,0x4F,0x8E,0x03,0xA5,0x20,0x00,0x20,0x00,0x62,0xB0,0x03,0xA5
    .byte 0x31,0x00,0x20,0x00,0x75,0xD2,0x03,0xA5,0x3C,0x00,0x20,0x00,0x88,0xF4,0x03,0xA5
    .byte 0x4E,0x00,0x20,0x00,0x9B,0x16,0x03,0xA5,0x64,0x00,0x20,0x00,0xAE,0x38,0x03,0xA5
    .byte 0x82,0x00,0x20,0x00,0xC1,0x5A,0x03,0xA5,0xA0,0x00,0x20,0x00,0xD4,0x7C,0x03,0xA5
    .byte 0xBE,0x00,0x20,0x00,0xE7,0x9E,0x03,0xA5,0xE0,0x00,0x20,0x00,0xFA,0xA0,0x03,0xA5
    .byte 0x20,0x01,0x20,0x00,0x0D,0xC3,0x03,0xA5,0x39,0x01,0x20,0x00,0x20,0xE5,0x03,0xA5
    .byte 0x90,0x01,0x20,0x00,0xFF,0x9F,0x03,0xA5,0x05,0x00,0xFB,0xFF,0xFF,0xE1,0x03,0xA5
    .byte 0x3E,0x01,0xEA,0x00,0x07,0x3E,0x03,0xA5,0x00,0x80,0x50,0x00,0x01,0x80,0x01,0xA5
    .byte 0xFF,0x7F,0x50,0x00,0x02,0x80,0x01,0xA5,0x14,0x00,0x00,0x80,0x03,0x80,0x03,0xA5
    .byte 0x14,0x00,0xFF,0x7F,0x04,0x80,0x03,0xA5,0x57,0x00,0x48,0x00,0xC9,0xEE,0x01,0xA5
    .byte 0x68,0x00,0x58,0x00,0xE8,0x10,0x03,0xA5,0x79,0x00,0x68,0x00,0x07,0x33,0x01,0xA5
    .byte 0x8A,0x00,0x48,0x00,0x26,0x55,0x03,0xA5,0x9B,0x00,0x58,0x00,0x45,0x77,0x00,0xA5
    .byte 0xAC,0x00,0x68,0x00,0x64,0x99,0x03,0xA5,0xBD,0x00,0x48,0x00,0x83,0xBB,0x01,0xA5
    .byte 0xCE,0x00,0x58,0x00,0xA2,0xDD,0x03,0xA5,0xDF,0x00,0x68,0x00,0xC1,0xFF,0x01,0xA5
    .byte 0xF0,0x00,0x48,0x00,0xE0,0x01,0x03,0xA5,0x01,0x01,0x58,0x00,0xFF,0x23,0x00,0xA5
    .byte 0x12,0x01,0x68,0x00,0x1E,0x44,0x03,0xA5,0x23,0x01,0x48,0x00,0x3D,0x66,0x01,0xA5
    .byte 0x04,0x00,0x58,0x00,0x5C,0x88,0x03,0xA5,0x15,0x00,0x68,0x00,0x7B,0xAA,0x01,0xA5
    .byte 0x26,0x00,0x48,0x00,0x9A,0xCC,0x03,0xA5,0x37,0x00,0x58,0x00,0xB9,0xEE,0x01,0xA5
    .byte 0x48,0x00,0x68,0x00,0xD8,0x10,0x03,0xA5,0x59,0x00,0x48,0x00,0xF7,0x32,0x01,0xA5
    .byte 0x6A,0x00,0x58,0x00,0x16,0x55,0x03,0xA5,0x7B,0x00,0x68,0x00,0x35,0x77,0x01,0xA5
    .byte 0x8C,0x00,0x48,0x00,0x54,0x99,0x03,0xA5,0x9D,0x00,0x58,0x00,0x73,0xBB,0x01,0xA5
    .byte 0xAE,0x00,0x68,0x00,0x92,0xDD,0x03,0xA5,0xBF,0x00,0x48,0x00,0xB1,0xFF,0x01,0xA5
    .byte 0xD0,0x00,0x80,0x00,0xD0,0x01,0x03,0xA5,0xE1,0x00,0x80,0x00,0xEF,0x23,0x03,0xA5
    .byte 0xF2,0x00,0x80,0x00,0x0E,0x44,0x03,0xA5,0x03,0x01,0x80,0x00,0x2D,0x66,0x03,0xA5
    .byte 0x14,0x01,0x80,0x00,0x4C,0x88,0x03,0xA5,0x25,0x01,0x80,0x00,0x6B,0xAA,0x03,0xA5
    .byte 0x06,0x00,0x80,0x00,0x8A,0xCC,0x03,0xA5,0x17,0x00,0x80,0x00,0xA9,0xEE,0x03,0xA5
    .byte 0x28,0x00,0x80,0x00,0xC8,0x10,0x03,0xA5,0x39,0x00,0x80,0x00,0xE7,0x32,0x03,0xA5
    .byte 0x4A,0x00,0x80,0x00,0x06,0x55,0x03,0xA5,0x5B,0x00,0x80,0x00,0x25,0x77,0x03,0xA5
    .byte 0x6C,0x00,0x80,0x00,0x44,0x99,0x03,0xA5,0x7D,0x00,0x80,0x00,0x63,0xBB,0x03,0xA5
    .byte 0x8E,0x00,0x80,0x00,0x82,0xDD,0x03,0xA5,0x9F,0x00,0x80,0x00,0xA1,0xFF,0x03,0xA5

; F07.4.0. Start INIT, then dispatch INIT and sector-zero IRQ6 after diagnostics.
sd_probe:
    SETSP 0xE000
    LDI R1,0x55
    ST [0xF600],R1
    LDI R1,0xA5
    ST [0xF6FF],R1
    LDI R1,0xAA
    ST [0xF700],R1
    LDI R1,0x5A
    ST [0xF7FF],R1
    LD R1,[0xF600]
    LDI R2,0x55
    CMP R1,R2
    BEQ sd_ok_F600
    JMP fail
sd_ok_F600:
    LD R1,[0xF6FF]
    LDI R2,0xA5
    CMP R1,R2
    BEQ sd_ok_F6FF
    JMP fail
sd_ok_F6FF:
    LD R1,[0xF700]
    LDI R2,0xAA
    CMP R1,R2
    BEQ sd_ok_F700
    JMP fail
sd_ok_F700:
    LD R1,[0xF7FF]
    LDI R2,0x5A
    CMP R1,R2
    BEQ sd_ok_F7FF
    JMP fail
sd_ok_F7FF:
    LDI R1,1
    ST [0xF500],R1
    JMP 0x0013
sd_check:
    DI
    LDI R3,0x00
    LDI R1,0x01
    ST [0xF502],R1
    LDI R1,0x40
    ST [0xF382],R1
    EI
sd_wait_init:
    LD R1,[0xF501]
    LDI R2,0x01
    CMP R1,R2
    BEQ sd_wait_init
    DI
    LDI R2,0x00
    CMP R3,R2
    BEQ sd_irq_error
    LDI R2,0x06
    CMP R3,R2
    BNE sd_no_card
    LDI R3,0x00
    LDI R1,0x02
    ST [0xF500],R1
    EI
sd_wait_read:
    LD R1,[0xF501]
    LDI R2,0x03
    CMP R1,R2
    BEQ sd_wait_read
    DI
    LDI R2,0x00
    CMP R3,R2
    BEQ sd_irq_error
    LDI R2,0x06
    CMP R3,R2
    BNE sd_read_error
    LD R1,[0xF7FE]
    LDI R2,0x55
    CMP R1,R2
    BNE sd_plain
    LD R1,[0xF7FF]
    LDI R2,0xAA
    CMP R1,R2
    BNE sd_plain
    LDI R0,0x3B
    JR sd_exit
sd_plain:
    LDI R0,0x3A
    JR sd_exit
sd_no_card:
    LDI R0,0x2A
    JR sd_exit
sd_read_error:
    LDI R0,0x1A
    JR sd_exit
sd_irq_error:
    LDI R0,0x0A
sd_exit:
    LDI R1,0x00
    ST [0xF382],R1
    ST [0xF502],R1
    JMP 0x09F8
sd_isr:
    LD R3,[0xF386]
    LDI R0,0x06
    CMP R3,R0
    BNE sd_wrong_source
    LD R3,[0xF501]
    LDI R0,0x0C
    ST [0xF501],R0
    RETI
sd_wrong_source:
    LDI R3,0x00
    ST [0xF382],R3
    RETI
input_poll:
    LD R1,[0xF402]
    LDI R2,0x00
    CMP R1,R2
    BEQ poll_pads
    LD R1,[0xF400]
    ST [0xFF00],R1
poll_pads:
    LD R1,[0xF414]
    LDI R2,0x01
    AND R1,R2
    LDI R2,0x00
    CMP R1,R2
    BEQ pad_done_0
    ST [0xF414],R1
    LD R1,[0xF410]
    LD R2,[0xF411]
    MOV R0,R1
    ANDI R0,0xC0
    OR R2,R0
    ROL R2
    ROL R2
    OR R1,R2
    ST [0xFF00],R1
pad_done_0:
    LD R1,[0xF414]
    LDI R2,0x02
    AND R1,R2
    LDI R2,0x00
    CMP R1,R2
    BEQ pad_done_1
    ST [0xF414],R1
    LD R1,[0xF412]
    LD R2,[0xF413]
    MOV R0,R1
    ANDI R0,0xC0
    OR R2,R0
    ROL R2
    ROL R2
    OR R1,R2
    ST [0xFF00],R1
pad_done_1:
    JMP tile_cpu_traffic
