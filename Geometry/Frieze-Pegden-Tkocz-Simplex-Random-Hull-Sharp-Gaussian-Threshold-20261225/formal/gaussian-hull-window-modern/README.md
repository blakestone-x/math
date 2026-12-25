# Full Gaussian critical window for uniform random simplex hulls — Lean 4.30

**Actual author and independent Lean source compilation passed.** 31 proof modules in the integrated dependency chain: 27 new modules independently rebuilt from exact source in a fresh proof-object directory; four earlier independent CLT modules reused only after exact source and object hash verification. The independent final source itself compiled and printed standard axioms only. The separate import-only process was interrupted after more than 2.5 minutes without output (exit 130, no Lean diagnostic); no import-only PASS is claimed; no fresh public-checkout build or GitHub CI success is claimed. Pinned installed Mathlib dependencies were reused.

For N(m) with log N(m) = γm + t√m + o(√m), the expected relative volume missed by the convex hull of N(d+1) independent uniform points in a d-dimensional simplex converges to

    1 − Φ_(0, π²/6−1)(t).

This is the actual uniform affine-chart probability measure, actual iid sampling and actual convex hull. The exact theorem uses m=d+1 barycentric coordinates (the corresponding asymptotic window is equivalent using d). It does not assert an almost-sure or in-probability limit of random volume, nor a convergence rate. Novelty is provisional; formal checking is not external review or priority evidence.

- [Final two propositions and proof](FPTGaussianHullWindow.lean)
- [Exact variance proof](FPTGaussianVariance430V4.lean)
- [Independent source replay receipt](independent-replay.md)
- [Author source replay receipt](author-replay.md)
- [Source hashes](SOURCE-SHA256SUMS)
- [Dependency lock](lake-manifest.json), [toolchain](lean-toolchain)
- [Compilation order](compile-order.txt), [reproduction wrapper](build.sh)
- [Separate import-only check](FPTIndependentFinalImport.lean)

The final two theorems are FPT.normalized_exp_hull_gaussian_window and FPT.uniform_chart_expected_missing_gaussian_window. Their sole reported axioms are propext, Classical.choice and Quot.sound. The exact variance theorem is FPTGaussian.unitExpCostVariance_exact.

For a reproduction, obtain a built Mathlib checkout at a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a). The dependency lock records the package revisions. Set MATHLIB_ROOT to that checkout and LEAN_BIN to the pinned lean executable, then run bash build.sh. The wrapper follows tested compilation order, creates fresh proof objects, and performs the separate import check; this packaged wrapper itself has not yet been executed end-to-end from the public checkout. Dependencies can also be supplied through correctly pinned cache directories. No author proof object is needed.
