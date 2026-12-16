"""Generate native AHN-8 tile, palette, sprite, orbit and musical score data.
Requires Pillow for authoring only; the assembly file is self-contained."""
from PIL import Image,ImageDraw,ImageFont
from pathlib import Path
import math,random,struct
out=Path(__file__).parent
# 16 colors, in RGB444 (actual DAC color values).
palette=[0x001,0x112,0x123,0x235,0x347,0x46A,0x58C,0x8CF,0xDEF,0x5FF,0xC48,0xF7B,0xFBA,0xFC6,0x6DB,0x879]
rgb=[tuple(((c>>s)&15)*17 for s in (8,4,0)) for c in palette]
im=Image.new("P",(320,240),0)
im.putpalette([v for c in rgb for v in c]+[0]*720)
d=ImageDraw.Draw(im)
fontpath="/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"
def text(x,y,t,col=8,size=8):
    # Rasterize onto one-bit canvas: no anti-alias color-index leakage.
    f=ImageFont.truetype(fontpath,size)
    m=Image.new("1",(320,240));md=ImageDraw.Draw(m)
    md.text((x,y),t,font=f,fill=1,stroke_width=0,anchor="lt")
    im.paste(col,(0,0,320,240),m)
def rect(x0,y0,x1,y1,col):d.rectangle((x0,y0,x1,y1),fill=col)
# Header
rect(0,0,319,35,1)
rect(0,34,319,35,3)
rect(8,8,11,26,9)
text(19,5,"NEON ORBIT",8,22)
text(220,8,"AHN-8",9,12)
text(220,22,"A/V DEMO",7,8)
# Star field and orbit guides, in 4bpp tile background.
rng=random.Random(67)
for _ in range(110):
    x=rng.randrange(8,312);y=rng.randrange(40,159)
    c=rng.choice([2,3,4,7,9]);d.point((x,y),fill=c)
    if c==9 and rng.random()<0.45:
        d.line((x-1,y,x+1,y),fill=c);d.line((x,y-1,x,y+1),fill=c)
cx,cy=159,98
for radiusx,radiusy,c in [(94,49,3),(75,38,2)]:
    for a in range(0,360,3):
        q=math.radians(a)
        d.point((round(cx+radiusx*math.cos(q)),round(cy+radiusy*math.sin(q))),fill=c)
# Planet atmosphere and striped surface.
d.ellipse((111,50,207,146),fill=3)
d.ellipse((114,53,204,143),fill=5)
for y in range(54,143):
    for x in range(115,204):
        xx=(x-cx)/43.5;yy=(y-cy)/43.5
        if xx*xx+yy*yy>1:continue
        z=math.sqrt(max(0,1-xx*xx-yy*yy))
        light=max(0,min(1,(-xx*.6-yy*.46+z*.67+0.12)))
        band=math.sin(y*.30+xx*3+math.sin(xx*5)*.8)
        shade=light+.13*band
        col=2 if shade<.14 else 3 if shade<.39 else 4 if shade<.62 else 5 if shade<.85 else 6
        if shade>.45 and band>.86:col+=1
        d.point((x,y),fill=min(7,col))
# Foreground ring arc. Several concentric pixel lines.
for rx,ry,col in [(63,19,10),(65,21,11),(67,22,12),(69,23,10)]:
    # front half of tilted ellipse
    for a in range(0,184):
        t=math.radians(a);x=rx*math.cos(t);y=ry*math.sin(t)
        x1=round(cx+x*.97-y*.243);y1=round(cy+x*.243+y*.97)
        d.point((x1,y1),fill=col)
# UI corner brackets + labels.
for x0,x1 in [(8,44),(275,311)]:
    d.line((x0,42,x1,42),fill=5)
    d.line((x0,154,x1,154),fill=5)
d.line((8,42,8,51),fill=5);d.line((311,42,311,51),fill=5)
d.line((8,145,8,154),fill=5);d.line((311,145,311,154),fill=5)
text(13,49,"ORBIT",7,9);text(13,62,"03",9,16)
text(263,49,"VDP",7,9);text(263,62,"320",9,14)
text(13,137,"FM / 5",7,9);text(257,137,"48 kHz",7,9)
# 4-track sequencer visualization. 16 steps repeated per phrase.
rect(0,160,319,239,1);rect(0,160,319,161,3)
text(10,165,"SEQUENCE",8,9)
text(259,165,"120 BPM",13,9)
# track activity, same as the music table below
bass=[0,0,7,0,3,0,10,7,0,0,7,0,3,7,10,7]
lead=[12,None,19,15,17,None,14,10,12,15,19,None,17,14,15,10]
padsteps={0,4,8,12}
kicksteps={0,4,8,12}
noisesteps={2,4,6,10,12,14}
for y,label,col,active in [(181,"BASS",9,set(range(16))),(195,"LEAD",11,{i for i,n in enumerate(lead) if n is not None}),(209,"PAD",14,padsteps),(223,"DRUM",13,kicksteps|noisesteps)]:
    text(10,y,label,col,10)
    for i in range(16):
        x=64+12*i
        rect(x,y,x+9,y+8,2 if i not in active else col)
        if i%4==0:d.line((x-2,y,x-2,y+8),fill=5)
    text(264,y,{"BASS":"V0","LEAD":"V1","PAD":"V2/3","DRUM":"V4+N"}[label],7,8)
# Deduplicate tiles and keep tile 0 all-background.
def tilebytes(p):
    return bytes((p[i]<<4)|p[i+1] for i in range(0,64,2))
tiles=[bytes(32)]
index={tiles[0]:0}
tilemap=[]
for y in range(0,240,8):
    for x in range(0,320,8):
        tile=tilebytes(list(im.crop((x,y,x+8,y+8)).getdata()))
        if tile not in index:index[tile]=len(tiles);tiles.append(tile)
        tilemap.append(index[tile])
# 16x16 sprite tiles aligned to four. 0 is transparent.
while len(tiles)%4:tiles.append(bytes(32))
ship_idx=len(tiles)
sprite=Image.new("P",(16,16));sd=ImageDraw.Draw(sprite)
sd.polygon([(8,1),(13,11),(10,10),(10,13),(6,13),(6,10),(3,11)],fill=8)
sd.polygon([(8,2),(11,10),(5,10)],fill=7);sd.rectangle((7,6,8,8),fill=9)
sd.polygon([(6,13),(8,15),(10,13)],fill=13);sd.point((8,14),fill=12)
for ty in (0,8):
    for tx in (0,8):tiles.append(tilebytes(list(sprite.crop((tx,ty,tx+8,ty+8)).getdata())))
def sprite8(rows,colors):
    a=bytes(colors.get(ch,0) for row in rows for ch in row)
    n=len(tiles);tiles.append(tilebytes(a));return n
sat_idx=sprite8(["........","..xx....","..xxxx..","xxxwwxxx","xxwwwwxx","..xxxx..","....xx..","........"],{"x":11,"w":12})
spark_idx=sprite8(["...x....","...x....","..xwx...","xxwwwxxx","..xwx...","...x....","...x....","........"],{"x":14,"w":8})
pointer_idx=sprite8(["........","xxxxxxxx",".xxxxxx.","..xxxx..","...xx...","........","........","........"],{"x":13})
# Four sprite descriptors; coords updated later by guest.
sprites=b''.join(struct.pack("<hhHBB",x,y,t,ctrl,0) for x,y,t,ctrl in [(245,90,ship_idx,3),(86,97,sat_idx,1),(160,54,spark_idx,1),(65,174,pointer_idx,1)])
positions=[]
for f in range(240):
    q=2*math.pi*f/240
    positions += [round(cx+94*math.cos(q)-8),round(cy+49*math.sin(q)-8),
                  round(cx+75*math.cos(-2*q+math.pi)-4),round(cy+38*math.sin(-2*q+math.pi)-4),
                  round(cx+90*math.cos(3*q+math.pi/2)-4),round(cy+47*math.sin(3*q+math.pi/2)-4)]
# Music: 4 phrases, 16 eighth-notes per phrase; all notes original.
def pitch(note):
    n=round(440*2**((note-69)/12)*2**24/48000)
    return bytes((n&255,(n>>8)&255,n>>16))
score=bytearray()
for root in [36,39,32,34]:
    for k in range(16):
        notes=[root+bass[k],
            root+24+lead[k] if lead[k] is not None else None,
            root+12 if k in padsteps else None,
            root+19 if k in padsteps else None,
            29 if k in kicksteps else None]
        for n in notes:score+=pitch(n) if n is not None else b"\0\0\0"
        score.append(2 if k in noisesteps else 0)
def data(label,data,word=False):
    out=[label+":"]
    n=12 if word else 16
    for i in range(0,len(data),n):
        out.append("    ."+("word" if word else "byte")+" "+", ".join(f"0x{v:04X}" if word else f"0x{v:02X}" for v in data[i:i+n]))
    return "\n".join(out)+"\n"
assert len(tiles)<=512 and max(positions)<256
assets="\n; NATIVE ASSETS (generated once, all stored in guest ROM)\n"
assets+=data("palette_data",b''.join(struct.pack("<H",p) for p in palette))
assets+=data("tile_data",b''.join(tiles))
assets+=data("map_data",tilemap,True)
assets+=data("sprite_data",sprites)
assets+=data("orbit_data",positions)
assets+=data("score_data",score)
(out/"assets.asm").write_text(assets)
(out/"constants.asm").write_text(f".equ TILE_BYTES, {len(tiles)*32}\n")
im.convert("RGB").resize((960,720),Image.Resampling.NEAREST).save(out/"design.png")
print(f"{len(tiles)} tiles ({len(tiles)*32} bytes), {len(tilemap)*2} map bytes, 240 orbit poses, {len(score)} score bytes. Sprite indices {ship_idx}/{sat_idx}/{spark_idx}/{pointer_idx}.")
