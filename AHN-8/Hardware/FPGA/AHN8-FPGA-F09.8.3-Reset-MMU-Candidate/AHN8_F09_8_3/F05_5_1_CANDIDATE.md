# F05.5.1 candidate
Based on F05.4.4a. Only functional RTL change: sprite row/column flip arithmetic in rtl/ahn8_vdp_bitmap_scanout.v, replaced with XOR masks. Exhaustive mathematical check: 64 combinations per axis (all four-bit coordinates, sizes and flip flags), zero mismatches. No HDL simulation or Gowin build performed. No intended latency or interface changes. F05.4.4a remains fallback.
