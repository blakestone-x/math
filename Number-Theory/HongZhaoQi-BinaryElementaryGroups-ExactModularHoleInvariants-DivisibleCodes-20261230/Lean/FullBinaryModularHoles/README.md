# Binary modular holes: exact zero and nonzero forcing in Lean

For a sequence of N elements of the elementary binary group of rank r, let `Forces r k a N` mean that every sequence has a nonempty zero-sum subsequence whose length is **not** congruent to a modulo k. This package formalizes the actual finite-sequence statement and the corresponding binary code characterization.

- `HongZhao.lean`: exact numerical forcing thresholds for all nonzero residues.
- `HongZhaoZero.lean`: exact zero-residue threshold for every k ≥ 3 via the shortest divisible-code length, Ward's odd-factor scaling, closed formulas for v₂(k) ≤ 2, and the exact higher-power inverse threshold. In particular, the doubly-even code minimum length is 2d + η(d), with η = 0, 2, 2, 1 for d mod 4 = 0, 1, 2, 3 respectively. For k = 2 and positive rank no finite length forces the zero-residue condition.
- Higher powers of two have an exact coding-theoretic equivalence here, not a new closed numerical formula where shortest divisible-code lengths remain unknown.

Run `build.sh` from this directory with Lean 4.30.0-rc1 and a prebuilt pinned Mathlib checkout at commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Set `LEAN_BIN` and `MATHLIB_ROOT`; see [build receipt](VERIFICATION.md). Ward, Bonisoli and established doubly-even code results are credited in the companion manuscript.

[Mathematical paper and context](../../README.md) · [Integrated replay output](replay.log)
