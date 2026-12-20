"""Generate original tile/sprite data for the Starport VDP assembly example."""
from PIL import Image,ImageDraw,ImageFont
from pathlib import Path
import math,random
r=random.Random(8)
# Palette 0: a 12-bit dusk/space palette; values are indices in this picture.
pal=[0x112,0x224,0x336,0x547,0x758,0xA79,0xDAB,0xFDC,0x234,0x357,0x489,0x6CB,0x9FE,0xE87,0xFC5,0xFFF]
im=Image.new("P",(320,240),0)
d=ImageDraw.Draw(im)
# layered sky bands, fixed star field
for y,col in [(24,0),(60,1),(100,2),(132,3),(164,4)]:
 d.rectangle((0,y,319,y+39),fill=col)
for i in range(75):
 x=r.randrange(8,312);y=r.randrange(28,139)
 d.point((x,y),fill=r.choice([5,6,7,12]))
 if i%13==0:
  d.line((x-1,y,x+1,y),fill=7);d.line((x,y-1,x,y+1),fill=7)
# ringed world, small pixel blocks for shadow and bands
d.ellipse((227,38,289,100),fill=5)
d.ellipse((228,39,285,94),fill=6)
d.ellipse((232,43,278,86),fill=7)
d.polygon([(229,71),(242,76),(270,77),(288,72),(287,80),(267,86),(241,85),(230,80)],fill=5)
d.line((211,85,236,96,274,90,305,65),fill=14,width=2)
d.line((214,87,238,98,277,92,306,67),fill=6)
# distant angular ridges
d.polygon([(0,157),(28,125),(48,145),(79,112),(107,144),(140,124),(173,153),(217,121),(240,147),(272,119),(319,154),(319,206),(0,206)],fill=3)
d.polygon([(0,175),(41,151),(92,170),(132,139),(171,171),(205,147),(245,172),(281,139),(319,166),(319,217),(0,217)],fill=8)
d.polygon([(0,191),(43,183),(82,194),(125,174),(161,193),(210,178),(260,191),(290,174),(319,190),(319,239),(0,239)],fill=9)
# deck and panels
d.rectangle((0,197,319,239),fill=8)
d.rectangle((0,208,319,239),fill=1)
d.line((0,197,319,197),fill=11,width=2)
for x in range(0,320,24):
 d.line((x,209,x-12,239),fill=2)
 d.line((x,201,x+8,201),fill=14)
# landing pad and station silhouette
d.rectangle((90,189,222,204),fill=2);d.rectangle((90,189,222,191),fill=12)
for x in (94,104,210,220):d.rectangle((x,194,x+3,197),fill=14)
d.rectangle((16,152,55,196),fill=1);d.rectangle((20,157,49,188),fill=2)
d.rectangle((24,160,29,170),fill=11);d.rectangle((35,160,40,170),fill=11)
d.rectangle((8,174,16,197),fill=2)
d.rectangle((55,178,70,197),fill=3);d.line((34,152,34,132),fill=10)
d.rectangle((32,130,36,134),fill=14)
# UI strips, original text drawn in a hard-edged bitmap font
font=ImageFont.load_default()
def txt(x,y,s,c,scale=1):
 mask=Image.new("1",(len(s)*8+6,12),0);ImageDraw.Draw(mask).text((0,-1),s,font=font,fill=1)
 if scale!=1:mask=mask.resize((mask.width*scale,mask.height*scale),Image.Resampling.NEAREST)
 im.paste(c,(x,y),mask)
d.rectangle((0,0,319,23),fill=0);d.line((0,23,319,23),fill=10)
txt(9,4,"AHN-8  //  STARPORT",12,2)
txt(240,7,"SECTOR  08",6)
d.rectangle((0,218,319,239),fill=0);d.line((0,218,319,218),fill=10)
txt(10,223,"LANDING ZONE 01",7);txt(126,223,"TILE / SPRITE",11);txt(242,223,"SYSTEM OK",14)
# Deduplicate tile patterns in 4bpp native nibble encoding.
def packed(picture,x,y):
 return bytes((picture.getpixel((x+i,y+j))<<4)|picture.getpixel((x+i+1,y+j)) for j in range(8) for i in range(0,8,2))
zero=bytes(32);tiles=[zero];lookup={zero:0};mapping=[]
for y in range(0,240,8):
 for x in range(0,320,8):
  tile=packed(im,x,y)
  if tile not in lookup:lookup[tile]=len(tiles);tiles.append(tile)
  mapping.append(lookup[tile])
assert len(tiles)<=508,len(tiles)
# Four contiguous aligned patterns for a 16x16 ship.
while len(tiles)%4:tiles.append(zero)
ship_index=len(tiles)
ship=Image.new("P",(16,16),0);sd=ImageDraw.Draw(ship)
sd.polygon([(7,0),(9,2),(11,6),(15,11),(14,13),(10,12),(9,15),(6,15),(5,12),(1,13),(0,11),(4,6),(6,2)],fill=12)
sd.polygon([(7,1),(8,1),(10,7),(9,11),(6,11),(5,7)],fill=15)
sd.rectangle((7,4,8,7),fill=10)
sd.point((2,11),fill=14);sd.point((13,11),fill=14);sd.rectangle((6,12,9,13),fill=13)
sd.point((7,14),fill=14);sd.point((8,14),fill=7)
for y in (0,8):
 for x in (0,8):tiles.append(packed(ship,x,y))
def array(name,values):
 return name+":\n"+''.join("    .byte "+", ".join(f"0x{v:02X}" for v in values[i:i+16])+"\n" for i in range(0,len(values),16))
palette=[v for w in pal+pal for v in (w&255,w>>8)]
map_bytes=[v for w in mapping for v in (w&255,w>>8)]
sprite_bytes=[v for x in (152,120,184) for v in (x,0,165,0,ship_index&255,(ship_index>>8)|2|128,3,0)]
data=array("palette_data",palette)+array("tile_data",b''.join(tiles))+array("map_data",map_bytes)+array("sprite_data",sprite_bytes)
code=f""" ; AHN-8 Starport — original tile graphics and 16x16 sprites.
; Select Computer mode, open Video, and Run at Full speed.
.equ CTRL, 0xF100
.equ STATUS, 0xF101
.equ ADDRL, 0xF104
.equ ADDRH, 0xF105
.equ DATA, 0xF106
.equ PALLO, 0xF110
.equ PALHI, 0xF111
.equ PALDATA, 0xF112
.org 0
.word start
.org 0x1000
start:
    LDI R6,0
    ST [CTRL],R6
    ST [PALLO],R6
    ST [PALHI],R6
    LDI16 RP0,palette_data
    LDI16 RP1,{len(palette)}
palette_loop:
    LDX R6,[RP0]
    ST [PALDATA],R6
    INC16 RP0
    DEC16 RP1
    BNE palette_loop

    LDI R6,0
    ST [ADDRL],R6
    LDI R6,0x96
    ST [ADDRH],R6
    LDI16 RP0,tile_data
    LDI16 RP1,{len(tiles)*32}
    CALL upload

    LDI16 RP0,map_data
    LDI16 RP2,0xD600
    LDI R7,30
map_row:
    ST [ADDRL],R4
    ST [ADDRH],R5
    LDI16 RP1,80
    CALL upload
    LDI16 RP1,128
    ADD16 RP2,RP1
    DEC R7
    BNE map_row

    LDI R6,0
    ST [ADDRL],R6
    LDI R6,0xF6
    ST [ADDRH],R6
    LDI16 RP0,sprite_data
    LDI16 RP1,{len(sprite_bytes)}
    CALL upload
    LDI R6,5
    ST [CTRL],R6
    CALL vblank
    CALL vblank
    LDI16 RP0,42
    HALT

; Upload RP1 bytes from ROM pointer RP0 into VRAM.
upload:
    LDX R6,[RP0]
    ST [DATA],R6
    INC16 RP0
    DEC16 RP1
    BNE upload
    RET

vblank:
    LD R6,[STATUS]
    ANDI R6,1
    BNE vblank
next_blank:
    LD R6,[STATUS]
    ANDI R6,1
    BEQ next_blank
    RET

; Original native tile, palette, tile-map and sprite assets.
"""
Path(__file__).resolve().parents[1].joinpath("examples/starport-video.asm").write_text(code+data)
print(f"Tiles {len(tiles)}, sprite base {ship_index}, source {len(code+data)} bytes")
