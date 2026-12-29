#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
common=(rtl/ahn8_timer_pic.v rtl/ahn8_alu.v rtl/ahn8_cpu.v rtl/ahn8_slot.v rtl/ahn8_boot_rom.v rtl/ahn8_mmu_diag_rom.v rtl/ahn8_video_demo_rom.v rtl/ahn8_tile_demo_rom.v rtl/ahn8_sprite_demo_rom.v rtl/ahn8_vdp_local.v rtl/ahn8_vdp_mmio.v rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v rtl/ahn8_audio_sprite_demo_rom.v rtl/ahn8_input.v rtl/ahn8_spi.v rtl/ahn8_sd_spi.v rtl/ahn8_sd.v rtl/ahn8_mmu.v rtl/ahn8_memory_system.v rtl/ahn8_mem_arbiter.v rtl/ahn8_mem_cdc.v rtl/ahn8_warm_reset.v rtl/ahn8_psram_engine.v rtl/ahn8_f03_core.v)
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -Wno-fatal -CFLAGS -std=c++20 --top-module debug_memory_integration --Mdir build_debug_mem "${common[@]}" rtl/ahn8_debug_uart.v sim/debug_memory_integration.v sim/debug_memory_integration.cpp
build_debug_mem/Vdebug_memory_integration
