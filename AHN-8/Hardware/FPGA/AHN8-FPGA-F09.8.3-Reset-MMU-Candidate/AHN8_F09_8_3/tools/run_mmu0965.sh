#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build_mmu0965
sed -e 's/ahn8_mmu/old_ahn8_mmu/g;s/ahn8_program_ram/old_ahn8_program_ram/g' sim/f0963/ahn8_mmu.v >build_mmu0965/old_mmu.v
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module mmu_compare0965 --Mdir build_mmu0965 rtl/ahn8_{slot,boot_rom,vdp_mmio,apu_f050,sine_rom,timer_pic,input,sd_spi,sd,mmu}.v build_mmu0965/old_mmu.v sim/{mmu_compare0965.sv,mmu_compare0965.cpp}
build_mmu0965/Vmmu_compare0965
