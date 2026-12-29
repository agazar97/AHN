#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build_arbiter_0940a
sed 's/module ahn8_mem_arbiter(/module ahn8_mem_arbiter_reference(/' sim/f0940/ahn8_mem_arbiter.v >build_arbiter_0940a/reference.v
"${VERILATOR:-verilator}" --binary --timing -j 2 -CFLAGS -std=c++20 --top-module arbiter_0940a_equiv --Mdir build_arbiter_0940a rtl/ahn8_mem_arbiter.v build_arbiter_0940a/reference.v sim/arbiter_0940a_equiv.sv
build_arbiter_0940a/Varbiter_0940a_equiv
