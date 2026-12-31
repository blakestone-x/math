# Mathematical and source audit

## Exact results
- Negative answer to MST 2019 §6 Problem 5 for uniform positive zero-range memoryless noise; explicit planar three-symbol, two-step nilpotent CA with two distinct invariant measures. One-dimensional finite-alphabet counterexample via the published Gács robustness theorem.
- For arbitrary finite B, a single fixed CA has at least B separated open nonergodic noise bands and B+1 surrounding/intervening open uniformly exponentially ergodic bands. Fixed alphabet independent of B; finite neighborhood grows. Separated compact prescriptions in a sufficiently small noise interval also realized. No claim of exactly 2B transitions, minimal alphabet, binary counterexample, same CA with infinitely many bands, or full characterization of realizable sets.
- The intermediate four-symbol flag proof in freeze.md §§1–6 and stronger three-symbol refinement in §7 are both valid; manuscript uses the latter throughout.

## Primary sources and priority screen (2026-12-31)
- Marcovici–Sablik–Taati EJP2019 DOI10.1214/19-EJP297 arXiv:1712.05500 actual §§2.3, 3.3 Thm3.9, Example2.3 NEC, §6 Problem5. Uniform replacement is a stated zero-range special case. Source's small-noise theorem is consistent: each fixed lift is ergodic for sufficiently low noise.
- Classical Toom1980 robustness is credited. Swart–Szabó–Toninelli JTP2026 DOI10.1007/s10959-026-01508-2 actual Lem39 n≥1, Eq5.17, §5.7 NEC parameters σ=3, τ=2, M=3, R=2, ε=1: density bound explicit from geometric sum; the single n=0 root contour is included separately rather than dropping it. All numerical parameters in planar example follow this prior bound.
- Marsan–Sablik–Törmä JStatPhys193 Art6 (2026), DOI10.1007/s10955-025-03564-0, actual Thm2.1 (nonergodicity under conditional finite-set rare errors; preamble has a typo, theorem and application consistent), Thm3.1 two-phase predecessor with a nonnilpotent modulus counter, and actual §6 Eq11 asks which sets of ergodic noise parameters are realizable and whether d≥2 analogue exists. Their work is explicitly credited; not a claim of first two-transition example.
- Continuous-map zero-noise work arXiv2508.00461 concerns general Cantor maps, not shift-equivariant finite-radius CA. Recent finite.works PCA results concern other MST questions. Current 90-day/historical targeted sources, author lists, own/Kelvin and WRS/AIRR/Hexagon/Trure/Transoperability registry screens identified no matching nilpotent positive-noise counterexample or arbitrary-many alternating regime theorem.

## Mathematical checks
- Root and independent combinatorics lane reconstructed the original gate proof, exact time indexing, disjoint residue-class foreign marker arrays, class-history independence, conditional error theorem, nonergodicity transfer, common-noise contraction, explicit Toom numerical bounds, arbitrary many alternating bands and compact prescriptions.
- Independent prior lane primary-source/novelty gate returned scoped GREEN for both exact Problem5 counterexample and multiple alternating bands, including three-symbol refinement.
- Final freeze SHA256 b3eb744c40163fe8ef87829a3eaf65ac187f6db217f6ffed2c2aec07563db476. Independent combinatorics cold audit explicitly on all 24819 bytes, including §7 biased decoded uniform replacement, same-class filtration and full-symbol contraction, found no gap.
- Manuscript reorganizes proof around the stronger marker-only alphabet. PDF compiled twice, visual inspected, no missing references or overfull boxes.
