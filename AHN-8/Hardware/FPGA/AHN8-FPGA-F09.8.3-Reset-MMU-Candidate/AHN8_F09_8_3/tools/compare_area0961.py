"""Standalone I2S mapping and combinational cone checks, not Gowin P&R."""
from pathlib import Path
from pyosys import libyosys as ys
import collections,json,tempfile,os
root=Path(__file__).resolve().parents[1]
os.chdir(root)
def cone(module,source):
    # Over-approximate combinational influence: if any input is reachable,
    # every output of that cell is reachable. Stop at every DFF.
    reachable=set(module['netnames'][source]['bits'])
    while True:
        before=len(reachable)
        for c in module['cells'].values():
            if c['type'].startswith('DFF'): continue
            ins={b for k,bs in c['connections'].items() if c['port_directions'][k]=='input' for b in bs}
            if ins & reachable:
                reachable.update(b for k,bs in c['connections'].items() if c['port_directions'][k]=='output' for b in bs)
        if len(reachable)==before:return reachable
def endpoints(module,reach,target):
    q=set(module['netnames'][target]['bits'])
    found=[]
    for name,c in module['cells'].items():
        if not c['type'].startswith('DFF') or not q.intersection(c['connections'].get('Q',[])):continue
        found += [(name,port) for port,bits in c['connections'].items()
                  if port not in ('Q','CLK') and reach.intersection(bits)]
    return found
with tempfile.TemporaryDirectory() as t:
    base=Path(t)/'base.v'
    base.write_text((root/'sim/i2s_reference_f0960.v').read_text().replace('module i2s_reference_f0960(','module ahn8_i2s_link('))
    for mode in ('-nowidelut',''):
        for label,source in (('F09.6.0',base),('F09.6.1',root/'rtl/ahn8_i2s_link.v')):
            d=ys.Design()
            ys.run_pass(f'read_verilog "{source}"',d)
            ys.run_pass('synth_gowin -top ahn8_i2s_link -noiopads '+mode,d)
            dest=Path(t)/'out.json'
            ys.run_pass(f'write_json "{dest}"',d)
            module=json.loads(dest.read_text())['modules']['ahn8_i2s_link']
            c=collections.Counter(o['type'] for o in module['cells'].values())
            print('RESULT',label,mode or 'default','LUT',sum(v for k,v in c.items() if k.startswith('LUT')),
                  'FF',sum(v for k,v in c.items() if k.startswith('DFF')),
                  'MUX',sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),flush=True)
            reach=cone(module,'bclk')
            targets=('half_lfsr','data','lrclk','bit_low','bit_high')
            counts={x:len(endpoints(module,reach,x)) for x in targets}
            print('CONE',label,mode or 'default',counts,flush=True)
            if label=='F09.6.0':assert all(counts.values()),counts
            else:
                assert not any(counts.values()),counts
                # The earlier preparation pulse may depend on BCLK via
                # a registered-phase AND only; the delayed enable must not.
                assert not endpoints(module,reach,'fall_due')
                assert endpoints(module,reach,'reload_long')
                assert endpoints(module,reach,'prepare_shift')
                assert not endpoints(module,cone(module,'half_lfsr'),'prepare_shift')
                print('PASS BCLK no longer reaches counter, DATA/LRCLK or bit-ring register input/enable; LFSR decode no longer reaches prepare_shift',flush=True)
