# Independent actual Lean replay: Kalai numeric v3 full finite-kernel counterexample

Exact frozen source /agent_notes/Aldous-Fill-Kalai-Open-Problem927-Numeric-Downward-Kernel-No-Polynomial-Bound-Lean-v3-20261225.lean; independently read on-disk /tmp/kalai-r4-lean/KalaiBranchV3.lean, 29,954 bytes SHA256 dc05e11a035c7d243416a8c5261d7430c737005cca87a5af241d296be733acdb. No authorship. Compared v2 source prefix before axiom reports against v3 prefix before new abbrev Inner, byte-equivalent line sequence, no proof modification to prior core. New numeric order/cut/mean transport checked below. Read-only cloud computer, coordinated sequential compiler with geometry, no repo edits.

Lean4.19.0 x86_64-unknown-linux-gnu commit6caaee842e94 Release, Mathlib actual Git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b independently confirmed. Actual source-only replay command:
```bash
export LEAN_PATH=$(printf '%s:' /tmp/fathom-lean-check/project/.lake/packages/*/.lake/build/lib/lean)
/tmp/fathom-lean-check/lean-4.19.0-linux/bin/lean /tmp/kalai-r4-lean/KalaiBranchV3.lean
```
Exit0, no warnings/errors, all25 explicit axiom reports:
```
'KalaiBranch.numeric_negative_answer' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericMean_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericSurvival_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericCut_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericCut_image' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericP_row_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericP_downward' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.numericP_absorbing' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.flat_time_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.negative_answer' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.no_polynomial_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.fair_binary_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.fair_binary_size' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.fair_binary_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.mean_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.survival_deadline' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.survival_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.cut_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.state_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.outgoing_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_row_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_nonnegative' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_downward' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.success_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No placeholders or added axioms found in source scan; no sorryAx in reports.

Scope: Inner L b finite sigma of levels and labels; flat maps St M L b ≃ Fin(M*card Inner) with numeric value inner_index+cardInner*time. flatAll Option extension maps none→0, each transient to flat+1. flat_time_strict formal verifies time order implies numeric order, so numericP transport of P by equivalence satisfies Qij=0 for i≠0 and i≤j, nonnegative rows sum1, absorber00=1. numericCut definition exact ∑_{i∈D}∑_{j∈univ\D}Qij, not surrogate; image theorem proves equality to earlier outgoing cuts; every nonempty numeric D excluding0 pulled back to transient set with same cardinality. numericSurvival recursively starts0 on absorber,1 elsewhere, evolves exact numeric kernel; numericSurvival_eq inductively transports old survival. numericMean sums survival over k=0..n−1 (full horizon n), proved equal earlier complete mean since survival_deadline kills terms k≥M. Thus final theorem numeric_negative_answer universally for C>0,d:N, exists L≥1, M=2^L,n=M*card(Inner L 2)+1, Q=numericP(1/2), with nonnegativity, row sums, absorber, strict numeric downward, all nonempty cuts avoiding0 ratio ≤4, and numeric mean at actual start exceeding C(4log n)^d. This is the literal finite stochastic matrix and exact cut formula from Aldous–Fill Open9.27 (indices0..n−1 vs source1..n relabel by+1). Elementary identification of survival recursion with finite Markov chain probabilities and tail sum with expectation is prose, but all finite matrix/order/cut/mean assertions and counterexample growth machine-checked. No assertion formal general polynomial type (every polynomial bounded by monomial in 1+x for x≥0, standard implication). No fresh public dependency build or outside peer review; actual exact local source elaboration/kernel replay on existing pinned compiled Mathlib passed.
