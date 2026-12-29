#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module mmu_compare --Mdir build_mmu17 rtl/ahn8_{slot,boot_rom,vdp_mmio,apu_f050,sine_rom,timer_pic,input,sd_spi,sd,mmu}.v sim/{timer_pic_reference_f0616.v,mmu_reference_f0616.v,mmu_compare.sv,mmu_compare.cpp}
build_mmu17/Vmmu_compare
