# Tripod × line tangential Minty counterexample in Lean

The concrete tripod-product counterexample is represented by an actual complete proper metric space, including extended geodesics, the CAT(0) midpoint CN inequality, and a dependent tangent bundle. The construction proves monotonicity of three specified graph pairs, excludes every candidate resolvent point, then extends the seed to a maximal monotone graph by Zorn's lemma. The combined theorem `TripodMinty.proper_tripod_Minty_failure` states these properties together.

The local metric-germ formulas give the exact tangent polarization and logarithm distances. The identification with the standard Alexandrov tangent-cone completion and midpoint characterization is explained mathematically in the companion paper, rather than imported as an abstract Mathlib CAT(0) interface. The smooth hyperbolic-plane × line construction is separate from this module.

[Source](TripodMinty.lean) · [Build and checks](build.sh) · [Supporting records](VERIFICATION.md) · [Mathematical paper](../../README.md)
