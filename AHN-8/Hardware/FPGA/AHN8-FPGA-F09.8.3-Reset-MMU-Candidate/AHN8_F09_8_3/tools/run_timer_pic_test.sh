#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
iverilog -g2012 -DAHN8_DSP_BEHAVIORAL -DAHN8_TIMER_LANE_SIM -s timer_pic_tb -o /tmp/ahn8_timer_pic_tb rtl/ahn8_timer_pic.v sim/timer_pic_tb.v
vvp /tmp/ahn8_timer_pic_tb
