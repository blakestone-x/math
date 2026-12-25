# Kalai Open Problem 9.27: Lean-verified negative answer in the actual finite numeric kernel formulation

**Status:** full negative answer to the original existence of a universal polynomial absorption-time bound, in the finite transition-matrix and survival-tail-mean formulation. The exact v3 source compiled independently on pinned Lean 4.19.0; all 25 printed axiom reports contain only standard Lean axioms. No placeholders or new axioms. This does not formalize the stronger every-fixed-K>1 exponent extension in the prose paper.

The top theorem `KalaiBranch.numeric_negative_answer` (see exact source namespace) proves that for every real C>0 and natural d, an explicit finite numeric stochastic kernel has an absorbing state, strictly downward transitions at all transient states, every nonempty transient cut ratio at most 4, and complete finite mean absorption tail sum greater than C(4 log n)^d. In particular the original universal polynomial bound in κ log n fails. Indices are 0 through n−1 rather than 1 through n, an exact shift in the source question. Stochasticity, nonnegativity, downward condition, and cut/mean reindexing are proved in Lean. The actual all-cut bound and finite survival recursion are not assumed.

- [Current exact numeric Lean v3](KalaiNumeric.lean)
- [Author compile receipt](author-v3-receipt.md) · [Independent actual kernel replay](independent-v3-replay.md)
- [Earlier dependent-state v2 proof](KalaiCounterexample.lean) · [Earlier v1 core](v1-FairBinary.lean)
- [V2 author receipt](author-receipt.md) · [V2 independent replay](independent-replay.md)
- [Build resource note](director-resource-note.md)
- [Earlier verified endpoint κ≤1 bound](../README.md)

Pin `leanprover/lean4:v4.19.0` and Mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. From this folder with official Lean/elan:

```sh
lake update
lake exe cache get
git -C .lake/packages/mathlib rev-parse HEAD
lake env lean KalaiNumeric.lean
```

The successful author and independent source replays used pinned dependency objects, not a verified clean public checkout yet. The finite-kernel survival-sum interpretation is exact; no separate construction of the infinite-product probability space is needed for this finite downward chain and no such measure-theoretic construction is claimed. The arbitrary fixed K>1 proof remains prose-verified.
