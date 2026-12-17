from pathlib import Path
root=Path(__file__).resolve().parents[1]
out=(root/'firmware/stage2-body.asm').read_text()
for k,v in {'heading':'A H N - 8   /   S Y S T E M','subheading':'SYSTEM FIRMWARE  1.0 DEMO','rule':'----------------------------------','success':'BOOT SUCCESSFUL','description':'RUNNING FROM PROGRAM RAM','source':'SD SECTORS LOADED BY RESIDENT ROM','integrity':'BOOT IMAGE CRC VERIFIED','ram_standard':'EXPANSION RAM 512 KIB','ram_extended':'EXPANSION RAM 1 MIB','ready':'SYSTEM ONLINE','prompt':'PRESS ENTER OR START TO REBOOT'}.items():
    out+=k+':\n    .byte '+','.join(str(b) for b in [*v.encode('ascii'),0])+'\n'
# Pad to two sectors to test real multisector loading; padding participates in CRC.
out+='\n.org 0x13FF\n.byte 0\n'
(root/'examples/boot-stage2.asm').write_text(out)
