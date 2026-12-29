#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 -Wno-fatal --Mdir build_i2s_reset_stress_0961 --top-module i2s_compare_0961 rtl/ahn8_i2s_link.v sim/i2s_reference_f0960.v sim/i2s_compare_0961.v sim/i2s_reset_stress_0961.cpp
build_i2s_reset_stress_0961/Vi2s_compare_0961
