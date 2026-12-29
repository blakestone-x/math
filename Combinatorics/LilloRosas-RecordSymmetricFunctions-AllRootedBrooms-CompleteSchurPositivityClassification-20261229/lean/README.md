# Lean 4 all-stem negative boundary arithmetic

Kernel-checked actual factorial weights, their positivity and discrete convexity, the exact sign and near-sign weighted sums, their recurrence and negativity (odd leaf count b≥3, width L≥2; even leaf count b≥2, width L≥3). The 29 declarations include literal `odd_boundary_exact` and `even_boundary_exact`; the latter uses an alternative shorter convex-difference proof.

Root compiled and reimported with pinned Lean 4.30.0-rc1 and Mathlib using `LEAN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. All 58 reports standard axioms or fewer, no warnings, admissions or native_decide. The symmetric-function/Pieri/character identification and positive-family classification are prose in the manuscript; this is full negative boundary arithmetic, not full Schur positivity formalization.
