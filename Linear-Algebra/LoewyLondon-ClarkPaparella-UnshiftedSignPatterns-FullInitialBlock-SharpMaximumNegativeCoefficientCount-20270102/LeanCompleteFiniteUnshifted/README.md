# Exact finite unshifted sign patterns of ordinary nonnegative-matrix polynomial preservers

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/8f815873abec47ba48f61fe936b418883dea5151/Linear-Algebra/LoewyLondon-ClarkPaparella-UnshiftedSignPatterns-FullInitialBlock-SharpMaximumNegativeCoefficientCount-20270102/proof.md), Theorem 1 and Corollary 2. This package proves both finite results by a direct alternative elementary per-walk domination proof, without invoking any assumed convex characterization. The entire-series extension Theorem 3 is not formalized here.

`LL.Preserver V p` uses actual Mathlib `Polynomial ℝ`, `Matrix V V ℝ` and `Polynomial.aeval` (ordinary powers, not entrywise powers), quantified over every real entrywise nonnegative matrix. `LL.SignPattern E F p` prescribes exactly the positive and negative coefficient sets, so outside both sets all coefficients vanish.

Main literal results:
* `LL.exact_sign_pattern`: for every n>0 and disjoint finite sets E,F with all degrees 0,...,n−1 in E, existence of a preserver having exactly these signs is equivalent to every m in F and every positive modulus l≤n admitting a larger e in E congruent to m modulo l.
* `LL.exact_sign_pattern_prescribed`: the same equivalence with arbitrary strictly positive magnitudes prescribed in advance on E.
* `LL.sharp_maximum_count`: for every n>0, d≥0, all preservers of degree at most d have at most d+1−2n negative coefficients (natural subtraction, hence max(0,d+1−2n)); one attains this bound with degree exactly d.
* `LL.all_middle_signs_exact_degree`: every choice of middle signs with both full positive boundary blocks, disjoint sign sets, and no degrees above d is realizable at degree exactly d for d≥2n.

The alternative proof is useful independently. A walk whose visited vertices admit a short closed walk with product greater than one is dominated by the same walk with sufficiently many repetitions of that closed walk inserted, with a positive prescribed length guaranteed by the residue law. Otherwise each short closed walk through a visited vertex has product at most one. The proved recursive loop erasure preserves endpoints, visits only original vertices, and never decreases the product, eventually leaving a simple path of length less than n. This covers zeros and loops directly, without positivity approximation. The actual finite walk expansion of ordinary matrix powers gives the uniform bound n^m times the sum of positive powers (`LL.power_bound`), enabling simultaneous negative coefficient magnitudes while keeping arbitrary positive ones fixed. The necessity proof constructs the actual isolated/padded weighted cycle matrix of any l≤n and computes its ordinary matrix powers. Elementary finite scalar inequalities prove a positive term must occur on both sides of a negative term in the selected residue class. The closed-form negative count and simultaneous intermediate signs then follow from the exact arithmetic last-block residue construction.

Direct source execution exited 0 with 42 axiom reports, all standard only and no warnings. The supplied independent build compiles the source and fresh import, verifies exact file hashes, compares reports byte-for-byte, and rejects forbidden axiom/warning markers.

Toolchain: Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
