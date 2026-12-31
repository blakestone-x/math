# Lean: context-free group identity inclusion, universal test sets, and acyclic representatives

Exact parent source: [Anisimov–Yordzhev paper](https://github.com/blakestone-x/math/blob/d79466d40836bd9c1f13d18fc74f2807ba4555bf/Theoretical-Computer-Science/AnisimovYordzhev-ContextFreeGroupLanguageInclusion-ExactCompressedWordEquivalence-20261231/paper.md), 24286 bytes, Git blob `c4ea68a55518c0772f1bafd8a6b6da30234a35de`, SHA-256 `a0626722dd53e603ccb9aa3e3c26664b84318025766bda4b606ac2a2f1e83840`.

## Exact formal scope

The 61 new declarations implement the core arbitrary-group identity inclusion theorem and universal test-set construction with actual finite CFG productions and literal sentential-form derivations.

* `Representatives.lean` defines productive and useful nonterminals, chooses actual valid parse trees and productive start-to-variable contexts, proves each production's representative substitution is an actual yield, and proves usefulness passes to every child of a genuine parse.
* `Criterion.lean`: `Anisimov.inclusion_iff_derivation_local` (line 81) is the exact source equation (2) criterion, extended to arbitrary (possibly untrimmed and empty) grammars by considering retained useful roots and productive right-hand sides. Necessity uses two-sided group cancellation in actual accepted contexts; sufficiency uses induction on finite parse trees. No commutativity assumption.
* `TestSet.lean`: `Anisimov.universal_accepted_test_set` (line 96) proves that a finite explicit rule grammar has a finite set of at most 1+|V|+|P| words, every word genuinely derivable from the start, simultaneously testing the identity condition for every group and every assignment of generator letters. The same set is independent of the target group. Empty languages have an empty test set. Duplicates are removed by Finset.
* `Acyclic.lean`: `Anisimov.acyclic_representatives` (92) proves the selected subgrammar consists of valid original productions, at most one per variable, and strictly decreasing natural ranks along dependency edges; productivity is preserved. The concrete construction selects minimum-size complete parses and their root productions. `Anisimov.program_singleton` (143) proves the acyclic subgrammar's literal derivation language from each productive variable is exactly one terminal word.
* `Reachable.lean`: `Anisimov.useful_iff_productive_reachable` (60) proves exact equivalence of useful variables defined via single-hole partial trees with productive variables reachable by edges of the productive-rule dependency graph.

The noncomputable selections establish the mathematical existence and correctness of representatives and accepted-word test sets. The formal development does **not** establish algorithmic running time, the polynomial-size compressed SLP representations of the test words, CWP many-one/conjunctive reductions as complexity-theoretic objects, or the inherited complexity-class consequences. The separately constructed acyclic subgrammar establishes an actual singleton representative mechanism, but the selected test words above are not proved to come from those precise acyclic programs. No claim that all source Theorem 1/2 complexity statements have been formalized.

## Dependencies and reproduce

The seven files under Benso/ are byte-identical to the previously verified finite parse-tree library from the [Benso–Worrell source](https://github.com/blakestone-x/math/blob/c3283c94642e4bcc6f1ded2f0fad1221f4cc178a/Theoretical-Computer-Science/BensoWorrell-ContextFreeMatrixZariskiClosure-InvertibleLetters-QuantumIntersectionDecidability-20261231/paper.md); original 68 declaration checks retained unchanged so this package builds standalone. No parent manuscripts are copied.

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with imported dependencies built. Set MATHLIB_ROOT and LEAN_BIN and run ./build.sh. Checks all source hashes, uses fresh temporary compilation, compares all 129 reports (68 dependency + 61 new) in source and fresh-import contexts, and rejects warnings/nonstandard axioms. No overlay.
