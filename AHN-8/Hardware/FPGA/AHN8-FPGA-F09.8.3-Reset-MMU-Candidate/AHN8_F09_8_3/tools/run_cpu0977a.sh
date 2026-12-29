#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module cpu_compare0977a --Mdir build_cpu0977a rtl/ahn8_cpu.v rtl/ahn8_alu.v sim/cpu_reference_f0977.v sim/alu_packed_reference_f0977.v sim/cpu_compare0977a.v sim/cpu_compare0977a.cpp
build_cpu0977a/Vcpu_compare0977a
