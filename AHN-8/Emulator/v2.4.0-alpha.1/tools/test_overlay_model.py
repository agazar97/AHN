"""Independent instruction-level exercises of alpha.2 trampoline and FS copy.
This does not exercise C compilation, linking, container parsing, or the real emulator.
"""
import re
from verify_irq_rom import assemble,ROOT
from test_irq_rom_model import Machine,fixture
src=(ROOT/'src/Ahn8.Compiler/OverlayProjects.cs').read_text()
thunks=src.split('private const string Thunks="""',1)[1].split('"""',1)[0].split('.section .bss',1)[0]
resident='''
.org 0x2000
entry:
 CALL stub1
done:
 NOP
stub1:
 LDI16 RP0,0xE000
 LDI R4,112
 JMP __ovl_enter
stub2:
 LDI16 RP0,0xE000
 LDI R4,113
 JMP __ovl_enter
.equ __ovl_depth,0x8090
.equ __ovl_records,0x8091
'''+thunks
image,symbols=assemble(resident)
bank1,_=assemble('''
.org 0xE000
LDS16 RP0,[SP+4]
LDS16 RP1,[SP+2]
ADD16 RP0,RP1
PUSH16 RP0
CALL 0x%04X
ADJSP 2
LDI16 RP1,3
ADD16 RP0,RP1
RET
'''%symbols['stub2'])
bank2,_=assemble('''
.org 0xE000
LDS16 RP0,[SP+2]
ADD16 RP0,RP0
RET
''')
for previous in (0,7,24,112,119,127):
    m,_=fixture()
    m.mem[0x2000:len(image)]=image[0x2000:]
    m.banks[112][:len(bank1)-0xe000]=bank1[0xe000:]
    m.banks[113][:len(bank2)-0xe000]=bank2[0xe000:]
    m.bank=previous;m.sp=0xe000;m.pc=symbols['entry'];m.pp(3,0xbf00)
    m.pushw(10);m.pushw(21);sp=m.sp
    # Inject a resident IRQ while executing inside the nested overlay.
    m.until(lambda:m.bank==113 and m.pc==0xe000)
    m.mask=m.enabled=m.pending=4;m.service()
    assert m.bank==113
    m.until(lambda:m.pc==symbols['done'])
    assert m.pair(0)==65 and m.bank==previous and m.sp==sp and m.pair(3)==0xbf00
    assert m.mem[0x8090]==0
print('PASS: nested two-bank trampoline, original return/args/RP3/bank restored, resident IRQ bank restoration.')
# Exercise the exact copied Tracker primitive at zero, odd, full sector and 4K.
copy=(ROOT/'runtime/src/ahn8_fs_copy.asm').read_text()
copy='\n'.join(l for l in copy.splitlines() if not l.startswith(('.text','.global')))
a,labels=assemble('.org 0x1000\n'+copy)
for count in (0,1,7,511,512,4096):
    m=Machine();m.mem[0x1000:len(a)]=a[0x1000:]
    m.mem[0x8000:0x9000]=bytes(i%251 for i in range(4096));m.bank=25
    m.banks[25][:]=b'\xDD'*4096;m.pp(3,0xbf00)
    m.pushw(0x8000);m.pushw(0xe000);m.pushw(count);m.pushw(0x1100);sp=m.sp
    m.until(lambda:m.pc==0x1100,limit=40000)
    assert m.banks[25][:count]==m.mem[0x8000:0x8000+count]
    assert m.banks[25][count:]==b'\xDD'*(4096-count)
    assert m.pair(3)==0xbf00 and m.sp==sp+2
print('PASS: exact FS copy assembly, six lengths, bounds and preserved RP3.')
