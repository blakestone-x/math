# Full all-GPT equal-exclusion theorem, pure-state attainment: author fresh Lean replay PASS

Reviewed manuscript Lee-Wei-de-Wolf-Manna-Bhowmik-Pure-State-Equal-Antidistinguishability-All-Unrestricted-GPTs-Maximal-Simplex-Exact-PSD-Rank-Reviewed-v3-20261225.md SHA 09dc5583dc3e037b4e3568525010b7884bd6f0a8f9a7f1fa3e2708c16613f7be, Theorem 3 (§1A). This module formalizes the entire finite-dimensional geometric/operational equal-antidistinguishability theorem, not only determinant algebra. It works for general nonempty compact subsets of finite-dimensional real normed spaces (hence also the compact convex GPT state sets); no preselected projection, extrema, simplex, barycentric coordinates or normalized measurement is assumed. Continuity of real affine maps on finite-dimensional spaces is standard; the formal operational map is Mathlib's actual ContinuousAffineMap. Its coordinates qualify as unrestricted effects. The matrix/complex quantum specialization (trace-affine extension, PSD rank and tensor construction) is separately prose-reviewed, not formalized by this module.

Actual final proposition from standalone importer:

GPTSimplex.equal_exclusion_iff_dimension.{u_1, u_2} {I : Type u_1} {E : Type u_2} [Fintype I] [DecidableEq I]
  [NormedAddCommGroup E] [NormedSpace ℝ E] (K : Set E) [FiniteDimensional ℝ E] [Nonempty I] (hs : IsCompact K)
  (hne : K.Nonempty) (hc : 2 ≤ Fintype.card I) :
  ((∃ u M, GPTSimplex.EqualExclusion K u M) ↔ Fintype.card I ≤ Module.finrank ℝ ↥(vectorSpan ℝ K) + 1) ∧
    (Fintype.card I ≤ Module.finrank ℝ ↥(vectorSpan ℝ K) + 1 →
      ∃ u M, GPTSimplex.EqualExclusion K u M ∧ ∀ (i : I), u i ∈ Set.extremePoints ℝ K)

The actual definition checked and printed:

EqualExclusion K u M :=
  (∀ i, u i ∈ K) ∧
  (∀ x ∈ K, (∀ i, 0 ≤ M x i ∧ M x i ≤ 1) ∧ ∑ i, M x i = 1) ∧
  ∀ i j, M (u i) j = if i = j then 0 else 1 / (↑(Fintype.card I) - 1)

M is a continuous real affine map E→(I→ℝ), not an arbitrary table, and u is a genuine list of points in K. Module also gives explicit bounded dual B identical to manuscript (absolute value ≤1 everywhere, sum1, identity evaluation, and valid effects (1−B)/(n−1)). Earlier classical maximum-volume simplex method appropriately credited by manuscript; no new priority claim for that geometry.

Proof chain actually compiled: nonzero determinant gives affine barycentric coordinates by inverse matrix multiplication; row replacement exact signed determinant factor by determinant multilinearity; compactness of finite product and continuous absolute determinant yield global maximum; replacing a point by extreme point of the corresponding exposed face preserves determinant exactly (Krein–Milman lemma, exposed extreme inherited by original K); finite induction replaces all points; normalization follows from matrix expansion and row sums; actual affine-independent tuple yields normalized coordinate map using augmented vectors (u_i,1) linearly independent, a linear left inverse, and one-coordinate sum correction; existence of tuple equivalent to numerical finrank using Mathlib maximal independent subset of K, equality of affine spans and finite embedding. Necessity of numerical bound from any actual table by the affine transform 1−(n−1)M mapping u_i to coordinate vertices, which are affinely independent. No placeholder or external assumed conclusion.

Six exact files (durable staging prefix Lee-Wei-de-Wolf-Manna-Bhowmik-All-GPT-Pure-Equal-Exclusion-Lean- plus each filename and date suffix):
- GPTSimplex.lean 19186 B 234396c55e822b468d26c424e629d653dfc6ac7d9e0200f15c6095d94ffcfbea
- Check.lean 616 B c552b8492aadb7e28a7b33577bd0c97fa482b60f17cc664fa38fc342f240a0a2
- build.sh 1633 B a7e8b73aadaa6f3639f65445dc463353a4f90912c52e17f6d221943709a6606c
- lean-toolchain 29 B 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
- lakefile.lean 240 B f1148fb563b8afdb3bfab4e5ab3fcbc7cf218f77a88df417cc7e4c657f7d1af2
- lake-manifest.json 3186 B 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0

Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Wrapper validates all nine pinned dependency heads, copies exact source into fresh temporary object directory, builds source with lean -j1, then runs separate modern module/public import Check.lean in same new directory. Author wrapper and importer EXIT0, proof object SHA 8e4b35fd55cdcc15df01e62d85740bbcfe41be17d9eff1b675f6471dfc5cab3e. Linter only two unused simp arguments and one unused section variable. No sorry, admit, added axioms, or mechanisms that evade checking.

Actual ten source axiom reports:
bary_expand, det_replace, pure_replacement, pure_max_exists, pure_equal_exclusion, normalized_coordinates_of_affineIndependent, pure_equal_exclusion_of_affineIndependent, equal_exclusion_iff_affineIndependent, affineIndependent_tuple_iff_dimension, equal_exclusion_iff_dimension. All exactly [propext, Classical.choice, Quot.sound].
Five separately imported reports: det_replace, pure_replacement, pure_equal_exclusion_of_affineIndependent, affineIndependent_tuple_iff_dimension, equal_exclusion_iff_dimension. All exactly [propext, Classical.choice, Quot.sound].

Reproduce in pinned source checkout: lake exe cache get; chmod +x build.sh; ./build.sh. Alternatively set GPT_SIMPLEX_DEPS to existing exact pinned package directory and LEAN_BIN to executable. Fresh author wrapper actual output ends PASS proof module and standalone importer. Independent public-source rebuild still required; no claim already performed by another worker. No human acceptance or historical priority certification.
