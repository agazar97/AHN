"""Exhaustive SAT equivalence of the gain correction bit over all products."""
from pathlib import Path
from pyosys import libyosys as ys
p=Path(__file__).resolve().parents[1]/'sim/gain_fold0960.v'
d=ys.Design()
ys.run_pass(f'read_verilog "{p}"',d)
ys.run_pass('prep -top gain_fold0960',d)
ys.run_pass('sat -verify -prove match 1 -show-inputs',d)
