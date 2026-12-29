#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --binary --timing -Wno-fatal -j 3 -CFLAGS -std=c++20 --Mdir build_timer --top-module timer_pic_equivalence_tb rtl/ahn8_timer_pic.v sim/timer_pic_reference_f0613.v sim/timer_pic_reference_f060.v sim/timer_pic_equivalence_tb.v
build_timer/Vtimer_pic_equivalence_tb
