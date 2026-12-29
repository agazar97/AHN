#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build_mmu0962
for unit in mmu input apu_f050;do
 sed -e 's/ahn8_mmu/old_ahn8_mmu/g;s/ahn8_program_ram/old_ahn8_program_ram/g;s/ahn8_input/old_ahn8_input/g;s/ahn8_apu_f050/old_ahn8_apu_f050/g' "sim/f0961/ahn8_$unit.v" >"build_mmu0962/old_$unit.v"
done
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module mmu_compare0962 --Mdir build_mmu0962 rtl/ahn8_{slot,boot_rom,vdp_mmio,apu_f050,sine_rom,timer_pic,input,sd_spi,sd,mmu}.v build_mmu0962/old_{mmu,input,apu_f050}.v sim/{mmu_compare0962.sv,mmu_compare0962.cpp}
build_mmu0962/Vmmu_compare0962
