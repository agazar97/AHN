#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
build_link_test(){
 local top="$1"
 shift
 "${VERILATOR:-verilator}" --cc --exe --build -j 3 -CFLAGS -std=c++20 -Wno-fatal --Mdir "build_$top" --top-module "$top" rtl/ahn8_i2s_link.v "$@"
 "build_$top/V$top"
}
build_link_test i2s_compare sim/i2s_reference_f0614.v sim/i2s_compare.v sim/i2s_compare.cpp
build_link_test ahn8_i2s_link sim/i2s_check.cpp
build_link_test ahn8_audio_link_test_top rtl/ahn8_apu_f050.v rtl/ahn8_sine_rom.v sim/ahn8_audio_link_test_top.v sim/audio_link_check.cpp
