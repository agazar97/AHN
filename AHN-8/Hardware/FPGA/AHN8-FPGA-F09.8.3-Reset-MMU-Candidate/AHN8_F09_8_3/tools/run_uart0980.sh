#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++17 -Wno-fatal --top-module ahn8_uart --Mdir build_uart0980 rtl/ahn8_uart.v rtl/ahn8_timer_pic.v sim/uart_check.cpp
build_uart0980/Vahn8_uart
