#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 --top-module scanout_compare --Mdir build_scan18 rtl/ahn8_vdp_bitmap_scanout.v sim/scanout_reference_f0617.v sim/scanout_compare.sv sim/scanout_compare.cpp
build_scan18/Vscanout_compare
