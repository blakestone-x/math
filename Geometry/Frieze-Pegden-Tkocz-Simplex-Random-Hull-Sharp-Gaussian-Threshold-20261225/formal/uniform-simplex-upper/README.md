# Full sharp upper threshold for actual uniform simplex samples — Lean-checked from fresh public sources

The final three exact source modules were independently compiled successfully, after verification of all 24 previously independently rebuilt prerequisite modules. The complete 27-module theorem chain establishes the original sharp upper threshold: for every fixed δ>0, if N(d)≥exp((γ+δ)d) eventually, the expected relative uniform simplex mass missed by the actual convex hull of N(d) iid points tends to zero. γ is the exact Euler–Mascheroni constant from Mathlib.

- [Exact theorem](FPTUniformHullTransfer.lean): `FPT.uniform_chart_expected_missing_mass_upper_dimension`.
- [Actual uniform probability law](FPTIntrinsicUniform.lean): d! times coordinate Lebesgue on the open simplex pushed forward by z↦(1−Σz,z). Its identification with normalized independent exponential variables is proved, not assumed. Usual intrinsic normalized affine-volume interpretation follows from the constant affine Jacobian; no separate Lean Hausdorff measure-library comparison is claimed.
- [Product density and scaling](FPTProductLebesgueDensity.lean), [exact author manifest](author-manifest.md), [independent replay](independent-replay.md), and [reproduction recipe](build.sh).

Only standard axioms propext, Classical.choice, Quot.sound occur in the reported final theorem. No placeholder or custom axioms. The theorem is kernel-checked in separate local source replay and a fresh immutable public checkout with zero previous proof objects. All 27 modules compiled end-to-end, using only a pinned already-installed Mathlib package cache and exact manifest; no proof objects were reused. [Public replay receipt](public-clean-replay.md). Lower threshold is credited prior. The Gaussian critical-window profile remains a prose-audited result, not a formal claim. No external human review or established novelty priority.

Initialize the pinned Mathlib using the exact [dependency manifest](../pointwise-depth/lake-manifest.json) as described there, then run bash build.sh from this directory; it rebuilds all 27 modules and checks the final imported theorem.
