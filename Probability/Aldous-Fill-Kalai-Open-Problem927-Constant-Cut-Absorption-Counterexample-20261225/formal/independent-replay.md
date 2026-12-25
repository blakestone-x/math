# Independent exact Lean source replay: Aldous–Fill/Kalai endpoint

Date December 25, 2026. Source exact `/agent_notes/Aldous-Fill-Kalai-Open-Problem927-Boundary-Actual-Finite-Kernel-Tail-Mean-Lean-v1-20261225.lean`, 9,283 UTF-8 bytes SHA256 54fc52c03a5ae042ebd688034d48bc4f18499e800b30bd845770b33813cd8959. The source was reread, independently UTF-8 hashed, then fed verbatim via `printf '%s' <exact literal> | tee >(sha256sum >&2) | lake env lean --stdin` in existing pinned Mathlib project. Shell hash matched above. Separate Lean process, read-only source replay no new object file or public checkout build.

Lean 4.19.0 x86_64 unknown linux GNU Release commit 6caaee842e94. Mathlib git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b. Actual exit code 0, no compiler warnings/errors, exact reports:
```
'KalaiBoundary.kalai_ratio_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.tail_sum_eq_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.survival_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.kalai_full_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.mean_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.cutMass_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.kalai_boundary' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBoundary.mean_geometric_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Scope inspected: N transient states 0,…,N−1 with absorbing state index N. On transient rows, entries in [0,1], row sum 1, permitted transient jumps only to strictly smaller index. Two-state cut mass formula exactly 2−p(i,j) for i>j from stated row/down assumptions. Ratio hypothesis on these pairs ≤1+a/(N+1) for a≥0 converts to p(i,j)≤(2a+4)/(N+1). Strong induction exhausts actual finite mean via recursively computed kernel mean and exact finite survival path-sum recurrence (survival zero after length exceeding start index, tail sum equals mean). Final formal theorem bounds this computed tail sum by exp(2a+4). This gives the endpoint κ≤1 and shrinking excess κ≤1+a/n consequences for the strictly decreasing finite kernel, not the arbitrary fixed K>1 counterexample or arbitrary nonmonotone chain. Does not separately formalize an external probability sample space or measure construction, and pair-cut suffices; it is not claimed to formalize all possible subsets/cuts. Formally verified exact recurrence, kernel and ratio-to-tail-sum bound only. All eight reports use standard axioms, no added assumption hidden in them.

PASS independent actual source replay. No full original conjecture Lean claim.
