"""Generate self-contained AHN-8 resident ROM source using original glyph data."""
from pathlib import Path
import ast, json
root=Path(__file__).resolve().parents[1]
tree=ast.parse((root/'tools/make_aster_trail.py').read_text())
font=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='font' for t in n.targets))
font.update({'?':[14,17,1,2,4,0,4],' ':[0]*7,'-':[0,0,0,31,0,0,0],'.':[0,0,0,0,0,4,4],':':[0,4,4,0,4,4,0],'/':[1,2,2,4,8,8,16]})
def data(values):
    return ''.join('    .byte '+','.join(str(v) for v in values[i:i+16])+'\n' for i in range(0,len(values),16))
out='; Generated resident boot ROM. Source body: firmware/boot-rom-body.asm.\n.org 0\n.word reset,ignore_interrupt,ignore_interrupt\n'
for i in range(16):out+='    .word '+','.join(['ignore_interrupt']*16)+'\n'
out+=(root/'firmware/boot-rom-body.asm').read_text()
palette=[]
for fg in (0xDEF,0x5FD,0xF85):
    for v in [0x123,fg]+[0]*14:palette += [v&255,v>>8]
out+='\npalette_data:\n'+data(palette)
strings={'banner':'A H N - 8   /   B O O T','version':'RESIDENT FIRMWARE 1.3','rule':'----------------------------------','hardware_text':'4 KIB ROM / 28 KIB PROGRAM RAM','init_text':'INITIALIZING SD CONTROLLER','sd_ok':'SD CONTROLLER READY','header_text':'BOOT HEADER VALID','load_text':'LOADING PROGRAM RAM','crc_text':'CRC VERIFIED','recovery_text':'RECOVERY MODE','err_text':'ERROR           DETAIL','cause_init':'SD INITIALIZATION FAILED','cause_header_read':'BOOT HEADER READ FAILED','cause_invalid':'INVALID BOOT HEADER','cause_payload':'PAYLOAD READ FAILED','cause_crc':'PAYLOAD CRC MISMATCH','cause_ram':'RAM PROBE FAILED','retry_text':'MOUNT BOOT IMAGE IN STORAGE','retry_text2':'PRESS ENTER OR START TO RETRY'}
for key,val in strings.items():out+=key+':\n'+data([*val.encode('ascii'),0])
rows=[]
for ch in range(32,91):rows += [*(v<<2 for v in font.get(chr(ch),[0]*7)),0]
out+='font_rows:\n'+data(rows)+'font_end:\n'
api=json.loads((root/'firmware/bios-api.json').read_text())
out+=(root/'firmware/bios-services.asm').read_text()
out+='\n.org 0x0F80\nbios_descriptor:\n    .byte 65,56,66,73,1,2,'+str(len(api))+',3\n'
aliases='; Generated stable BIOS absolute imports for the C linker.\n.text\n'
for i,(c,label) in enumerate(api):
    out+=f'bios_entry_{i}:\n    JMP {label}\n'
    sym='c_'+c.encode().hex().upper()
    aliases+=f'.global {sym}\n.equ {sym},0x{0xF88+3*i:04X}\n'
out+='\n.org 0x0FFF\n.byte 0\n'
(root/'runtime/src/ahn8_bios.asm').write_text(aliases)
(root/'examples/boot-rom.asm').write_text(out)
