#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
VERILATOR="${VERILATOR:-verilator}"
mkdir -p validation
"$VERILATOR" --cc --exe --build -j 4 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_video --top-module ahn8_f04_video_core rtl/ahn8_tmds_encoder.v rtl/ahn8_f04_video_core.v sim/video_check.cpp >validation/video_build.log 2>&1
build_video/Vahn8_f04_video_core | tee validation/video_test.log
