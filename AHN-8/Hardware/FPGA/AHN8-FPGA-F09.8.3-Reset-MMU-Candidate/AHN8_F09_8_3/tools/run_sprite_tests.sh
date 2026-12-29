#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
VERILATOR="${VERILATOR:-verilator}"
mkdir -p validation
common=(rtl/ahn8_timer_pic.v rtl/ahn8_alu.v rtl/ahn8_cpu.v rtl/ahn8_slot.v rtl/ahn8_boot_rom.v rtl/ahn8_mmu_diag_rom.v rtl/ahn8_video_demo_rom.v rtl/ahn8_tile_demo_rom.v rtl/ahn8_sprite_demo_rom.v rtl/ahn8_vdp_local.v rtl/ahn8_vdp_mmio.v rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v rtl/ahn8_audio_sprite_demo_rom.v rtl/ahn8_input.v rtl/ahn8_spi.v rtl/ahn8_sd_spi.v rtl/ahn8_sd.v rtl/ahn8_mmu.v rtl/ahn8_memory_system.v rtl/ahn8_mem_arbiter.v rtl/ahn8_mem_cdc.v rtl/ahn8_warm_reset.v rtl/ahn8_psram_engine.v rtl/ahn8_f03_core.v rtl/ahn8_video_line_cdc.v rtl/ahn8_vdp_bitmap_scanout.v rtl/ahn8_f04_video_core.v rtl/ahn8_tmds_encoder.v)
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_sprite -GTILE_DEMO=2 --top-module ahn8_f042_test_top "${common[@]}" sim/ahn8_f042_test_top.v sim/sprite_integration_check.cpp >validation/sprite_build.log 2>&1
build_sprite/Vahn8_f042_test_top | tee validation/sprite_test.log
build_sprite/Vahn8_f042_test_top 42 28 45 3 | tee validation/sprite_stress_test.log
build_sprite/Vahn8_f042_test_top 42 28 45 10 | tee validation/sprite_stress10_test.log
