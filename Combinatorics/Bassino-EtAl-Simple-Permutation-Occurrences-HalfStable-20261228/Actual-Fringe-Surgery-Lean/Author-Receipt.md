# Actual FringeSurgery author verification

Source Bassino et al., exact audited mathematical manuscript, public GitHub blakestone-x/math 6695d94d3fa0e656429aab5c9f5caf3cfb757331, Combinatorics/Bassino-EtAl-Simple-Permutation-Occurrences-HalfStable-20261228/Proof.md §2 equations (3)–(4), with companion actual Eq(2) SimpleInflation. Primary arXiv:1706.08333v3 §1.6. This module proves full exact combinatorial one-mark and ordered disjoint multi-mark leaf-surgery identities and their uniform finite-tree averages. No stochastic half-stable asymptotic or generating-function transfer theorem is formalized.

Exact frozen source:
- FringeSurgery.lean 40199B SHA256 6eee221ad8da239a0438642e326844367c7fc452ec2f103dc59ba660c0eb0dae
- Check.lean 6054B SHA256 519b068137ccb253cb799561ce8784604ab847560aa137a8de8aa0aeece2c189
- build.sh 1658B SHA256 bf6a63ac5613e506e89de984383104dfdf1b1128cdd1870e214639aeffb51db7

Actual exact final author source kernel session97296 EXIT0 (no warnings or errors), 48 unique axiom reports: 34 standard 3 axioms, 4 propext+Quot.sound, 7 Quot.sound only, 3 axiom-free. Source imported the previously root independently compiled exact SimpleInflation.olean (prior fresh root build) (root log SHA c1f7c5f5f10b6030fe3fd6ab1d8213846068eafe19a44e95fa95978ce50d0d19). Prior SimpleInflation unchanged source 20445B SHA d783a289f5f2afb22f0fe5c92d7a8c9062910ec85dc96cea02c6171623c05033. Integrated two-module wrapper plus standalone Check (69 total unique theorem reports) then ready for fresh root replay; the separate subsequent root replay is recorded in Root-Replay.md. Pinned Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and dependency pins in wrapper. Use actual module filenames SimpleInflation.lean, FringeSurgery.lean, Check.lean and build.sh. FRINGE_SURGERY_DEPS points to pinned prebuilt .lake/packages libraries; LEAN_BIN points to pinned compiler. Wrapper compiles fresh objects, no external project imports other than exact SimpleInflation.

Proof scope:
- Actual indexed antichain marking `Marked T` on the same actual recursively labeled permutation tree `Tree`: here marks an entire terminal fringe, branch marks can occur independently below children, ordinary leaf unmarked. Proves structural equivalence with decorated tree carrying full marked subtrees; flatten and marking exact inverses.
- Independently defined skeleton with holes and explicit arbitrary family of fillings, actual split/plug inverse equivalences. Proves hole count ≤ skeleton leaves, and exact size identity m'=m−Σ q_i+r.
- Actual canonical constraints: admissible permitted simple labels of arity ≥4, monotone/antitone labels of arity ≥2, no consecutive same-sign parent-child. Proves canonical iff under canonical neutral-root fills, and actual permitted canonical simple root is neutral. Good is slightly more general (also permits leaf), includes all source simple-root marks.
- Skeleton holes bijective to marked actual leaves; ordered hole choice exactly injective embedding Fin r into actual leaf positions. Exact cardinal is descending factorial (m')_r. Recursion proves every fixed-size canonical-tree set finite, no assumed finiteness or permutation-tree uniqueness needed.
- Actual restricted equivalence between original canonical tree with ordered disjoint full fringe marks drawn from fixed families of prescribed sizes q_i and skeleton tree of size m' with ordered distinct leaves and independent family choices. Theorem disjoint_mark_count_exact gives t_{m'}*(m')_r*∏ a_{i,q_i} exactly. Full profile decomposition gives all_disjoint_mark_count summing all sizes with sum≤m. One-mark specialization gives t_{m-q+1}*(m-q+1)*a_q; sums all q via all_one_mark_count.
- Exact per-tree marked-option count decomposition and rational uniformAverage (uniform finite-tree average, denominator positive for every m>0). Uniform_one_mark and uniform_disjoint_marks give precisely source Eq3 and Eq4 unweighted count-ratio versions. Weighted Boltzmann rewrite with p_j=t_jρ^j is elementary prose, no stochastic asymptotic.
- No admissions, custom axioms or native decision. Anti-chain mark encoding actual; ordering is arbitrary bijection Fin r onto marker positions. Formula is exact for source simple-rooted families, and slightly broader neutral-root canonical families.

Author axiom log:
```
'FringeSurgery.decorate_flatten' depends on axioms: [Quot.sound]
'FringeSurgery.flatten_decorate_marking' depends on axioms: [Quot.sound]
'FringeSurgery.pack_unpack' depends on axioms: [Quot.sound]
'FringeSurgery.unpack_pack' depends on axioms: [Quot.sound]
'FringeSurgery.size_surgery' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.hole_card_le_leaves' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.surgery_size_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.rootPlus_surgery' depends on axioms: [propext, Quot.sound]
'FringeSurgery.rootMinus_surgery' depends on axioms: [propext, Quot.sound]
'FringeSurgery.canonical_surgery' depends on axioms: [propext, Quot.sound]
'FringeSurgery.simple_root_good' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.leaf_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.fromColor_color' depends on axioms: [Quot.sound]
'FringeSurgery.color_fromColor' depends on axioms: [Quot.sound]
'FringeSurgery.hole_color' does not depend on any axioms
'FringeSurgery.holeToLeaf_injective' does not depend on any axioms
'FringeSurgery.holeToLeaf_surj_color' does not depend on any axioms
'FringeSurgery.orderedColor_range' depends on axioms: [Quot.sound]
'FringeSurgery.orderedColor_inj' depends on axioms: [propext, Quot.sound]
'FringeSurgery.orderedColor_surj' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.orderedSkeleton_tree' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.ordered_leaf_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.orderedData_tree' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.orderedData_fills' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.orderedOriginal_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.ordered_size' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.ordered_size_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.ordered_canonical' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.disjoint_mark_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.canonical_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.canonical_arity_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.canonical_child_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.decode_encodeBounded' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.finite_boundedCanonical' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.disjoint_mark_count_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.one_mark_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.ordered_marks_size_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.forgetProfile_inj' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.forgetProfile_surj' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.finite_fixedMarked' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.all_disjoint_mark_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.all_one_mark_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.finite_valid_marked' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.total_marks_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.uniform_average_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.uniform_one_mark' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.uniform_disjoint_marks' depends on axioms: [propext, Classical.choice, Quot.sound]
'FringeSurgery.canonical_count_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
```
