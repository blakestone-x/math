# Partial Lean verification: exact finite schedule forces 3-PARTITION bins

**Status:** ten Lean source theorem reports with standard axioms only; author and independent actual replay passed. This checks the finite scheduling necessity component, not the entire graph NP-hardness reduction.

The top theorem represents actual finite ordered jobs with their rates, cumulative processing work and per-job completion deadlines. Under the stated total weight and size bounds, it proves every assigned bucket has weight exactly B and cardinal exactly three. The proof formalizes the grouping, work inequality and Abel equality. The converse scheduling construction and the temporal-tree gadget/reversal remain prose-verified.

- [Exact Lean source](EMSScheduling.lean)
- [Author compile receipt](author-receipt.md)
- [Independent actual kernel replay](independent-replay.md)

Pin Lean4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; from this folder, run `lake update; lake exe cache get; lake env lean EMSScheduling.lean`. Actual checks used the pinned local object cache, not an independently verified clean public checkout.

### New local scalar gadget component
[EMSLocalStar.lean](EMSLocalStar.lean) independently recompiles with seven standard-only axiom reports. It formalizes the ordered star deadline condition, least feasible sorted cut, and exact minimal load j*a for the tailored scalar gadget, including the attaining all-one ordering. It does not formalize the derivation of all graph/gossip semantics. See [author receipt](star-author-receipt.md) and [independent replay](star-independent-replay.md); run `lake env lean EMSLocalStar.lean`.
