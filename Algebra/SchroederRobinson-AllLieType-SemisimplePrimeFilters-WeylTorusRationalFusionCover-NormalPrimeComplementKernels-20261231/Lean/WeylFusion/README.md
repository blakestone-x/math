# Weyl torus fusion cover — finite-group formalization

This module formalizes the finite combinatorial and group-action proof in the Schröder–Robinson semisimple prime-filter manuscript (parent main d99305d9). The subject is an arbitrary finite group W acting on a possibly infinite type X, a finite chosen family of mutually disjoint W-orbits stable under F, and a finite group H with actual subgroups B_w. No Lie-type or character-theoretic axioms are added.

## Main declarations

* `exists_solution_iff`, `solEquivStab`, `orbitTwistEquiv`, and `orbit_twisted_count` give actual stabilizer-coset and orbit-stabilizer bijections. For each stable orbit the twisted fixed-point pairs `(t,w)` with `w • F t = t` are in bijection with W. `stable_from_representative` and `no_twist_of_unstable` account for equivariance and excluded orbits.
* `pairReindex`, `weightedPairEquiv`, and `weighted_twisted_pair_formula` give the global bijection between selected fixed pairs and I × W and sum weights over all pairs in any additive commutative monoid, including w-dependent weights that are constant on the selected orbit. No finiteness assumption on ambient X is required.
* `orderFilter` is an actual subgroup of an arbitrary commutative group for every natural-number predicate containing 1 and closed under divisors and least common multiples. This includes supernatural-order filters as described in the prose. `divisorFilter` is the literal power-kernel subgroup for any natural-number cutoff.
* `fixed_coset_iff`, `transportCosetEquiv`, `fiberCentralEquiv`, and `classCentralEquiv` give actual finite conjugation and coset action equivalences. `fixed_char_count` proves the product of subgroup order and fixed-coset count equals the product of centralizer order and class-intersection count.
* `weighted_torus_rows` proves the weighted class formula using actual subgroup elements under explicit bijective torus parametrizations and conjugacy compatibility. `class_incidence_count`, `rational_fusion_cover_nat`, and `rational_fusion_cover` establish the pointwise identity of class functions: the positive rational sum of fixed-coset counts, coefficients |B_w|/|W|, is the centralizer order on the chosen conjugacy classes and zero elsewhere.
* `subgroup_fusion` proves the asserted no-splitting criterion when G factors as K C_G(x), using actual conjugacy in the subgroup. `lift_fusion_cover` transfers the cover under a group homomorphism with explicit subgroup-bijection and conjugacy-reflection assumptions. This is the finite transfer mechanism; existence of these data for the source prime-complement kernel is not asserted unconditionally in Lean.

The algebraic-group input (Lang–Steinberg, connected centralizers, rational torus parametrization), actual finite Lie-type instantiation, Schur–Zassenhaus existence, character/Brauer-character representation theory and integrality are external mathematical steps in the paper. The Lean statements are the literal finite fusion-cover identity and its finite group-action proof, not a formalization of the entire Lie-type classification or all character positivity.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Use a prebuilt pinned Mathlib checkout.

```sh
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean ./build.sh
```

The builder checks immutable source hashes, compiles in a clean temporary directory, then imports the module independently and compares all 30 axiom reports (including the important equivalence/subgroup definitions). The author-side exact source checks with standard Lean axioms only or fewer. The script rejects errors, warnings and nonstandard axiom reports.
