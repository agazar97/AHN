"""Proxy mapping: identical source filenames, peripheral blocks blackboxed, RAM included. FSM extraction disabled on the MMU state for both due to a Yosys internal consteval assertion. MAPPING='' enables wide LUTs."""
import os,json,collections,tempfile,shutil
from pathlib import Path
from pyosys import libyosys as ys
root=Path(__file__).resolve().parents[1]
units='boot_rom mmu_diag_rom video_demo_rom tile_demo_rom sprite_demo_rom audio_sprite_demo_rom vdp_mmio apu_f050 input sd timer_pic'.split()
for case,source in [('F09.6.3',root/'sim/f0963/ahn8_mmu.v'),('F09.6.5',root/'rtl/ahn8_mmu.v')]:
 with tempfile.TemporaryDirectory() as t:
  os.chdir(t)
  shutil.copyfile(source,'ahn8_mmu.v')
  p=Path('ahn8_mmu.v');p.write_text(p.read_text().replace('reg [2:0] state;', '(* fsm_encoding="none" *) reg [2:0] state;').replace('reg [3:0] region;', '(* fsm_encoding="none" *) reg [3:0] region;').replace('reg [12:0] region;', '(* fsm_encoding="none" *) reg [12:0] region;'))
  d=ys.Design()
  ys.run_pass('read_verilog -lib '+' '.join(str(root/'rtl'/('ahn8_'+u+'.v')) for u in units),d)
  ys.run_pass('read_verilog -noautowire ahn8_mmu.v',d)
  ys.run_pass('hierarchy -top ahn8_mmu -chparam PROGRAM_PAGES 1 -chparam ENABLE_AUDIO 1 -chparam ENABLE_EXT_IO 1 -chparam USE_BIOS 0 -chparam VIDEO_DEMO 3 -chparam FRAME_LATCH_LINE 523',d)
  ys.run_pass('synth_gowin -top ahn8_mmu -noiopads '+os.environ.get('MAPPING','-nowidelut'),d)
  ys.run_pass('write_json map.json',d)
  c=collections.Counter(o['type'] for o in json.load(open('map.json'))['modules']['ahn8_mmu']['cells'].values())
  print('RESULT',case,os.environ.get('MAPPING','-nowidelut'),sum(v for k,v in c.items() if k.startswith('LUT')),c['ALU'],sum(v for k,v in c.items() if k.startswith('DFF')),sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),flush=True)
  os.chdir(root)
