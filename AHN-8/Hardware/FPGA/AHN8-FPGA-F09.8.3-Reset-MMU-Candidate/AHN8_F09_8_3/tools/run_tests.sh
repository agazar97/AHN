#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
VERILATOR="${VERILATOR:-verilator}"
mkdir -p validation
build(){ local dir=$1 top=$2;shift 2; "$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir "$dir" --top-module "$top" "$@" >"validation/${dir}_build.log" 2>&1; }
build build_engine ahn8_psram_engine rtl/ahn8_psram_engine.v sim/engine_check.cpp
build_engine/Vahn8_psram_engine | tee validation/engine_test.log
common=(rtl/ahn8_timer_pic.v rtl/ahn8_alu.v rtl/ahn8_cpu.v rtl/ahn8_slot.v rtl/ahn8_boot_rom.v rtl/ahn8_mmu_diag_rom.v rtl/ahn8_video_demo_rom.v rtl/ahn8_tile_demo_rom.v rtl/ahn8_sprite_demo_rom.v rtl/ahn8_vdp_local.v rtl/ahn8_vdp_mmio.v rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v rtl/ahn8_audio_sprite_demo_rom.v rtl/ahn8_input.v rtl/ahn8_spi.v rtl/ahn8_sd_spi.v rtl/ahn8_sd.v rtl/ahn8_mmu.v rtl/ahn8_memory_system.v rtl/ahn8_mem_arbiter.v rtl/ahn8_mem_cdc.v rtl/ahn8_warm_reset.v rtl/ahn8_psram_engine.v rtl/ahn8_f03_core.v)
build build_core ahn8_f03_core -GPROGRAM_PAGES=1 -GENABLE_EXT_IO=1 -GENABLE_SPI=1 "-GBIST_LAST_LINE=19'h01fff" "${common[@]}" sim/core_check.cpp
{ build_core/Vahn8_f03_core 10 7 1; build_core/Vahn8_f03_core 3 2 0; build_core/Vahn8_f03_core 3 2 1; build_core/Vahn8_f03_core 7 10 3; } | tee validation/core_test.log
