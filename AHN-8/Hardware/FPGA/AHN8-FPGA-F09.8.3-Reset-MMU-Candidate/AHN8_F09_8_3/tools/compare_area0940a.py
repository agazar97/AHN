"""Standalone Gowin technology mapping, not device placement or Gowin IDE utilization."""
import os, re, subprocess
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
os.chdir(Path(__file__).resolve().parents[1])
yosys=os.environ.get("YOSYS","yosys")
def measure(task):
    unit,version,folder,option=task
    name="ahn8_"+unit
    log=subprocess.check_output([yosys,"-Q","-p",f"read_verilog {folder}/{name}.v; synth_gowin -top {name} {option}; stat"],text=True)
    data=log[log.rfind("Printing statistics."):]
    def count(pattern):
        # Older yosys prints name then count; newer prints count then name.
        return sum(map(int,re.findall(r"^\s*"+pattern+r"\s+(\d+)\s*$",data,re.M)))+sum(map(int,re.findall(r"^\s*(\d+)\s+"+pattern+r"\s*$",data,re.M)))
    lut=count("LUT[1-4]"); alu=count("ALU"); ff=count("DFF\\w*"); mux=count("MUX2_LUT\\w*")
    if not lut or not ff: raise RuntimeError(data)
    return (unit,option or "default",version,lut,alu,ff,mux)
tasks=[(u,v,f,opt) for u in ("debug_uart","mem_arbiter") for opt in ("-nowidelut","") for v,f in (("F09.4.0","sim/f0940"),("F09.4.0a","rtl"))]
print("module, mapping, version, LUT1–4, ALU, FF, wide mux",flush=True)
with ThreadPoolExecutor(max_workers=2) as pool:
    for row in pool.map(measure,tasks): print(*row,sep=", ",flush=True)
