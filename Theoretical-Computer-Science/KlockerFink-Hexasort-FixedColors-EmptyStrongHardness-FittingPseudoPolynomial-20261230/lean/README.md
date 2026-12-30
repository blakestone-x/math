# Exact Hexasort neighborhood-type quotient

This Lean module formalizes the actual count-and-threshold-clipped-mass configuration quotient used for fixed-color Fitting Hexasort (Klocker–Fink, FUN 2026 §4) and the corresponding fixed-cover algorithm for both Fitting and Empty. It proves the quotient's exact mathematical transition and arbitrary-sequence feasibility semantics, plus the finite state encoding bound. It does not formalize the runtime, source matching easy case, or separate strong Empty hardness reduction.

## Literal graph and state model

`Graph V` is an undirected loopless graph with Boolean adjacency. A concrete graph split has cover index type X, independent vertex type I, finite neighborhood-type index T, and colors C. `GraphMatches` specifies exactly the three adjacency blocks: stored cover adjacency, adjacency of each outside vertex determined by its type, and no adjacency between outside vertices. `arbitraryCoverGraph` proves this exact model for **any** finite graph and vertex cover, using the actual subtype partition equivalence, and all neighborhood types are finite subsets of the cover. `typeCount` proves their count is 2^|X|.

Each concrete stack is `Option (C×ℕ)`; a concrete state is a cover function and an outside function. The source move consumes all neighbor stacks of the current color, leaves other colors unchanged, places the sum and clears it at threshold. `rawGraphMove` implements that literal unbounded-sum rule on the relabelled graph. `graphMove_exact` proves the clipped concrete transition is exactly that graph rule; `clippedFinish_exact` verifies equality of threshold and subthreshold outcomes, and `concreteInputClip` proves clipping the input stack changes no move.

## Exact transition quotient

`project` keeps the entire cover state and, for each actual type and color, the occupied count and clipped total mass. 
* `clip_add`, `capAdd_assoc`, `capAdd_comm`, `clip_sum` and `clipped_bucket_sum` prove arbitrary finite clipped-sum correctness.
* `capacity_iff` shows availability of an empty outside vertex iff its total occupied count is less than its type size.
* `bucket_clear` verifies resetting an entire neighboring type/color; `bucket_update` verifies inserting into an actual empty vertex; `coverStep_exact` and `outsideStep_exact` prove both literal transition formulas commute with the quotient.
* `legal_projection`, `legal_lift`, `move_exact`, `abstractTransition_iff` prove genuine matching of all legal move choices with the concrete and aggregate successors, including lifting from **any** current concrete representative.
* `reach_exact` proves both directions of arbitrary finite input-list reachability. `fitting_exact` and `empty_reach_exact` are the literal exact feasibility equivalences for the two game variants (the empty criterion is proved by `empty_exact`).

## Finite state encoding

`GoodStack` requires any occupied height to lie in 1,...,t−1. `concreteMove_good` and `reachGood` prove this invariant under all positive input heights and positive threshold from a good initial state, including the all-empty state. `projectBounded` gives the mathematical per-type count bound |I| and clipped mass bound t. `boundedCode_exists` constructs a finite encoding of each bounded quotient, with cover entries Option(C×Fin(t−1)) and type/color entries Fin(|I|+1)×Fin(t+1). `codeCard` proves the exact encoding cardinality
[
[1+|C|(t-1)]^{|X|}[(|I|+1)(t+1)]^{|C||T|}.
]
`reachableFiniteCode` proves every reachable quotient of any good initial state and positive input sequence is represented in this finite code space. Thus the specific finite state bound supporting the paper's DP is mathematically verified; the algorithm implementation and bit-time complexity analysis remain prose. The source's large-matching easy case and the separate modular-marker strong Empty hardness reduction are not verified here.

## Verification

45 actual theorem declarations compile with no warnings or errors using pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All axioms are standard or fewer; one theorem has no axioms. No `sorry`, `admit`, `native_decide`, or project-specific axioms. Author compiled exact source via stdin; included independent importer and portable pinned build perform a separate clean module build.
