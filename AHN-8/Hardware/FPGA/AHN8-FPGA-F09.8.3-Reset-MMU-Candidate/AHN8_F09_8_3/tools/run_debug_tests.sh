#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 2 -Wall -CFLAGS '-std=c++20' --top-module ahn8_debug_uart --Mdir build_debug rtl/ahn8_debug_uart.v sim/debug_uart_check.cpp
build_debug/Vahn8_debug_uart
"${VERILATOR:-verilator}" --cc --exe --build -j 2 -Wno-fatal -CFLAGS '-std=c++20' --top-module ahn8_cpu --Mdir build_debug_cpu rtl/ahn8_cpu.v rtl/ahn8_alu.v sim/debug_cpu_boundary.cpp
build_debug_cpu/Vahn8_cpu
