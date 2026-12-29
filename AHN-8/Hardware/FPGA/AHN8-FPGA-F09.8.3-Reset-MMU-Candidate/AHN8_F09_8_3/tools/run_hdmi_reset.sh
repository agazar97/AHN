#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mapfile -t rtl < <(grep -o 'rtl/[^"]*\.v"' AHN8_F09_8_3.gprj | tr -d '"' | grep -v 'ahn8_video_pll.v')
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -Wno-fatal -CFLAGS -std=c++20 --top-module hdmi_reset_probe --Mdir build_hdmi_reset "${rtl[@]}" sim/hdmi_reset_probe.sv sim/hdmi_reset_check.cpp
build_hdmi_reset/Vhdmi_reset_probe
