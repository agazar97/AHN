#!/usr/bin/env bash
# Requires Icarus Verilog and a compatible Gowin simulation library file that
# defines ALU54D. Use another supported simulator if that library needs it.
set -euo pipefail
cd "$(dirname "$0")/.."
: "${GOWIN_PRIM_SIM:?Set GOWIN_PRIM_SIM to the Gowin primitive simulation source defining ALU54D}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
"${IVERILOG:-iverilog}" -g2012 -s dsp_vendor0977_tb -o "$tmp/tb" "$GOWIN_PRIM_SIM" rtl/ahn8_timer_pic.v sim/dsp_vendor0977_tb.v
"${VVP:-vvp}" "$tmp/tb"
