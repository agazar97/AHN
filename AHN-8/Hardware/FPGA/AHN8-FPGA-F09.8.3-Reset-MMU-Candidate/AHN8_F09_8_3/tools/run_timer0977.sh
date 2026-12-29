#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --binary --timing -Wno-fatal -j 3 -CFLAGS -std=c++20 --Mdir build_timer0977 --top-module timer_compare0977_tb rtl/ahn8_timer_pic.v sim/timer_pic_reference_f0976.v sim/timer_compare0977_tb.v
build_timer0977/Vtimer_compare0977_tb
