# Lean 4.30: a concrete symmetric covering with no Kuhn basis

**Machine-checked theorem; independent fresh public immutable-source replay PASS.** The actual source and standalone public importer are checked with the pinned Lean/Mathlib versions and exact nine Git dependency pins. The exact public commit 64eff7f09a4f4bef5d237d33f9b751fe60d27c35 was independently fetched and rebuilt with fresh proof objects and the pinned existing compiled dependency cache; no CI or fresh Mathlib install claim.

The theorem `LX9.symmetric_no_Kuhn_counterexample` states that the explicitly defined real intersection of 44 integer halfspaces is compact, convex, origin-symmetric, has nonempty interior, covers all of ℝ³ by integer translates, and fails simultaneous containment of all six translated Kuhn simplices for every integer basis of determinant ±1. This establishes the original v1 Conjectures 6.1/6.3 counterexample formally. The ordinary-minimal symmetric subbody lemma used for Conjecture 1.4 is separately proved in the manuscript and not formalized here. The formal halfspace body need not rely on an unformalized equality to the alternative convex-hull body.

The real covering is proved by an exact closed-unit-cube certificate (79 leaves, 78 splits, 3,476 kernel-checked Farkas implications) and integer floor translation, and the no-Kuhn conclusion uses exact finite candidate rejection and real Farkas contradiction. No topological covering-chain theorem is assumed.

- [Final formal theorem](LX9Counterexample.lean)
- [Author manifest and pin report](author-manifest.md)
- [Independent public immutable-source rebuild](public-source-replay.md)
- [Earlier independent exact source and importer replay](independent-replay.md)
- [Build script](build.sh), [standalone importer](Check.lean), [checksums](SHA256SUMS)

With exact dependency revisions and compiled Mathlib cache as documented in the manifest, run:

    LX9_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh

All 13 source modules and 97 independent axiom reports passed (including final importer); standard `propext`, `Classical.choice`, `Quot.sound` only. No sorry, admit, native_decide, or additional axioms. No external peer review or settled historical priority claimed.
