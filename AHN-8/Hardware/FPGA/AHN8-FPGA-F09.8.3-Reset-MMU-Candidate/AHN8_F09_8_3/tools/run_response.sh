#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --binary --timing -j 3 -CFLAGS -std=c++20 --Mdir build_response --top-module response_tb rtl/ahn8_mem_arbiter.v rtl/ahn8_mem_cdc.v sim/response_tb.sv
build_response/Vresponse_tb
