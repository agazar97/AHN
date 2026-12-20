# AHN-8 Studio v2.1.0-beta.2
M8C.6.2 | 2026-12-17 | Portable Windows x64 beta
- Native IEEE binary32 float and binary64 double, on unchanged ISA v1.0.
- Arithmetic, ordered/unordered comparisons, signed zero, infinity, canonical quiet NaN, gradual underflow and round-to-nearest-even.
- Mixed integer/float/double conversions, arguments, returns, local/global/aggregate storage, separate typed objects, float.h and Studio syntax coloring/debugger.
- C - Floating point demo, 70-unit displacement, 22.5 final speed, single/double one-third, large double and special values. Main returns 42.
- Native integer-only runtime family ahn8_softfloat.c selected only when required. Existing integer ABI, BIOS and system software unchanged.
- 13,624 native differential arithmetic/comparison/conversion results passing at O0 and O1; all original managed regression suites passed. All solution projects build with zero warnings/errors.
- Fixed rounding mode; no long double, hex floating literals, fenv, math.h functions, printf or O2/O3/Os. Out-of-range float-to-integer casts return zero as a target extension.
- Native physical FPGA and Windows testing remain pending; this is a cross-published portable beta, not an installer. See M8C6.2-FLOATING-POINT.md, the associated reference PDF and validation log.
