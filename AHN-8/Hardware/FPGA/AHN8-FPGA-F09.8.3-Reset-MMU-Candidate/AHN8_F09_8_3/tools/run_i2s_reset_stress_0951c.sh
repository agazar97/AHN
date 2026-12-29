#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 -Wno-fatal --Mdir build_i2s_reset_stress_0951c --top-module i2s_compare_0951c rtl/ahn8_i2s_link.v sim/i2s_reference_f0951b.v sim/i2s_compare_0951c.v sim/i2s_reset_stress_0951c.cpp
build_i2s_reset_stress_0951c/Vi2s_compare_0951c
