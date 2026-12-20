#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
VERILATOR="${VERILATOR:-verilator}"
mkdir -p validation
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_vdp --top-module ahn8_vdp_mmio rtl/ahn8_vdp_mmio.v sim/vdp_mmio_check.cpp >validation/vdp_build.log 2>&1
build_vdp/Vahn8_vdp_mmio | tee validation/vdp_test.log
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_line --top-module ahn8_video_line_cdc rtl/ahn8_video_line_cdc.v sim/line_cdc_check.cpp >validation/line_build.log 2>&1
{ build_line/Vahn8_video_line_cdc 10 9; build_line/Vahn8_video_line_cdc 3 2; build_line/Vahn8_video_line_cdc 3 7; } | tee validation/line_test.log
