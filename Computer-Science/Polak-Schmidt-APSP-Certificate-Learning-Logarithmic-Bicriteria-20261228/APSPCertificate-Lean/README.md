# APSP certificate learning: exact strict metric Hitting Set gadget and quota separation (Lean)

This standalone proof formalizes the actual finite construction and part of the exact upper-algorithm mechanism in `Polak-Schmidt-APSP-CertificateLearning-ESA2026-OpenProblem2-Exact-Logarithmic-Bicriteria-Barrier-MetricInstances-HittingSet-QuotaCover-Companion-20261229.md`.

The primary source Polak–Schmidt ESA2026 article 62, DOI10.4230/LIPIcs.ESA.2026.62, defines certificates as equal-sized sets of vertices at every ordered pair; the error is the union of wrong distance entries and unverifiable entries based on the literal tie comparison ≤. The source already proves exact optimization NP-hard. The new manuscript's specific integer metric construction gives a bicriteria barrier via Hitting Set and zero optimum. Lean checks the actual finite reduction, not the classical complexity-theoretic hardness result.

## Exact checked mathematics

* `good` is the literal source tie predicate: every omitted vertex must have at least p selected vertices of score no larger. `good_mono` proves monotonicity, and `threshold_iff` proves for any score map on any finite type the exact lower-set-plus-weak-quota characterization: when |L|<p≤|T|, goodness iff L⊆C and |C∩T|≥p. No assumptions about ties or distinct values.
* The actual vertex carrier `Vertex U p` is an inductive finite set with distinct terminals s,t, middle points U, two helper blocks each indexed by Fin p, and low block indexed by Fin(p−3). `d` is the specified symmetric complete integer weight function, with diagonal zero, strict off-diagonal bounds 10≤d≤19, and source-exact edge-membership-dependent 14/16. `d_symm`, `d_bounds`, `d_triangle`, `d_strict_triangle` prove symmetry, metric and strict triangle property for all distinct vertices. `pathWeight_lower` and `exact_shortest_path` prove that every arbitrary finite directed walk (represented by its intermediate vertex list) has weight at least d and the single direct edge attains d.
* `relax` is an actual update at the ordered pair (a,b) via split v, replacing its value with the minimum of itself and the two subvalues. `arbitrary_relaxations_fixed` proves that every finite sequence of such updates fixes the actual initial metric matrix, including all restricted sequences chosen from a certificate. `detour` is the source detour (sum minus direct estimate, expressible with natural subtraction on these metrics), and `detour_order_iff` proves exact comparison equivalence to intermediary score. `ActualPerfect` requires every permitted finite relaxation sequence in every sample to give true distances and pass the literal detour goodness predicate for every ordered pair. Since all relaxations fix these matrices, `actual_source_iff` proves it exactly equivalent to the metric good-list formulation, not a surrogate objective.
* For (s,t), `target_lower`, `target_weak` compute the exact threshold at 28, `lowSet_card` proves p−1 compulsory vertices; `target_good` proves the target pair is good iff all these are selected plus at least one member of the given nonempty hyperedge. The reverse orientation is explicitly handled. `helper_weights`, `endpoint_score`, and `universal_other_list` prove that every other ordered pair, **including all diagonals**, has a p-element list that works universally for all sample hyperedges. Endpoints must be included and all selected detour-score numerators are ≤20 while omitted ones are ≥20. No hand-picked finite size or single sample test.
* `extract_hitting` and `extract_card_bound` give the actual Hitting Set extracted from the target list, with its exact cardinality bound including compulsory points. Conversely `hitting_to_perfect` constructs the two target lists and all universal other-pair lists, proves goodness for every sample, and pads to uniform q. `perfect_hitting_iff` proves the exact finite equivalence for arbitrary p≥3, q≥p, nonempty sample of nonempty hyperedges and q≤vertex cardinality. `exact_actual_perfect_minimum` proves the actual perfect-certificate minimum is p−1+τ whenever H is a minimum hitting set of size τ. It refers to actual source detours and all finite permitted relaxation sequences.
* `top_subset_exists` on any finite set T of arbitrary real weights proves existence of an r-subset J consisting of top values via maximizing the finite sum and a one-element exchange. `top_quota_complement` proves exact smallest complementary fractional sum among all r-subsets by comparing the equally sized set differences. `quota_separation` proves that the entire family of inequalities b≤Σ_{v∈T\K} x_v for |K|=r is equivalent to testing the one top-r subset, with no sign assumption on x. This is the actual finite separation argument in the manuscript's strengthened LP.

## Boundary

The source's general shortest-path distance algorithm and its correctness, classical Set Cover/Hitting Set NP-hardness, Dinur–Steurer logarithmic inapproximability, polynomial-size balanced-power padding, ellipsoid optimization from the separation oracle, Chernoff probability estimates, exact Poisson-binomial conditional expectation, polynomial running-time bit bounds, and the perfect-certificate characterization of arbitrary positive directed graphs remain prose. This archive does **not** claim the full complexity or bicriteria algorithmic theorem is Lean-checked. It proves its crucial finite metric reduction, exact minimum, and largest-r separation, with arbitrary finite parameter sizes; no nonmetric positive-optimum assertion.

## Build

Rename the archived source, importer, and wrapper to `APSPCertificate.lean`, `Check.lean`, `build.sh`. Build verifies Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a`, Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, and all package pins. It expects compatible precompiled dependencies.

```sh
APSPCERTIFICATE_DEPS=/path/to/pinned/project/.lake/packages \
LEAN_BIN=/path/to/lean-4.30.0-rc1/bin/lean bash build.sh
```

Fresh isolated author build in `/tmp/apsp-certificate-build.USAY0J`: source object and separate importer both EXIT0; 37 distinct theorem axiom reports, each repeated in the importer, total 74. In each module/report set, 34 depend only on `[propext, Classical.choice, Quot.sound]`, and 3 (`good_mono`, `d_self`, `d_symm`) only on `[propext, Quot.sound]`. No warnings, errors, admitted proofs or custom axioms. Author local build against pinned cache, not public CI.

Frozen SHA-256:
- APSPCertificate.lean: 26871 bytes, `d70826db30ac576de65e8a5299392343df2381a2499f28b273b354f09edc6ac0`
- Check.lean: 3782 bytes, `7a0fd3f0494b233547dc461103482628f75036ea527254bf46e5217321953019`
- build.sh: 1647 bytes, `5b3b507d930141a63e75d06d96262529b04e90426351531c06ee4e3e21fb4d9f`

Independent fresh source and importer replay: 74 axiom reports, only propext/Classical.choice/Quot.sound or subsets, no warnings/errors; [replay log](root-replay.log). SHA256 of log: `d1d4e401c3ea126ed464c8a6aeb7fd0391b16f25624c5f3443080033404b375d`.
