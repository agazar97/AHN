"""Pack a Pico SDK RP2040 flash binary as UF2 without a picotool dependency."""
from pathlib import Path
import struct
import sys
import hashlib

def make(source, destination):
    image = source.read_bytes()
    if not 264 <= len(image) <= 2 * 1024 * 1024:
        raise ValueError("Expected a complete Pico flash binary")
    sp, pc = struct.unpack_from("<II", image, 256)
    if not (0x20000000 <= sp <= 0x20042000 and pc & 1 and
            0x10000100 <= pc < 0x10000000 + len(image)):
        raise ValueError("RP2040 boot vectors missing")
    padded = image + bytes(-len(image) % 256)
    count = len(padded) // 256
    with destination.open("wb") as out:
        for index in range(count):
            offset = 256 * index
            out.write(struct.pack("<8I",0x0a324655,0x9e5d5157,0x200,0x10000000+offset,
                                  256,index,count,0xe48bff56))
            out.write(padded[offset:offset+256])
            out.write(bytes(220))
            out.write(struct.pack("<I",0x0ab16f30))
    uf2 = destination.read_bytes()
    assert len(uf2) == count * 512
    reconstructed = bytearray()
    for i in range(count):
        b = uf2[512*i:512*i+512]
        assert b[:8] == b"UF2\nWQ]\x9e" and b[-4:] == b"0o\xb1\x0a"
        assert struct.unpack_from("<6I",b,8) == (512,0x10000000+i*256,256,i,count,0xe48bff56)
        reconstructed.extend(b[32:288])
    assert reconstructed == padded
    print("PASS RP2040 vectors, UF2 headers, addresses, payload round trip")
    print(len(image),"flash bytes,",count,"blocks,",len(uf2),"UF2 bytes")
    print(hashlib.sha256(uf2).hexdigest(),destination.name)

if __name__ == "__main__":
    make(Path(sys.argv[1]),Path(sys.argv[2]))
