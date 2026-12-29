#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 --top-module cpu_compare --Mdir build_cpu16 rtl/ahn8_cpu.v rtl/ahn8_alu.v sim/cpu_reference_f0615.v sim/cpu_compare.v sim/cpu_compare.cpp
build_cpu16/Vcpu_compare
