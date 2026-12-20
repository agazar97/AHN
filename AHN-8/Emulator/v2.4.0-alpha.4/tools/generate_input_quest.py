from pathlib import Path
lines=['''; INPUT QUEST — original two-player hardware-input demonstration.
; Move blue/amber pilots using Pad 1/2. Collect green diamonds to score.
; Arrow keys + Z/X/A/S/Q/W etc map to virtual Pad1 by default.
; Start+Select on either pad exits. Input inspector supports raw scan bytes.
; RAM 8000 last key byte, 8001 byte count, 8002/3 P1 x/y, 8004/5 P2 x/y,
; 8006/7 target x/y, 8008/9 scores (mod 10), 800A frame flag, 800B frames.
.equ VCTRL,0xF100
.equ VPEND,0xF102
.equ VENABLE,0xF103
.equ VL,0xF104
.equ VH,0xF105
.equ VD,0xF106
.equ KDATA,0xF400
.equ KSTATUS,0xF401
.equ KCTRL,0xF403
.equ PSTATUS,0xF414
.equ PCTRL,0xF415
.equ PICMASK,0xF382
.equ PRIORITY,0xF386
.org 0
.word start,nmi,irq
.org 0x1000
start:
    LDI R6,0
    ST [VCTRL],R6
    ST [0x8000],R6
    ST [0x8001],R6
    ST [0x8008],R6
    ST [0x8009],R6
    ST [0x800A],R6
    ST [0x800B],R6''']
def w(addr,value):
 lines.extend([f'    LDI R6,{value}',f'    ST [{addr}],R6'])
for a,v in [(0x8002,48),(0x8003,104),(0x8004,208),(0x8005,168),(0x8006,96),(0x8007,104)]:w(hex(a),v)
lines.append('''    LDI R6,0
    ST [0xF110],R6
    ST [0xF111],R6
    LDI16 RP0,palette
    LDI16 RP1,32
pal_loop:
    LDX R6,[RP0]
    ST [0xF112],R6
    INC16 RP0
    DEC16 RP1
    BNE pal_loop
    LDI R6,0
    ST [VL],R6
    LDI R6,0x96
    ST [VH],R6
    LDI16 RP0,patterns
    LDI16 RP1,patterns_end-patterns
    CALL upload
    LDI16 RP0,map
    LDI16 RP2,0xD600
    LDI R7,30
map_row:
    ST [VL],R4
    ST [VH],R5
    LDI16 RP1,80
    CALL upload
    LDI16 RP1,128
    ADD16 RP2,RP1
    DEC R7
    BNE map_row
    CALL sprites''')
# FM ping
for a,v in [(0xF200,1),(0xF201,180),(0xF202,0),(0xF210,0xBF),(0xF211,0x58),(0xF212,2),(0xF215,210),(0xF216,128),(0xF217,16),(0xF218,40),(0xF21A,1),(0xF21B,6),(0xF21C,0),(0xF21F,1),(0xF220,8),(0xF221,0),(0xF222,6),(0xF213,1),(0xF100,5),(0xF102,7),(0xF103,1),(0xF403,7),(0xF401,12),(0xF414,3),(0xF415,3),(0xF382,0x21)]:w(hex(a),v)
lines.append('''    EI
main_loop:
    HALT
    LD R0,[0x800A]
    TEST R0,R0
    BEQ main_loop
    LDI R0,0
    ST [0x800A],R0
    LD R0,[0x800B]
    INC R0
    ST [0x800B],R0
    CALL player1
    CALL player2
    CALL sprites
    CALL scores
    JR main_loop
exit:
    ADJSP 2
    DI
    LDI R0,0
    ST [PICMASK],R0
    ST [VENABLE],R0
    ST [PCTRL],R0
    ST [KCTRL],R0
    LDI16 RP0,0
    HALT
upload:
    LDX R6,[RP0]
    ST [VD],R6
    INC16 RP0
    DEC16 RP1
    BNE upload
    RET
nmi:
    RETI
irq:
    PUSH R0
    PUSH R1
dispatch:
    LD R0,[PRIORITY]
    LDI R1,0xFF
    CMP R0,R1
    BEQ irq_done
    TEST R0,R0
    BEQ frame_irq
    LDI R1,5
    CMP R0,R1
    BEQ input_irq
    JR irq_done
frame_irq:
    LDI R0,1
    ST [VPEND],R0
    ST [0x800A],R0
    JR dispatch
input_irq:
    LD R0,[KSTATUS]
    ANDI R0,1
    BEQ clear_input_events
    LD R0,[KDATA]
    ST [0x8000],R0
    LD R0,[0x8001]
    INC R0
    ST [0x8001],R0
    JR input_irq
clear_input_events:
    LDI R0,12
    ST [KSTATUS],R0
    LDI R0,3
    ST [PSTATUS],R0
    JR dispatch
irq_done:
    POP R1
    POP R0
    RETI''')
for p in (1,2):
 x=0x8002+(p-1)*2;y=x+1;pad=0xF410+(p-1)*2;score=0x8008+p-1
 tag=f'p{p}'
 lines.append(f'''player{p}:
    LD R0,[0x{pad:X}]
    LD R1,[0x{pad+1:X}]
    MOV R4,R0
    ANDI R4,12
    LDI R5,12
    CMP R4,R5
    BNE {tag}_start
    JMP exit
{tag}_start:
    LD R2,[0x{x:X}]
    LD R3,[0x{y:X}]''')
 for name,bit,reg,bound,op in [('left',64,'R2',16,'SUBI'),('right',128,'R2',232,'ADDI'),('up',16,'R3',32,'SUBI'),('down',32,'R3',216,'ADDI')]:
  lines.append(f'''    MOV R4,R0
    ANDI R4,{bit}
    BEQ {tag}_{name}_done
    LDI R5,{bound}
    CMP {reg},R5
    BEQ {tag}_{name}_done
    {op} {reg},4
{tag}_{name}_done:''')
 lines.append(f'''    ST [0x{x:X}],R2
    ST [0x{y:X}],R3
    LD R4,[0x8006]
    CMP R2,R4
    BNE {tag}_done
    LD R4,[0x8007]
    CMP R3,R4
    BNE {tag}_done
    LD R4,[0x{score:X}]
    INC R4
    LDI R5,10
    CMP R4,R5
    BNE {tag}_store
    LDI R4,0
{tag}_store:
    ST [0x{score:X}],R4
    LD R4,[0x8006]
    XORI R4,128
    ST [0x8006],R4
    LD R4,[0x8007]
    XORI R4,64
    ST [0x8007],R4
    LDI R4,2
    ST [0xF213],R4
{tag}_done:
    RET''')
lines.append('sprites:')
for i,(x,y,tile) in enumerate([(0x8002,0x8003,3),(0x8004,0x8005,4),(0x8006,0x8007,5)]):
 w('VL',i*8);w('VH',0xF6)
 for a in [x,y]:
  lines.extend([f'    LD R6,[0x{a:X}]','    ST [VD],R6']);w('VD',0)
 for v in [tile,128,1,0]:w('VD',v)
lines.append('    RET\nscores:')
# render scores in sidebar at x=35, y=8 and y=16
for i,y in enumerate([8,16]):
 addr=0xD600+2*(64*y+35)
 w('VL',addr&255);w('VH',addr>>8)
 lines.extend([f'    LD R6,[0x{0x8008+i:X}]','    ADDI R6,16','    ST [VD],R6']);w('VD',0)
lines.append('    RET')
# Data tiles: index 0 field, 1 boundary, 2 sidebar, 3/4 pilots, 5 gem, 6 star, 7 separator
palette=[(1,1,2),(2,3,5),(4,6,9),(1,9,15),(14,7,2),(4,15,7),(14,15,15),(9,12,15),(9,4,10),(5,7,9),(11,12,15),(10,15,4),(3,4,5),(8,9,10),(15,15,15),(1,2,3)]
def emit(data):return '\n'.join('    .byte '+','.join(f'0x{x:02X}' for x in data[i:i+16]) for i in range(0,len(data),16))
lines.append('palette:\n'+emit([x for r,g,b in palette for x in ((g<<4)|b,r)]))
def tile(rows):return [int(rows[y][x],16)*16+int(rows[y][x+1],16) for y in range(8) for x in range(0,8,2)]
tiles=[
['11111111','10000000','10000000','10000000','10000000','10000000','10000000','10000000'],
['22222222','21111112','21000012','21000012','21000012','21000012','21111112','22222222'],
['CCCCCCCC']*8,
['00033000','00366300','03366330','33333333','33333333','03333330','03300330','03000030'],
['00044000','00466400','04466440','44444444','44444444','04444440','04400440','04000040'],
['00055000','005B5500','055B5550','55BB5555','55BB5555','05555550','00555500','00055000'],
['10000000','00000000','00000000','00070000','00767000','00070000','00000000','00000000'],
['22222222']*8
]
tiles+= [['CCCCCCCC']*8 for _ in range(8)]
FONT={
'0':['01110','10001','10001','10001','10001','10001','01110'],'1':['00100','01100','00100','00100','00100','00100','01110'],'2':['01110','10001','00001','00010','00100','01000','11111'],'3':['11110','00001','00001','01110','00001','00001','11110'],'4':['00010','00110','01010','10010','11111','00010','00010'],'5':['11111','10000','10000','11110','00001','00001','11110'],'6':['01110','10000','10000','11110','10001','10001','01110'],'7':['11111','00001','00010','00100','01000','01000','01000'],'8':['01110','10001','10001','01110','10001','10001','01110'],'9':['01110','10001','10001','01111','00001','00001','01110'],
'A':['01110','10001','10001','11111','10001','10001','10001'],'C':['01111','10000','10000','10000','10000','10000','01111'],'E':['11111','10000','10000','11110','10000','10000','11111'],'I':['01110','00100','00100','00100','00100','00100','01110'],'N':['10001','11001','10101','10011','10001','10001','10001'],'O':['01110','10001','10001','10001','10001','10001','01110'],'P':['11110','10001','10001','11110','10000','10000','10000'],'Q':['01110','10001','10001','10001','10101','10010','01101'],'R':['11110','10001','10001','11110','10100','10010','10001'],'S':['01111','10000','10000','01110','00001','00001','11110'],'T':['11111','00100','00100','00100','00100','00100','00100'],'U':['10001','10001','10001','10001','10001','10001','01110'],'D':['11110','10001','10001','10001','10001','10001','11110'],'L':['10000','10000','10000','10000','10000','10000','11111'],'Y':['10001','10001','01010','00100','00100','00100','00100'],
}
FONT['M']=['10001','11011','10101','10101','10001','10001','10001']
codes={}
for ch in '0123456789'+'ACEINOPQRSTUDLYM':
 codes[ch]=len(tiles)
 tiles.append(['CCCCCCCC']+['C'+''.join('E' if t=='1' else 'C' for t in row)+'CC' for row in FONT[ch]])
lines.append('patterns:\n'+emit([v for rows in tiles for v in tile(rows)])+'\npatterns_end:')
m=[[2 if x>=31 else (1 if x in (0,30) or y in (0,29,3) else (6 if (x*29+y*17)%47==0 else 0)) for x in range(40)] for y in range(30)]
# header band right background; labels within 9-tile sidebar.
for y,st in [(2,'INPUT'),(3,'QUEST'),(6,'PAD 1'),(7,'SCORE'),(14,'PAD 2'),(15,'SCORE'),(21,'COLLECT'),(22,'DIAMOND')]:
 for j,ch in enumerate(st):
  if ch!=' ':m[y][32+j]=codes[ch]
m[8][35]=codes['0'];m[16][35]=codes['0'];m[6][38]=3;m[14][38]=4;m[23][35]=5
lines.append('map:\n'+emit([v for row in m for cell in row for v in [cell,0]]))
(Path(__file__).resolve().parents[1]/'examples'/'input-quest.asm').write_text('\n'.join(lines)+'\n')
