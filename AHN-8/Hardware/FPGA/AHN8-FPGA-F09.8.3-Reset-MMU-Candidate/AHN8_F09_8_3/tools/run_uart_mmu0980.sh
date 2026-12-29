#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++17 -Wno-fatal --top-module ahn8_mmu -GPROGRAM_PAGES=1 -GENABLE_EXT_IO=1 -GENABLE_SPI=1 -GENABLE_UART=1 --Mdir build_uart_mmu0980 rtl/ahn8_{boot_rom,vdp_mmio,apu_f050,sine_rom,timer_pic,input,sd_spi,sd,spi,uart,mmu}.v sim/uart_mmu_check.cpp
build_uart_mmu0980/Vahn8_mmu
