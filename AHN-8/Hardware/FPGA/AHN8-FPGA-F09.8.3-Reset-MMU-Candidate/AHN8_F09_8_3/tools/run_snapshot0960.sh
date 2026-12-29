#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build_snapshot0960
# Only shorten the BIST in this differential bench. The engine regression
# in run_tests.sh still clears and verifies the entire 8 MiB.
sed -e 's/\[1:0\] ip_calib,ip_rd_valid/[1:0] ip_calib,ip_rd_valid,ip_ready/' \
    -e "s/\.ip_ready(2'b11)/.ip_ready(ip_ready)/" \
    -e "s/ahn8_psram_engine #(/ahn8_psram_engine #(.LAST_LINE(19'd31),/" \
    sim/map_memory_direct.v >build_snapshot0960/pair.v
sed -e 's/map_memory/old_map_memory/g;s/ahn8_/old_ahn8_/g' \
    -e 's/,.DIRECT_LINE(1)//' build_snapshot0960/pair.v >build_snapshot0960/old.v
for unit in psram_engine mem_cdc tmds_encoder apu_f050;do
 ref=sim/f0800
 if [[ "$unit" == apu_f050 ]]; then ref=sim/f0951c; fi
 if [[ "$unit" == psram_engine || "$unit" == mem_cdc ]]; then ref=sim/f0950a; fi
 sed "s/module ahn8_$unit/module old_ahn8_$unit/" "$ref/ahn8_$unit.v" >>build_snapshot0960/old.v
done
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 -Wno-fatal --top-module opt81_compare --Mdir build_snapshot0960 \
 rtl/ahn8_{psram_engine,mem_cdc,tmds_encoder,apu_f050,sine_rom}.v build_snapshot0960/{pair,old}.v sim/opt81_compare0960.sv sim/opt81_compare.cpp
build_snapshot0960/Vopt81_compare
