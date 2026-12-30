# Unique sorted positive base for w=172

This standalone Lean development proves that natural numbers (0<ale ble c<172) with (a^3+b^3+c^3=172^3) must equal ((a,b,c)=(1,135,138)). It proves the binary cube search correct and checks all bounded pairs in the kernel using `decide +kernel`, without a native-checker axiom.

The conic restrictions and sharp mixed-coefficient minimum are in the companion paper; this component proves the literal positive-base uniqueness.

## Reproduction

Use Lean 4.30.0-rc1 and matching pinned Mathlib. Run `LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh`. Independent clean replay: 3 declarations, 6 matching source/import axiom reports; the kernel computation may take about a minute per replay.
