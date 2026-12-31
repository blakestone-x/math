# Rational-element filter: actual finite metabelian group and power-conjugacy structure

**Complete concrete representation companion:** [RationalRep](README-REP.md) integrates the exact group and power filters, matrix representations, norm-one row and negative sums (109 declarations; `build-full.sh`).

Companion to Schroeder, arXiv:2609.26464v2 Example 2.7, rational-element local conjugating filter counterexamples and power-filter intersections. This module proves the actual finite group, orbit, and arithmetic signature part, not the irreducible-character row multiplicity (separate work).

For any finite indexed family of odd finite fields, define H as the actual subgroup of the product of unit groups in which all literal Mathlib quadratic characters have the same value. Affine is the actual semidirect group on the product additive field and H, with verified multiplication, inverse and group axioms. Its actual second subgroup commutator is bottom. There is no wrapper assumption of the metabelian property.

* `conjugate_translation` and `scalar_orbit`: exact conjugation on translation elements; a scalar multiple with scalar nonzero on support is conjugate iff its quadratic signs agree on the nonzero coordinates. The reverse direction constructs the conjugating unit tuple. Each coordinate projection is surjective.
* `commonSign_card` computes H's exact size 2·product((|F_i|−1)/2), by sign-set partition and bijection. `orbit_card_support` computes the corresponding exact size for each nonempty translation support, via surjective restriction and actual injective action.
* Concrete families of prime fields 3,5,7,11 and 3,5,7,13,17, both actual finite groups, establish H cards 60 and 576; full group cards 69,300 and 13,366,080.
* `joint19_43` and `jointNeg1_2` prove exact joint scalar-power conjugacy criteria: singleton-or-zero support in the first, support in one of the four claimed sign blocks in the second. The quadratic sign table uses exact field exponent tests, no native_decide.
* `rational4_exact` proves that the literal natural-power rationality definition on translations, i.e. conjugate to every power coprime with its element order, holds iff support is singleton-or-zero. This uses the actual element order and proof that 19 and 43 are coprime to it. `powers_units4` additionally proves 19 and 43 coprime to the order of every element of the full first group. `translation_odd5` proves all translations in the second group are 2-regular.

The irreducible induced character, character trace sums over orbits giving negative row multiplicities, general unboundedness and single-power positivity theory remain outside this module. 

## Build
Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run build.sh with MATHLIB_ROOT and LEAN_BIN; exact input hashes checked, all 62 named source and fresh-import axiom reports compared. No native_decide or admitted proof.
