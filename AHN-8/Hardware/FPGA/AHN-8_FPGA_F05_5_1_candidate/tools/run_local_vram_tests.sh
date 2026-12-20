#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
VERILATOR="${VERILATOR:-verilator}"
mkdir -p validation
"$VERILATOR" --cc --exe --build -j 4 -CFLAGS -std=c++20 --Mdir build_local --top-module ahn8_vdp_local rtl/ahn8_vdp_local.v sim/local_vram_check.cpp >validation/local_build.log 2>&1
build_local/Vahn8_vdp_local | tee validation/local_test.log
