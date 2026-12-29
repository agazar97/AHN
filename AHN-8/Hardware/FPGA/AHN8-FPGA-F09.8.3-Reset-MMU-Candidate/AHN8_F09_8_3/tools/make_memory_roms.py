#!/usr/bin/env python3
"""Generate path-independent initialized synchronous ROMs; F09.8.1 diagnostic image uses the existing active demo module."""
from pathlib import Path
import hashlib
root=Path(__file__).resolve().parents[1]
for image,mod in [('boot-rom.bin','ahn8_boot_rom'),('mmu-diagnostic.bin','ahn8_mmu_diag_rom'),('video-demo.bin','ahn8_video_demo_rom'),('tile-demo.bin','ahn8_tile_demo_rom'),('sprite-demo.bin','ahn8_sprite_demo_rom'),('diagnostic-rom.bin','ahn8_audio_sprite_demo_rom')]:
    raw=(root/'demo'/image).read_bytes()
    if not 2<=len(raw)<=4096: raise ValueError(f'{image}: invalid size')
    lines=[f'// Generated from {image}; SHA256 {hashlib.sha256(raw).hexdigest()}',
           f'module {mod}(input wire clk,input wire [11:0] addr,output reg [7:0] data);',
           ' reg [7:0] bytes[0:4095];',' initial begin']
    lines += [f"  bytes[12'h{i:03X}]=8'h{b:02X};" for i,b in enumerate(raw.ljust(4096,b'\0'))]
    lines += [' end',' always @(posedge clk)data<=bytes[addr];','endmodule','']
    (root/'rtl'/f'{mod}.v').write_text('\n'.join(lines))
