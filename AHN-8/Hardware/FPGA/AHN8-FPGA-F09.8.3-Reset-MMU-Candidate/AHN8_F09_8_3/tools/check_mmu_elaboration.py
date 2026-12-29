"""Elaborate production memory-system configuration without implicit nets."""
from pathlib import Path
import os
os.chdir(Path(__file__).resolve().parents[1])
from pyosys import libyosys as ys
d=ys.Design()
units='memory_system mmu input apu_f050 alu cpu slot boot_rom mmu_diag_rom video_demo_rom tile_demo_rom sprite_demo_rom audio_sprite_demo_rom vdp_mmio sine_rom timer_pic sd_spi sd spi'.split()
ys.run_pass('read_verilog -noautowire '+' '.join('rtl/ahn8_'+u+'.v' for u in units),d)
ys.run_pass('hierarchy -check -top ahn8_memory_system -chparam PROGRAM_PAGES 1 -chparam ENABLE_AUDIO 1 -chparam ENABLE_EXT_IO 1 -chparam ENABLE_SPI 1 -chparam USE_BIOS 0 -chparam VIDEO_DEMO 3 -chparam FRAME_LATCH_LINE 523',d)
ys.run_pass('proc; flatten; opt_clean; check -assert',d)
print('PASS strict no-implicit-net SoC elaboration and driver check')
