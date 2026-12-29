"""Trace just the digital reset controller in the included Gowin .vo model.
Python 3.8+. No timing delays, PLL, clock-gate behavior or memory model.
"""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
vo = (root / 'src/psram_memory_interface_hs/psram_memory_interface_hs.vo').read_text()
cells = re.findall(r"^(\w+) \\u_psram_sync/(\w+)\s+\((.*?)\);\s*defparam [^\n]*?\.INIT=\d+'[hb](\w+);", vo, re.M | re.S)
if len(cells) != 104 or vo.count('.RESET(ddr_rsti)') != 39:
    raise ValueError('IP revision changed. Review controller and DDR loads.')
values = dict(VCC=1, GND=0, pll_lock=1, n18_6=0)
flops, gates = {}, {}
for kind, name, pins, init in cells:
    pins = {k:v.strip() for k,v in re.findall(r'\.(\w+)\(([^()]*)\)', pins)}
    if kind in ('DFFP','DFFC','DFFCE'):
        q = pins['Q']
        if (pins['CLK'] != 'clk' or pins.get('CLEAR',pins.get('PRESET')) != 'n18_6'
                or int(init) != int(kind == 'DFFP')):
            raise ValueError(name)
        values[q] = int(init)
        flops[q] = (pins['D'], pins.get('CE','VCC'))
    elif kind in ('LUT2','LUT3','LUT4'):
        gates[pins['F']] = (int(init,16), [pins['I'+str(i)] for i in range(int(kind[-1]))])
    else:
        raise ValueError(kind)

# Topologically order the combinational network once.
ordered = []
known = set(values)
while gates:
    ready = [q for q,(_,args) in gates.items() if known.issuperset(args)]
    if not ready:
        raise ValueError('Unresolved combinational inputs')
    for q in ready:
        ordered.append((q,*gates.pop(q)))
        known.add(q)

print('Stable PLL lock. Cycle 0 is the reset state. Cycle 1 is the first enabled 27 MHz edge.')
signals = ['dll_rsti','cs_memsync[3]','ddr_rsti','stop','O_psram_reset_n[0]']
print('cycle', *signals)
last = None
releases = []
for cycle in range(70001):
    for q, table, args in ordered:
        index = 0
        for a in reversed(args):
            index = (index << 1) | values[a]
        values[q] = (table >> index) & 1
    state = tuple(values[q] for q in signals)
    if state != last:
        print(cycle,*state)
        if last and last[2] and not state[2]:
            releases.append(cycle)
        last = state
    values.update({q:values[d] for q,(d,ce) in flops.items() if values[ce]})
print('DDR reset release cycles', releases)
if releases != [1,16425] or values['ddr_rsti'] or not values['O_psram_reset_n[0]']:
    raise SystemExit('Unexpected reset sequence. Review IP revision.')
print('PASS reset sequence in the supplied zero-delay controller model')
