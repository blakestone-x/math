# Actual fixed FO quantified tree reduction in Lean

**102 declarations / 204 axiom reports**, root independent fresh pinned eight-module build and standalone importer, 150 standard-only and 54 axiom-free, no warnings, errors, admissions or new axioms. Root replay SHA256 08f3b2bed537f5c973c46a37b11f322e37a99367a84a115961bee61bd8dfbe74.

[Exact theorem](Final.lean) `exact_fixed_fo_reduction`: for arbitrary finite 3-SAT variable indices and occurrence signs, actual constructed uncolored Mathlib graph is a tree and possesses root walks of length at most five; existence of a satisfying assignment iff the fixed finite quantified degree/tag predicates satisfy the exact three-level cardinality-budget query, including malformed universal sets. No premises. Actual dependent vertex type, adjacency and tag counts, finite witness semantics, SAT iff and tree/radius proved. This package uses explicit quantified semantics, not a syntax-model checker, formal complexity-class inference, polynomial bit encoding or clique-width theorem. Those remain prose in [parent proof](../paper.pdf).

Reproduce: `CLONECHAIN_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh` from this folder. All exact sources and [root replay](root-replay.log) included. No external acceptance claim.
