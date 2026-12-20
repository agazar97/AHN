"""Generate all original 4bpp sprite/tile and 5x7 font assets for Aster Trail."""
from pathlib import Path
import math
root=Path(__file__).resolve().parents[1]
tiles=[]
def tile(rows): 
    assert len(rows)==8 and all(len(r)==8 for r in rows),rows
    tiles.append([int(r[i:i+2],16) for r in rows for i in range(0,8,2)])
tile(['00000000']*8)
tile(['00000000','00000000','00090000','00000000','00000000','00000000','00000000','00000000'])
tile(['00000000','00002000','00022200','00222220','02222222','22222222','22222222','22222222'])
tile(['77777777','66666666','55455545','54544554','44555445','45454454','55544544','44444444'])
tile(['44445444','45444454','44545444','54444545','44454444','45444454','44544445','44445444'])
tile(['bbbbbbbb','aaaaaaaa','a5a55a5a','55555555','00000000','00000000','00000000','00000000'])
tile(['33333333','33333333','33333333','33333323','33333333','33333333','32333333','33333333'])
tile(['00000000','00000000','00000000','00090000','00999000','00090000','00000000','00000000'])
# Original 16x16 teal-suited explorer, animated boots; 4 tiles per frame.
for walk in (False,True):
    art=['0000000000000000','00000bbbbbb00000','0000b888888b0000','000b88dddd88b000','000b8dd99d88b000','000b88dddd88b000','0000b888888b0000','00000bbbbbb00000','0000066666600000','00006b6666b60000','000b6b6666b6b000','000b06bbbb600b00','0000066666600000','00000bb00bb00000','0000bb0000bb0000' if walk else '00000bb00bb00000','000bb000000bb000' if walk else '0000bbb00bbb0000']
    for ty in (0,8):
        for tx in (0,8):tile([r[tx:tx+8] for r in art[ty:ty+8]])
tile(['00000000','00cccc00','0c4444c0','c4e44e4c','c444444c','0cccccc0','00c00c00','0c0000c0']) # drone
tile(['000e0000','00eee000','0ee9ee00','ee999ee0','0ee9ee00','00eee000','000e0000','00000000']) # crystal
tile(['000bb000','00b99b00','0b9999b0','bb9999bb','0b9999b0','00b99b00','000bb000','000aa000']) # beacon
tile(['00000000','00cc0cc0','0ccccccc','0ccccccc','00ccccc0','000ccc00','0000c000','00000000'])
while len(tiles)<32:tile(['00000000']*8)
font={
'A':[14,17,17,31,17,17,17],'B':[30,17,17,30,17,17,30],'C':[14,17,16,16,16,17,14],'D':[30,17,17,17,17,17,30],
'E':[31,16,16,30,16,16,31],'F':[31,16,16,30,16,16,16],'G':[14,17,16,23,17,17,15],'H':[17,17,17,31,17,17,17],
'I':[14,4,4,4,4,4,14],'J':[7,2,2,2,18,18,12],'K':[17,18,20,24,20,18,17],'L':[16,16,16,16,16,16,31],
'M':[17,27,21,21,17,17,17],'N':[17,25,21,19,17,17,17],'O':[14,17,17,17,17,17,14],'P':[30,17,17,30,16,16,16],
'Q':[14,17,17,17,21,18,13],'R':[30,17,17,30,20,18,17],'S':[15,16,16,14,1,1,30],'T':[31,4,4,4,4,4,4],
'U':[17,17,17,17,17,17,14],'V':[17,17,17,17,17,10,4],'W':[17,17,17,21,21,27,17],'X':[17,17,10,4,10,17,17],
'Y':[17,17,10,4,4,4,4],'Z':[31,1,2,4,8,16,31],
'0':[14,17,19,21,25,17,14],'1':[4,12,4,4,4,4,14],'2':[14,17,1,2,4,8,31],'3':[30,1,1,14,1,1,30],
'4':[2,6,10,18,31,2,2],'5':[31,16,16,30,1,1,30],'6':[14,16,16,30,17,17,14],'7':[31,1,2,4,8,8,8],
'8':[14,17,17,14,17,17,14],'9':[14,17,17,15,1,1,14]}
def array(name,data):
    return 'uint8_t '+name+'['+str(len(data))+']={\n'+',\n'.join('    '+','.join(str(v) for v in data[i:i+16]) for i in range(0,len(data),16))+'\n};\n'
flat=[b for row in tiles[:20] for b in row]
fonts=[n for ch in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789' for n in font[ch]]
# Stage palettes: shadow/surface, atmosphere, bright suit, crystals.
pal=[0x123,0x235,0x346,0x457,0x434,0x655,0x986,0xdc8,0x4ab,0xffd,0x486,0x8fe,0xd66,0xdef,0xfe5,0xfff,
     0x213,0x324,0x536,0x747,0x434,0x745,0xa76,0xfba,0x4ab,0xffd,0x486,0x8fe,0xd66,0xdef,0xfe5,0xfff,
     0x124,0x235,0x358,0x58a,0x345,0x567,0x79a,0xcef,0x4ab,0xffd,0x486,0x8fe,0xd66,0xdef,0xfe5,0xfff]
palette=[b for v in pal for b in [v&255,v>>8]]
melody=[72,76,79,76,74,77,81,77,76,79,83,79,74,77,81,71,72,76,84,79,74,77,81,77,76,79,83,76,71,74,79,0]
bass=[48,48,50,50,52,52,55,55,48,48,50,50,52,52,55,55]
notes=[0]+[round(440*2**((m-69)/12)*2**24/48000) for m in sorted(set(melody+bass+[67,84,60,55,48])-{0})]
pitches=sorted(set(melody+bass+[67,84,60,55,48])-{0})
def idx(m):return 0 if not m else pitches.index(m)+1
note_data=[b for n in notes for b in [n&255,(n>>8)&255,n>>16]]
header='// ASTER TRAIL — original AHN-8 platform game. Generated artwork and music tables.\n#include <stdint.h>\n'
header+=array('art',flat)+array('font_rows',fonts)+array('palettes',palette)+array('notes',note_data)+array('melody',[idx(m) for m in melody])+array('bass',[idx(m) for m in bass])
header+=f'#define JUMP_NOTE {idx(67)}\n#define GEM_NOTE {idx(84)}\n#define HIT_NOTE {idx(48)}\n'
(root/'examples/aster-trail.c').write_text(header+(root/'tools/aster_trail_body.c').read_text())
