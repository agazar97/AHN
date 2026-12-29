#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
VERILATOR="${VERILATOR:-verilator}"
mkdir -p validation
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_apu --top-module ahn8_apu_f050 rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v sim/apu_check.cpp >validation/apu_build.log 2>&1
build_apu/Vahn8_apu_f050 | tee validation/apu_test.log
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_i2s --top-module ahn8_i2s_link rtl/ahn8_i2s_link.v sim/i2s_check.cpp >validation/i2s_build.log 2>&1
build_i2s/Vahn8_i2s_link | tee validation/i2s_test.log
common=(rtl/ahn8_timer_pic.v rtl/ahn8_alu.v rtl/ahn8_cpu.v rtl/ahn8_slot.v rtl/ahn8_boot_rom.v rtl/ahn8_mmu_diag_rom.v rtl/ahn8_video_demo_rom.v rtl/ahn8_tile_demo_rom.v rtl/ahn8_sprite_demo_rom.v sim/audio_sprite_demo_reference.v rtl/ahn8_vdp_local.v rtl/ahn8_vdp_mmio.v rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v rtl/ahn8_input.v rtl/ahn8_spi.v rtl/ahn8_sd_spi.v rtl/ahn8_sd.v rtl/ahn8_mmu.v rtl/ahn8_memory_system.v rtl/ahn8_mem_arbiter.v rtl/ahn8_mem_cdc.v rtl/ahn8_warm_reset.v rtl/ahn8_psram_engine.v rtl/ahn8_f03_core.v rtl/ahn8_video_line_cdc.v rtl/ahn8_vdp_bitmap_scanout.v rtl/ahn8_f04_video_core.v rtl/ahn8_tmds_encoder.v)
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_audio_sprite -GTILE_DEMO=2 -GENABLE_AUDIO=1 --top-module ahn8_f042_test_top "${common[@]}" sim/ahn8_f042_test_top.v sim/audio_sprite_integration_check.cpp >validation/audio_sprite_build.log 2>&1
build_audio_sprite/Vahn8_f042_test_top | tee validation/audio_sprite_test.log
build_audio_sprite/Vahn8_f042_test_top 42 28 45 10 | tee validation/audio_sprite_stress_test.log
c++ -O2 sim/envelope_division_check.cpp -o build_apu/envelope_division_check
build_apu/envelope_division_check | tee validation/envelope_division_test.log
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_audio_link --top-module ahn8_audio_link_test_top rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v rtl/ahn8_i2s_link.v sim/ahn8_audio_link_test_top.v sim/audio_link_check.cpp >validation/audio_link_build.log 2>&1
build_audio_link/Vahn8_audio_link_test_top | tee validation/audio_link_test.log
