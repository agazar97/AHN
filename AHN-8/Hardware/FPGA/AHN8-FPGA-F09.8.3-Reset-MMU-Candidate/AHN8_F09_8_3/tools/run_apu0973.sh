#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
"${VERILATOR:-verilator}" --cc --exe --build -j 4 -CFLAGS -std=c++20 -Wno-fatal --top-module apu_compare0973 --Mdir build_apu0973 rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v sim/apu_reference_f0970.v sim/apu_compare0973.v sim/apu_compare0973.cpp
build_apu0973/Vapu_compare0973
