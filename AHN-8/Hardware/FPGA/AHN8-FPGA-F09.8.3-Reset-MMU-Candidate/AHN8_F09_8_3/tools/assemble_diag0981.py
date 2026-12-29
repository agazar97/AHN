"""Small two-pass assembler for the diagnostic ROM. Opcode and format metadata
are taken from the frozen CPU RTL. Not a replacement for Studio assembler."""
from pathlib import Path
import re, ast, hashlib
ROOT=Path(__file__).resolve().parents[1]
CPU=(ROOT/'rtl/ahn8_cpu.v').read_text()
OPS={n:int(x,16) for n,x in re.findall(r"OP_(\w+) = 8'h([0-9A-Fa-f]+)",CPU)}
FMT={n:int(x,16) for n,x in re.findall(r"OP_(\w+): opcode_format = 12'h([0-9A-Fa-f]+)",CPU)}
def assemble(src):
 symbols={}; listing=[]; code=bytearray(); pos=0
 def expr(s,first):
  def evaluate(n):
   if isinstance(n,ast.Constant) and isinstance(n.value,int):return n.value
   if isinstance(n,ast.Name):
    if n.id in symbols:return symbols[n.id]
    if first:return 0
    raise ValueError('unknown symbol '+n.id)
   if isinstance(n,ast.BinOp) and isinstance(n.op,(ast.Add,ast.Sub)):
    return evaluate(n.left)+(1 if isinstance(n.op,ast.Add) else -1)*evaluate(n.right)
   if isinstance(n,ast.UnaryOp) and isinstance(n.op,(ast.UAdd,ast.USub)):return evaluate(n.operand)*(1 if isinstance(n.op,ast.UAdd) else -1)
   raise ValueError('expression '+s)
  return evaluate(ast.parse(s.strip(),mode='eval').body)
 def reg(s,word):
  m=re.fullmatch(r'RP([0-3])' if word else r'R([0-7])',s);assert m,s
  return int(m[1])
 for first in (True,False):
  pos=0
  for line_no,line in enumerate(src.splitlines(),1):
   s=line.split(';',1)[0].strip()
   if not s:continue
   try:
    if s.endswith(':'):
     if first: assert s[:-1] not in symbols;symbols[s[:-1]]=pos
     else:assert symbols[s[:-1]]==pos
     continue
    tok=s.split(None,1);op=tok[0];args=[v.strip() for v in tok[1].split(',')] if len(tok)>1 else []
    def val(v):return expr(v,first)
    def imm(v,w,signed=False):
     a=val(v)
     if not first:assert (-(1<<(w*8-1)) if signed else 0)<=a<(1<<(w*8-1) if signed else 1<<(w*8)),(v,a,w)
     return list((a&((1<<(8*w))-1)).to_bytes(w,'little'))
    if op=='.equ':
     if first:symbols[args[0]]=val(args[1])
     continue
    if op=='.org':
     pos=val(args[0]);continue
    if op in ('.word','.byte'): data=sum([imm(a,2 if op=='.word' else 1) for a in args],[])
    else:
     f=FMT[op];data=[OPS[op]];sel=bool(f&0x400);nw=(f>>8)&3
     if not sel:
      if nw:
       if op in ('JR','CALLR','BEQ','BNE','BCS','BCC','BMI','BPL','BVS','BVC','BGT','BLT','BGE','BLE','BHI','BLS','BHS','BLO'):
        off=val(args[0])-pos-2
        if not first:assert -128<=off<=127,(op,off)
        data+=[off&255]
       else:data+=imm(args[0],nw,op=='ADJSP')
      else:assert not args
     else:
      word=op.endswith('16');dshift=6 if word else 5
      if op.startswith(('LD','ST')) and op not in ('LDI','LDI16'):
       store=op.startswith('ST');a,b=(args[::-1] if store else args)
       dest=reg(a,word);assert b.startswith('[') and b.endswith(']');b=b[1:-1]
       if op.startswith(('LDX','STX')):
        p=re.fullmatch(r'(RP[0-3])(?:([+-].+))?',b);assert p
        data+=[(dest<<dshift)|(reg(p[1],True)<<(4 if word else 3))]
        if nw:data+=imm(p[2] or '0',nw,True)
       elif op.startswith(('LDS','STS')):
        assert b.startswith('SP');data+=[dest<<dshift]+imm(b[2:] or '0',nw,True)
       else:data+=[dest<<dshift]+imm(b,nw)
      else:
       data+=[reg(args[0],word)<<dshift]
       if nw:data+=imm(args[1],nw)
       elif len(args)==2:data[1]|=reg(args[1],word)<<(4 if word else 2)
      assert not data[1]&(f&255)
     assert len(data)==1+sel+nw,(op,data)
    if not first:
     assert pos>=len(code),(line_no,pos,len(code));code.extend(bytes(pos-len(code)));code.extend(data)
     listing.append(f'{line_no:4}  {pos:04X}  '+(' '.join(f'{b:02X}' for b in data)).ljust(12)+' '+s)
    pos+=len(data)
   except Exception as e:raise ValueError(f'line {line_no}: {s}: {e}') from e
 assert 0<len(code)<=4096,len(code)
 return bytes(code),symbols,'\n'.join(listing)+'\n'
def main():
 for fname in ('boot-rom','mmu-diagnostic','audio-sprite-demo'):
  img,_,_=assemble((ROOT/'demo'/f'{fname}.asm').read_text())
  old=(ROOT/'demo'/f'{fname}.bin').read_bytes()
  assert img==old,(fname,len(img),len(old),next((i for i,(a,b) in enumerate(zip(img,old)) if a!=b),None))
  print('PASS byte-exact existing image',fname,len(img))
 data,symbols,listing=assemble((ROOT/'demo/diagnostic-rom.asm').read_text())
 (ROOT/'demo/diagnostic-rom.bin').write_bytes(data)
 (ROOT/'demo/diagnostic-rom.lst').write_text(listing)
 (ROOT/'demo/diagnostic-rom.sym').write_text(''.join(f'{n} = {v:04X}\n' for n,v in sorted(symbols.items(), key=lambda p:p[1])))
 print('PASS diagnostics assembled',len(data),'bytes;',4096-len(data),'free; sha256',hashlib.sha256(data).hexdigest())
if __name__=='__main__':main()
