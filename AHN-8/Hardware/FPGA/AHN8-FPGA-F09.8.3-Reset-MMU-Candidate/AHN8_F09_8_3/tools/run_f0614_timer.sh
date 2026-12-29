#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --binary --timing -j 2 -Wno-fatal -CFLAGS -std=c++20 --Mdir build_reg --top-module timer_pic_tb rtl/ahn8_timer_pic.v sim/timer_pic_tb.v
build_reg/Vtimer_pic_tb
bash tools/run_f0611_timer.sh
