# Formal path decomposition of the packing-color reduction schema

A general constructive spine-gluing theorem builds literal finite indexed path-decomposition bags for attached components, checking vertex and edge coverage, interval contiguity, and exact bag-size bounds. The recursive construction schema then gives the width sequence 2, 3, 4 and 5, including the marked-leaf depth-two star, arbitrary root handles, and the exceptional star promotion.

This supplies machine-checked structural mathematics for the [Packing Coloring Question 14 note](../../README.md). Matching the original Fiala–Golovach parameter choices and its packing-coloring equivalence remains in the paper; no formal NP-hardness claim.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
