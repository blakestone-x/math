# Comparable closures on two finite chains: complete profile and optimal-order dichotomy

This Lean supplement proves the exact finite profile and the full existence/nonexistence classification of an order minimizing the comparable closure at **every** cardinality, for every product of two nonempty finite chains. It accompanies the Couch–Kalinowski–Leck–Mammoliti–Montgomery–Roberts Question 6.5 manuscript. Earlier negative examples in the repository and the source's Boolean-lattice theorem retain their proper attribution.

## Actual modeled finite theorem

The grid is Fin a × Fin b (zero-based order, equivalent to [a]×[b] with one-based indices). The finite comparable closure contains precisely the points p for which some q∈F satisfies coordinatewise p≤q or q≤p.

* `closure_empty` proves the empty profile. `exact_nonempty_profile` proves that for every 1≤m≤ab there exists an actual family F of size m attaining the minimum, and feasible r,c with 1≤r≤a, 1≤c≤b, rc≥m, such that its closure size is rb+(a−r)c, and this expression is ≤ the expression for **every** feasible pair. Thus the exact finite profile is min_{rc≥m} [rb+(a−r)c] with the stated bounds. Minimizer existence, both cardinal directions, corner construction and arbitrary family lower bound are all proved.
* `minimizing_corner_subset` proves every nonempty m-element subset of a minimizing feasible corner rectangle is itself minimum. The proof uses the actual grid's comparable closure, not an assumed rectangle characterization. `rows`, `cols` and fiber cardinal identities implement the occupied-row and maximal-row-count argument.
* `no_nested_wide` proves nonexistence of nested minimizing families even up to cardinality b whenever 3≤a and a+2≤b. The actual early row-count inequalities, induction forbidding adding a second row after sizes 2,3, and final full-row contradiction are kernel checked.
* `balanced_product`, `balanced_same_sum`, `balanced_cost`, `balanced_optimal` prove the balanced rectangle minimization for a≤b≤a+1. `balanced_nested` constructs an actual nested chain by choosing the smallest feasible balanced rectangle at each size, proving the rectangles are nested and providing a cardinality-exact chain of contained subsets. `thin_nested` proves the cases a≤2 and a≤b by a separate explicit sequence of nested rectangles.
* `swap_closure`, `swap_minimum`, `swap_nested` prove transposition invariance.
* `full_nested_dichotomy` is the exact biconditional for all positive integers a,b: a nested chain of minimizers for every size from 0 to ab exists iff min(a,b)≤2 or both a≤b+1 and b≤a+1.
* `enum_injective`, `enum_prefix` and `enumeration_iff_chain` explicitly produce an injective enumeration Fin(ab)→Grid a b from the nested chain, with its first m elements exactly the given family. Since both finite sets have size ab, this is a total ordering of the entire grid. `full_order_dichotomy` proves the same iff for this genuine finite prefix-minimizing ordering.

This package proves the complete two-factor optimal-prefix existence classification and all-cardinality numerical profile. The manuscript's **stronger** assertion that in the positive regime one may choose a special ordering whose down and up closures are themselves simultaneous fixed-order prefixes and whose intersection is F remains a separate mathematical prose construction; that stronger three-order property is not claimed formalized here. No claim on products of three or more chains.

## Reproduction

Use Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a` and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with Mathlib's manifest-pinned dependencies and normally prepared Lake cache.

```bash
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/pinned/mathlib bash build.sh
```

Set MATHLIB_DEPS if packages reside outside Mathlib's default .lake/packages directory. The script verifies pins and tracked-source cleanliness, compiles exact source into a fresh directory, then executes the separate importer. All 61 theorem names and axiom sets must match, with only subsets of propext, Classical.choice and Quot.sound permitted. No public CI assertion.
