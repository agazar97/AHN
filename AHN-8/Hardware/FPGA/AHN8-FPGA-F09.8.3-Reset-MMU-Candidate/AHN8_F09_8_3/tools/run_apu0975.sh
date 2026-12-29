#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module apu_compare0975 --Mdir build_apu0975 rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v sim/apu_reference_f0973.v sim/apu_compare0975.v sim/apu_compare0975.cpp
build_apu0975/Vapu_compare0975
