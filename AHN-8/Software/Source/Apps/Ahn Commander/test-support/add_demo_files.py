"""Populate the standard AHN-8 shell demo with disposable files."""
from pathlib import Path
import struct
p=Path(__file__).resolve().parents[1]/'COMMANDER_DEMO.img'
b=bytearray(p.read_bytes())
def at(c): return (1120+c)*512
def d(o,v): struct.pack_into('<I',b,o,v)
def w(o,v): struct.pack_into('<H',b,o,v)
def fat(c,v):
    for base in (96,609): d(base*512+c*4,v)
def ent(o,name,attr,c,size):
    b[o:o+32]=bytes(32);b[o:o+11]=name.encode('ascii');b[o+11]=attr
    w(o+20,c>>16);w(o+26,c&65535);d(o+28,size);w(o+16,0x5D93);w(o+24,0x5D93)
def file_at(o,name,chain,content):
    ent(o,name,32,chain[0] if chain else 0,len(content))
    for i,c in enumerate(chain):
        assert struct.unpack_from('<I',b,96*512+c*4)[0]==0
        fat(c,chain[i+1] if i+1<len(chain) else 0x0FFFFFFF)
        chunk=content[i*512:(i+1)*512];b[at(c):at(c)+len(chunk)]=chunk
root=at(2)
text=b'AHN COMMANDER 0.9.0\r\n\r\nTHIS IS A DISPOSABLE TEST DISK.\r\nF3 OPENS THE VIEWER.\r\nF4 EDITS THIS FILE.\r\nF2 SAVES IN THE EDITOR.\r\nESC RETURNS TO COMMANDER.\r\nF9 OPENS THE MENU.\r\n'
file_at(root+96,'README  TXT',[500],text)
file_at(root+128,'SAMPLE  BIN',[65537,*range(5032,4999,-1)],bytes((i*17+2)&255 for i in range(17000)))
file_at(root+160,'EMPTY   TXT',[],b'')
ent(root+192,'DEST       ',16,501,0);fat(501,0x0FFFFFFF)
ent(at(501),'.          ',16,501,0);ent(at(501)+32,'..         ',16,0,0)
for i in (65,71): d(i*512+488,0xFFFFFFFF);d(i*512+492,0xFFFFFFFF)
assert b[96*512:609*512]==b[609*512:1122*512]
p.write_bytes(b)
