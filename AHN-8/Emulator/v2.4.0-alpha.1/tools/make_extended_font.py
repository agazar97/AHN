from pathlib import Path
from PIL import Image,ImageDraw,ImageFont
root=Path(__file__).resolve().parents[1]
ext="ŐőŰű┌─┬┐│├┼┤└┴┘╔═╦╗║╠╬╣╚╩╝░▒▓█▲▼"
assert len(ext)==32
mapping=[chr(i) for i in range(128)]+list(ext)+[chr(i) for i in range(160,256)]
# Generate glyphs from the bundled licensed DejaVu Sans Mono. Draw 8x8 from a high-resolution canvas.
font=ImageFont.truetype(str(root/'src/Ahn8.Desktop/Assets/DejaVuSansMono.ttf'),32)
import ast, unicodedata
tree=ast.parse((root/'tools/make_aster_trail.py').read_text())
ascii_font=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='font' for t in n.targets))
ascii_font.update({
'a':[0,0,14,1,15,17,15], 'b':[16,16,30,17,17,17,30], 'c':[0,0,14,17,16,17,14],
'd':[1,1,15,17,17,17,15], 'e':[0,0,14,17,31,16,14], 'f':[6,9,8,28,8,8,8],
'g':[0,0,15,17,15,1,14], 'h':[16,16,30,17,17,17,17], 'i':[4,0,12,4,4,4,14],
'j':[2,0,6,2,2,18,12], 'k':[16,16,18,20,24,20,18], 'l':[12,4,4,4,4,4,14],
'm':[0,0,26,21,21,21,21], 'n':[0,0,30,17,17,17,17], 'o':[0,0,14,17,17,17,14],
'p':[0,0,30,17,30,16,16], 'q':[0,0,15,17,15,1,1], 'r':[0,0,22,25,16,16,16],
's':[0,0,15,16,14,1,30], 't':[8,8,28,8,8,9,6], 'u':[0,0,17,17,17,19,13],
'v':[0,0,17,17,17,10,4], 'w':[0,0,17,17,21,21,10], 'x':[0,0,17,10,4,10,17],
'y':[0,0,17,17,15,1,14], 'z':[0,0,31,2,4,8,31],
' ':[0]*7, '!':[4,4,4,4,4,0,4], '"':[10,10,10,0,0,0,0], '#':[10,10,31,10,31,10,10],
'$':[4,15,20,14,5,30,4], '%':[25,25,2,4,8,19,19], '&':[12,18,20,8,21,18,13],
"'":[4,4,8,0,0,0,0], '(':[2,4,8,8,8,4,2], ')':[8,4,2,2,2,4,8],
'*':[0,21,14,31,14,21,0], '+':[0,4,4,31,4,4,0], ',':[0,0,0,0,4,4,8],
'-':[0,0,0,31,0,0,0], '.':[0,0,0,0,0,12,12], '/':[1,1,2,4,8,16,16],
':':[0,4,4,0,4,4,0], ';':[0,4,4,0,4,4,8], '<':[1,2,4,8,4,2,1],
'=':[0,0,31,0,31,0,0], '>':[16,8,4,2,4,8,16], '?':[14,17,1,2,4,0,4],
'@':[14,17,23,21,23,16,14], '[':[14,8,8,8,8,8,14], '\\':[16,16,8,4,2,1,1],
']':[14,2,2,2,2,2,14], '^':[4,10,17,0,0,0,0], '_':[0,0,0,0,0,0,31],
'`':[8,4,2,0,0,0,0], '{':[3,4,4,24,4,4,3], '|':[4,4,4,4,4,4,4],
'}':[24,4,4,3,4,4,24], '~':[0,0,9,22,0,0,0],
'¡':[4,0,4,4,4,4,4], '¿':[4,0,4,8,16,17,14]
})
def native_glyph(ch):
    if ch in ascii_font:return [v<<2 for v in ascii_font[ch]]+[0]
    decomposed=unicodedata.normalize("NFD",ch)
    accents={"\u0300":[8,4],"\u0301":[2,4],"\u0302":[4,10],"\u0303":[9,22],"\u0308":[10,0],"\u030b":[5,10],"\u030a":[4,10]}
    if len(decomposed)==2 and decomposed[0] in ascii_font:
        c,mark=decomposed;body=ascii_font[c].copy()
        if c in "ij":body[0]=0
        if mark in accents:
            while len(body)>6 and body[0]==0:body.pop(0)
            if len(body)>6:
                # Remove one redundant middle row on tall letters.
                i=next((i for i in range(1,len(body)-1) if body[i]==body[i+1]),3);body.pop(i)
            return [v<<2 for v in (accents[mark]+[0]*(6-len(body))+body)]
        if mark=="\u0327":return [v<<2 for v in body[:6]+[4,8]]
    return None

data=[]
for i,ch in enumerate(mapping):
    rows=[0]*8
    if i>=32 and i!=127 and i!=160:
        im=Image.new('L',(32,32))
        box=font.getbbox(ch)
        # 6-pixel glyph, 7.5-pixel max height, use entire cell for box/block symbols.
        w,h=box[2]-box[0],box[3]-box[1]
        if w and h:
            g=Image.new('L',(w,h))
            ImageDraw.Draw(g).text((-box[0],-box[1]),ch,font=font,fill=255)
            if ch in '┌─┬┐│├┼┤└┴┘╔═╦╗║╠╬╣╚╩╝░▒▓█':
                # Exact seamless lines, native patterns.
                lines={'┌':(0,1,1,0),'─':(0,1,0,1),'┬':(0,1,1,1),'┐':(0,0,1,1),'│':(1,0,1,0),'├':(1,1,1,0),'┼':(1,1,1,1),'┤':(1,0,1,1),'└':(1,1,0,0),'┴':(1,1,0,1),'┘':(1,0,0,1)}
                double={'╔':'┌','═':'─','╦':'┬','╗':'┐','║':'│','╠':'├','╬':'┼','╣':'┤','╚':'└','╩':'┴','╝':'┘'}
                if ch in '░▒▓█':
                    rows=[(0x88 if y%2==0 else 0x22) if ch=='░' else (0xAA if y%2==0 else 0x55) if ch=='▒' else (0xEE if y%2==0 else 0xBB) if ch=='▓' else 255 for y in range(8)]
                else:
                    n,e,s,w=lines[double.get(ch,ch)]; pos=[3,5] if ch in double else [3]
                    for y in range(8):
                        for x in range(8):
                            if ((x in pos and ((n and y<=max(pos)) or (s and y>=min(pos)))) or (y in pos and ((w and x<=max(pos)) or (e and x>=min(pos))))): rows[y]|=1<<(7-x)
            else:
                scale=min(24/w,29/h)
                # Retain relative height across glyphs. Baseline aligned; accents can occupy entire 8px.
                scale=min(scale,0.87)
                gw,gh=max(1,round(w*scale)),max(1,round(h*scale))
                g=g.resize((gw,gh),Image.Resampling.LANCZOS)
                im.paste(g,((32-gw)//2,max(0,min(32-gh,round(27-gh+(box[3]-font.getbbox('H')[3])*scale)))))
                pix=im.resize((8,8),Image.Resampling.LANCZOS)
                rows=[sum((1<<(7-x)) for x in range(8) if pix.getpixel((x,y))>=85) for y in range(8)]
                if not any(rows): rows[6]=0x18
    custom=native_glyph(ch)
    if custom is not None:rows=custom
    data.extend(rows)
asm='; AHN-8/23 font generated from bundled DejaVu Sans Mono (see notices).\n.text\n.global c_61686E385F666F6E745F6C6F6164\nc_61686E385F666F6E745F6C6F6164:\n    PUSH16 RP3\n    LDI R0,1\n    ST [0xF107],R0\n    LDI R0,0\n    ST [0xF104],R0\n    LDI R0,0x96\n    ST [0xF105],R0\n    LDI16 RP0,font_rows\n    LDI16 RP1,2048\nfont_row:\n    LDX R4,[RP0]\n    LDI R5,4\nfont_pair:\n    LDI R6,0\n    SHL R4\n    BCC font_first_off\n    LDI R6,0x10\nfont_first_off:\n    SHL R4\n    BCC font_second_off\n    ORI R6,1\nfont_second_off:\n    ST [0xF106],R6\n    DEC R5\n    BNE font_pair\n    INC16 RP0\n    DEC16 RP1\n    BNE font_row\n    POP16 RP3\n    RET\nfont_rows:\n'
asm+=''.join('    .byte '+','.join(map(str,data[i:i+16]))+'\n' for i in range(0,len(data),16))
(root/'runtime/src/ahn8_font.asm').write_text(asm)
(root/'runtime/charset.txt').write_text('AHN-8/23 (ASCII 00–7F; Latin-1 A0–FF; custom 80–9F)\n'+''.join(f'{i:02X} U+{ord(ch):04X} {ch if i>=32 and i!=127 else ""}\n' for i,ch in enumerate(mapping)))
(root/'runtime/ahn8-font.bin').write_bytes(bytes(data))
(root/'src/Ahn8.Compiler/CharacterEncoding.cs').write_text('''namespace Ahn8.Compiler;
/// <summary>AHN-8/23 single-byte application text encoding.</summary>
public static class CharacterEncoding
{
    public const string Extension="'''+ext+'''";
    public static int Encode(char ch)
    {
        if(ch<128 || ch>=160 && ch<=255)return ch;
        int n=Extension.IndexOf(ch);return n<0?-1:128+n;
    }
    public static char Decode(byte value)=>value>=128&&value<160?Extension[value-128]:(char)value;
}
''')
