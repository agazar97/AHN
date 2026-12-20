"""Package an official assembler's linked-at-1000 binary as A8B1 raw boot media."""
from pathlib import Path
import argparse, binascii, struct
p=argparse.ArgumentParser()
p.add_argument('stage2',type=Path);p.add_argument('output',type=Path)
args=p.parse_args()
raw=args.stage2.read_bytes()
if not 0x1000<len(raw)<=0x8000 or raw[:2] not in (b"\0\0",b"\0\x10") or any(raw[2:0x1000]):
    p.error('expected an assembler image with zero-filled prefix (optional reset vector 1000) and stage 2 at 1000')
payload=raw[0x1000:]
sectors=(len(payload)+511)//512
payload=payload.ljust(sectors*512,b'\0')
crc=binascii.crc_hqx(payload,0xFFFF)
image=bytearray(64*512)
image[512:528]=struct.pack('<4sBBHHHHH',b'A8B1',1,sectors,0x1000,0x1000,len(payload),crc,0)
image[1024:1024+len(payload)]=payload
with args.output.open('xb') as f:f.write(image)
print(f'{sectors} sectors, {len(payload)} bytes, CRC16 {crc:04X}, image {len(image)} bytes')
