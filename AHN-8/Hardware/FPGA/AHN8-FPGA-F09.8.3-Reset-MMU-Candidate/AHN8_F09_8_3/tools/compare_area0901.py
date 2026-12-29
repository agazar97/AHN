"""Reproduce the standalone F09.0.0/F09.0.1 GW1N resource comparison."""
from pathlib import Path
import subprocess
import re
import os
root=Path(__file__).resolve().parents[1]
os.chdir(root)
print(subprocess.check_output(['yosys','-V'],text=True).strip())
for unit in ('debug_uart','vdp_local','vdp_mmio'):
    for option in ('-nowidelut',''):
        for version,folder in [('F09.0.0','sim/f0900'),('F09.0.1','rtl')]:
            mod='ahn8_'+unit
            log=subprocess.check_output(['yosys','-Q','-p',f'read_verilog {folder}/{mod}.v; synth_gowin -top {mod} {option}; stat'],text=True)
            data=log[log.rfind('Printing statistics.'):]
            def count(pattern):
                return sum(map(int,re.findall(r'^\s*'+pattern+r'\s+(\d+)',data,re.M)))
            ff=count(r"DFF\w*");mux=count(r"MUX2_LUT\w*")
            print(f'{unit:12} {option or "default":11} {version} LUT {count("LUT[1-4]"):4} ALU {count("ALU"):3} FF {ff:3} MUX5-8 {mux:4}')
