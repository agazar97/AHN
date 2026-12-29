#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build_input
cc -std=c11 -O2 -Wall -Wextra -Werror -c pico/bridge.c -o build_input/bridge.o
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 -Wno-fatal --top-module ahn8_mmu -GPROGRAM_PAGES=1 --Mdir build_input rtl/ahn8_{boot_rom,vdp_mmio,apu_f050,sine_rom,timer_pic,input,sd_spi,sd,mmu}.v sim/input_mmu_check.cpp -LDFLAGS bridge.o
build_input/Vahn8_mmu
