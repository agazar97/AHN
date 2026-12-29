"""Standalone bridge mapping, plus flattened SoC combinational reachability."""
from pathlib import Path
from pyosys import libyosys as ys
import collections,json,tempfile,os
root=Path(__file__).resolve().parents[1]
os.chdir(root)
def cone(module,source):
    reachable=set(module['netnames'][source]['bits'])
    while True:
        before=len(reachable)
        for c in module['cells'].values():
            typ=c['type'].lower()
            # Stop at storage. In the generic netlist memories are explicit.
            if 'dff' in typ or 'latch' in typ or 'mem' in typ:continue
            ins={b for k,bs in c['connections'].items() if c['port_directions'][k]=='input' for b in bs}
            if ins & reachable:
                reachable.update(b for k,bs in c['connections'].items() if c['port_directions'][k]=='output' for b in bs)
        if len(reachable)==before:return reachable
with tempfile.TemporaryDirectory() as t:
    for mode in ('-nowidelut',''):
        for label,source in (('F09.6.1',root/'sim/f0961/ahn8_input.v'),('F09.6.2',root/'rtl/ahn8_input.v')):
            d=ys.Design()
            ys.run_pass(f'read_verilog "{source}"',d)
            ys.run_pass('synth_gowin -top ahn8_input -noiopads '+mode,d)
            dest=Path(t)/'out.json'
            ys.run_pass(f'write_json "{dest}"',d)
            module=json.loads(dest.read_text())['modules']['ahn8_input']
            c=collections.Counter(o['type'] for o in module['cells'].values())
            print('RESULT',label,mode or 'default','LUT',sum(v for k,v in c.items() if k.startswith('LUT')),
                  'ALU',c['ALU'],'FF',sum(v for k,v in c.items() if k.startswith('DFF')),
                  'MUX',sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),flush=True)
    for label,folder in (('F09.6.1',root/'sim/f0961'),('F09.6.2',root/'rtl')):
        d=ys.Design()
        units='memory_system mmu input apu_f050 alu cpu slot boot_rom mmu_diag_rom video_demo_rom tile_demo_rom sprite_demo_rom audio_sprite_demo_rom vdp_mmio sine_rom timer_pic sd_spi sd'.split()
        sources=[folder/f'ahn8_{u}.v' if (folder/f'ahn8_{u}.v').exists() else root/'rtl'/f'ahn8_{u}.v' for u in units]
        ys.run_pass('read_verilog '+' '.join(f'"{p}"' for p in sources),d)
        ys.run_pass('hierarchy -top ahn8_memory_system -chparam PROGRAM_PAGES 1 -chparam ENABLE_AUDIO 1 -chparam USE_BIOS 0 -chparam VIDEO_DEMO 3 -chparam FRAME_LATCH_LINE 523',d)
        ys.run_pass('proc; flatten; opt_clean',d)
        dest=Path(t)/'soc.json'
        ys.run_pass(f'write_json "{dest}"',d)
        m=json.loads(dest.read_text())['modules']['ahn8_memory_system']
        reach=cone(m,'mmu.audio.apu.state')
        targets=['mmu.bridge.commit','mmu.bridge.pop','mmu.vdp.commit','mmu.storage.write_commit','mmu.timer_pic.write_commit','rsp_ready']
        hits={k:bool(reach.intersection(m['netnames'][k]['bits'])) for k in targets}
        print('CONE',label,hits,flush=True)
        if label=='F09.6.1':assert hits['mmu.bridge.commit'] and hits['mmu.bridge.pop']
        else:
            assert not any(hits[k] for k in targets if k!='rsp_ready'),hits
            assert hits['rsp_ready'],hits
            print('PASS APU render-state no longer reaches non-audio side-effect commit or bridge pop; APU wait still reaches CPU ready',flush=True)
