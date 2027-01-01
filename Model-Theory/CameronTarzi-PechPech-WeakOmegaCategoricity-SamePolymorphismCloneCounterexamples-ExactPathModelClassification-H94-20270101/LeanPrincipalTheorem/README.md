# H94 concrete clone and weak omega-categoricity counterexample

[Immutable parent manuscript](https://github.com/blakestone-x/math/blob/cc8266be2a8bc412f5609094911ada0e3b5444ee/Model-Theory/CameronTarzi-PechPech-WeakOmegaCategoricity-SamePolymorphismCloneCounterexamples-ExactPathModelClassification-H94-20270101/paper.md), Theorem 1 and its direct first-order elementary-equivalence step.

The two explicit countable structures B and C have literally the same carrier: the disjoint union of countably many directed finite paths of each length and one doubly infinite integer path. B's unary marker is empty; C's marks precisely the integer component. B0 is the corresponding finite-path-only forest.

This package defines the actual two-symbol Mathlib FirstOrder.Language and its structure interpretation. The direct bounded-formula induction on the explicit finite-radius back-and-forth relation proves B and B0 have equal complete first-order theories (the literal Mathlib ElementarilyEquivalent proposition), while there is no relational homomorphism B→B0. No Ehrenfeucht–Fraïssé theorem is assumed. Every structure of the complete theory of C is homomorphism-equivalent to the fully marked ZPlus: the required uniqueness, acyclicity and marker axioms are explicitly represented as first-order sentences, and signed-path cancellation constructs a homomorphism to the integer path, with a marked component giving the reverse homomorphism. This works at arbitrary cardinality.

Main theorem H94.same_clone_opposite_theories states equality of all positive-arity concrete polymorphism collections and the opposite weak omega-categoricity assertions. It includes the exact same endomorphism and automorphism collections; infinitely many distinct invariant unary relations in each example; infinitely many invariant binary relations throughout C's homomorphism-equivalence class, also under automorphisms; and impossibility of a finite representative.

The ten modules contain 171 named declarations. The full more general path-model axiom classification in manuscript Lemma 2 and the classical ERNS implication from omega-categoricity to finitely many automorphism orbits remain prose-only. The principal counterexample and non-finite/non-weakly-oligomorphic conclusions themselves use no such result.

Build with MATHLIB_ROOT at a090f46da78e9af11fee348cd7ee47bf8dd219d2 and LEAN_BIN Lean 4.30.0-rc1. The script separately compiles all source modules and performs a fresh-import axiom replay.
