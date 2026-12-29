#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build_gain
# Extract the exact divider from the candidate for direct arithmetic tests.
{
 echo 'module gain_test(input wire clk,input wire signed [32:0] product,output wire signed [17:0] result);'
 sed -n '/wire signed .* gain_hi=/,/wire signed .* gain=/p' rtl/ahn8_apu_f050.v
 echo 'assign result=gain; endmodule'
} >build_gain/gain_test.v
"${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 --top-module gain_test --Mdir build_gain build_gain/gain_test.v sim/gain_check.cpp
build_gain/Vgain_test
