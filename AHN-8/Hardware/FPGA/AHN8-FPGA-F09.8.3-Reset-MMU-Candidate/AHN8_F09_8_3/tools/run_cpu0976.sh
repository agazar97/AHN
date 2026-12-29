#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module cpu_compare0976 --Mdir build_cpu0976 rtl/ahn8_cpu.v rtl/ahn8_alu.v sim/cpu_reference_f0975.v sim/alu_reference_f0975.v sim/cpu_compare0976.v sim/cpu_compare0976.cpp
build_cpu0976/Vcpu_compare0976
