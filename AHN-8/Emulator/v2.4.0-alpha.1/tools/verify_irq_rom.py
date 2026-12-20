"""Small independent two-pass assembler for the resident firmware source.
Not a replacement for the official assembler. Uses the released ISA catalog.
It checks ranges/overlap and can compare a known official ROM byte-for-byte.
"""
import json,re,argparse
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OPS={d["syntax"].split()[0]:d for d in json.loads((ROOT/"tests/Ahn8.Tests/AHN-8_ISA_Test_Vectors_v1.0.json").read_text())["opcodes"]}
def assemble(source):
    symbols={}; rows=[]; pc=0; occupied=set()
    def val(e):
        e=e.strip()
        parts=re.findall(r'[+-]?\s*(?:0[xX][0-9a-fA-F]+|0[bB][01]+|[0-9]+|[A-Za-z_][A-Za-z_0-9]*)',e)
        assert ''.join(parts).replace(' ','')==e.replace(' ',''),e
        v=0
        for p in parts:
            p=p.strip(); sign=-1 if p.startswith('-') else 1;p=p.lstrip('+-').strip()
            v+=sign*(symbols[p] if p[0].isalpha() or p[0]=='_' else int(p,0))
        return v
    for line_no,line in enumerate(source.splitlines(),1):
        line=line.split(';',1)[0].strip()
        if not line:continue
        if line.endswith(':'):
            name=line[:-1];assert name not in symbols,name;symbols[name]=pc;continue
        op,*arg=line.split(maxsplit=1);args=[x.strip() for x in arg[0].split(',')] if arg else []
        if op=='.equ':symbols[args[0]]=val(args[1]);continue
        if op=='.org':pc=val(args[0]);continue
        size=len(args)*(1 if op=='.byte' else 2) if op in ('.byte','.word') else OPS[op]['size']
        assert 0<=pc<=65536-size and not any(a in occupied for a in range(pc,pc+size)),(line_no,hex(pc),line)
        occupied.update(range(pc,pc+size));rows.append((pc,op,args,size,line_no));pc+=size
    image=bytearray(max(occupied)+1)
    def reg(t,pair=False):
        assert re.fullmatch(r'RP[0-3]' if pair else r'R[0-7]',t),t
        return int(t[-1])
    for pc,op,args,size,line in rows:
        try:
            if op in ('.byte','.word'):
                width=1 if op=='.byte' else 2
                encoded=bytearray()
                for a in args:
                    v=val(a);assert -(1<<(width*8-1))<=v<(1<<(width*8))
                    encoded.extend((v&((1<<(8*width))-1)).to_bytes(width,'little'))
            else:
                d=OPS[op]; fields=d['fields']; sel=fields[0] if fields and fields[0] in ('R','P','RP','RR','PP') else None
                lit=fields[-1] if fields and fields[-1] in ('a','b','w','d') else None
                code=d['opcode'];encoded=bytearray([code])
                mem=0x20<=code<=0x2b or 0xa2<=code<=0xa5
                store=op.startswith('ST') and op!='SETSP';pair=sel in ('P','PP')
                literal=args[-1] if args else ''
                if sel:
                    selector=reg(args[1 if store else 0],pair)<<(6 if pair else 5)
                    if mem:
                        addr=args[0 if store else 1];assert addr.startswith('[') and addr.endswith(']');literal=addr[1:-1]
                        if lit!='a':
                            m=re.fullmatch(r'(RP[0-3]|SP)([+-].+)?',literal);assert m,addr
                            base,delta=m.groups()
                            if code>=0xa2:assert base=='SP'
                            else:selector|=reg(base,True)<<(4 if pair else 3)
                            literal=delta or '0'
                    elif sel in ('RR','PP'):selector|=reg(args[1],pair)<<(4 if pair else 2)
                    assert selector&d['reserved_mask']==0
                    encoded.append(selector)
                if lit:
                    v=val(literal)
                    if lit=='d':
                        if not mem and op!='ADJSP' and literal[0] not in '+-':v-=pc+size
                        assert -128<=v<=127,(op,literal,v)
                    elif lit=='b':assert -128<=v<=255
                    else:assert -32768<=v<=65535
                    encoded.append(v&255)
                    if lit in ('a','w'):encoded.append((v>>8)&255)
            assert len(encoded)==size
            image[pc:pc+size]=encoded
        except Exception as e:raise ValueError(f'line {line}: {op} {args} at {pc:04X}: {e}') from e
    return bytes(image),symbols
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('source',type=Path);p.add_argument('--compare',type=Path);p.add_argument('--output',type=Path);args=p.parse_args()
    image,symbols=assemble(args.source.read_text())
    if args.compare:assert args.compare.read_bytes()==image,'binary mismatch'
    if args.output:args.output.write_bytes(image)
    print(f'{len(image)} bytes; symbols:',{k:hex(v) for k,v in symbols.items() if k in ('reset','irq_dispatch','irq_quiesce','bios_descriptor','irq_return')})
