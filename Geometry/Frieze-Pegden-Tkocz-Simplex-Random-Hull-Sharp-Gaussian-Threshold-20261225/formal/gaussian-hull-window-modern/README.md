# Full Gaussian critical window for uniform random simplex hulls — Lean 4.30

**Independent public-source rebuild and standalone theorem import passed.** All 31 proof modules were rebuilt independently from the immutable public commit 7768f3e110866d77dab9b1baab6874b4510363b5 with fresh proof objects and all nine locked dependency checkout revisions verified. Original legacy import-only command was interrupted after 2m42s without output; changing only its header to modern module syntax (module and public import) gave a separate import-only EXIT 0 against those freshly built objects. The checker header and checksum are now updated to that exact successful variant. All 85 source and 3 final imported axiom reports are standard only. No theorem source changed; no fresh dependency download or GitHub CI run is claimed.

For N(m) with log N(m) = γm + t√m + o(√m), the expected relative volume missed by the convex hull of N(d+1) independent uniform points in a d-dimensional simplex converges to

    1 − Φ_(0, π²/6−1)(t).

This is the actual uniform affine-chart probability measure, actual iid sampling and actual convex hull. The exact theorem uses m=d+1 barycentric coordinates (the corresponding asymptotic window is equivalent using d). It does not assert an almost-sure or in-probability limit of random volume, nor a convergence rate. Novelty is provisional; formal checking is not external review or priority evidence.

- [Final two propositions and proof](FPTGaussianHullWindow.lean)
- [Exact variance proof](FPTGaussianVariance430V4.lean)
- [Independent source replay receipt](independent-replay.md)
- [Fresh public source and modern standalone import replay](public-source-replay.md)
- [Author source replay receipt](author-replay.md)
- [Source hashes](SOURCE-SHA256SUMS)
- [Dependency lock](lake-manifest.json), [toolchain](lean-toolchain)
- [Compilation order](compile-order.txt), [reproduction wrapper](build.sh)
- [Separate import-only check](FPTIndependentFinalImport.lean)

The final two theorems are FPT.normalized_exp_hull_gaussian_window and FPT.uniform_chart_expected_missing_gaussian_window. Their sole reported axioms are propext, Classical.choice and Quot.sound. The exact variance theorem is FPTGaussian.unitExpCostVariance_exact.

For a reproduction, obtain a built Mathlib checkout at a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a). The dependency lock records the package revisions. Set MATHLIB_ROOT to that checkout and LEAN_BIN to the pinned lean executable, then run bash build.sh. The wrapper follows tested compilation order, creates fresh proof objects, and performs the separate import check; The underlying public wrapper rebuilt all 31 modules; the corrected modern header separately passed the standalone import check. The corrected wrapper as a single uninterrupted process has not been rerun. Dependencies can also be supplied through correctly pinned cache directories. No author proof object is needed.
