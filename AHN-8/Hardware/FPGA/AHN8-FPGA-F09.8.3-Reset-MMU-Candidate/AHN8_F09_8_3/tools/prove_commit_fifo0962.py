"""Proof of FIFO saturation and commit qualification for all legal operands."""
from pathlib import Path
from pyosys import libyosys as ys
p=Path(__file__).resolve().parents[1]/'sim/commit_fifo0962.v'
d=ys.Design()
ys.run_pass(f'read_verilog "{p}"',d)
ys.run_pass('prep -top commit_fifo0962',d)
ys.run_pass('sat -verify -prove match 1 -show-inputs',d)
