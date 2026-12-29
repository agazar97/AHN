#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
exe="$(mktemp)"
trap 'rm -f "$exe"' EXIT
iverilog -g2012 -DAHN8_DSP_BEHAVIORAL -DAHN8_TIMER_LANE_SIM -s timer_pic_equivalence_tb -o "$exe" rtl/ahn8_timer_pic.v sim/timer_pic_reference_f0613.v sim/timer_pic_reference_f060.v sim/timer_pic_equivalence_tb.v
vvp "$exe"
