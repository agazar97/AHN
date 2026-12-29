#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module ahn8_mmu -GPROGRAM_PAGES=1 -GENABLE_EXT_IO=1 -GENABLE_SPI=1 --Mdir build_spi0970 rtl/ahn8_{boot_rom,vdp_mmio,apu_f050,sine_rom,timer_pic,input,sd_spi,sd,spi,mmu}.v sim/spi_mmu_check.cpp
build_spi0970/Vahn8_mmu
