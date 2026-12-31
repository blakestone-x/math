# Lean: binary DFAO reversal obstruction, cyclic-monoid orbit, and kernel deficit

Exact parent sources (immutable):

* [Q1 and cyclic-monoid paper](https://github.com/blakestone-x/math/blob/23b2f045da019337502c37b7245816c5d2918981/Theoretical-Computer-Science/Davies-BinaryDFAOReversal-ThreeOutputObstruction-ExactCyclicMonoidOrbit-20261231/paper.md), 14219 bytes, Git blob `39953ba54c6e3cd320ac65ed39e17acd54982723`, SHA-256 `12a5a4efebf26480eee8fef73ac8f9d50eeba8df104b8f2fd6f736de52940a43`.
* [Q2 three-output paper](https://github.com/blakestone-x/math/blob/23b2f045da019337502c37b7245816c5d2918981/Theoretical-Computer-Science/Davies-BinaryDFAOReversal-ExactThreeOutputWorstCase-AllStateCountsAtLeastSeven-20261231/paper.md), 14116 bytes, Git blob `e4b6d5695757d9ee0a4f5ad9ce5be5a708aab5f8`, SHA-256 `2e3e63af24ae7f64343f20f342fbee7af0b74a3b05cf8bf72cfdf09a9710dc74`.

## Exact formal scope

* `Davies.binary_missing` (Final.lean) (line 109) — for any finite nonempty state set, any two literal transformations, and any output map to Fin k with k≥3, there exists a coloring not reachable by any finite binary word. Surjectivity is not required. Cases: both permutations, both singular maps, or one of each. The mixed case constructs orbit-cycle ranks of the appropriate permutation power and uses the invariant orientation of a color-2 vertex's successor. Swapping 0 and 1 changes that invariant; both colorings cannot be translation images of one output map.
* `Davies.card_orbit_lt` (Cardinal.lean) (line 11) and `card_orbit_bound` (line 23) are the actual finite cardinal strict bound and k^n−1 bound, not a surrogate. `reversal_evaluation` (line 42), `exactly_reachable` (44), and `accessible_distinguishes` (49) prove the actual reversed-word coloring machine computes the reverse function and reachable distinct colorings are distinguishable for accessible input automata. These constitute the source Q1 result.
* `Davies.cyclic_orbit_iff` (CyclicMonoid.lean) (11), `cyclic_closed` (45), `cyclicColors_eq` (70), and `cyclicColors_card` (87) formalize the exact orbit characterization and count decomposition for the source V family, generalized to arbitrary finite permutations a and step a^d. The two counts are actual finite sets of proper colorings and translation orbit; the further closed cycle chromatic-polynomial expression, full-period construction and two-output parity classification are **not** formalized here.
* `Davies.actual_deficit` (Deficit.lean) (22) is the source Q2 mixed-case counting bound (4), using actual proper colorings and actual translation orbit. `Davies.small_same_cycle_certificate` (SmallCertificate.lean) (10) validates by kernel decision the entire finite n=7–11 same-cycle arithmetic screen from Q2 §4, and `small_target_table` (14) checks the exact D_n entries. The general n≥7 sharp bound, permutation cycle counts, all-n inequalities and antecedent lower-bound construction of Q2 are **not** formalized here.

The implementation uses Mathlib's literal finite permutation cycle relation and cycle length/rank theorems; no user-supplied axioms or unchecked external enumeration.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with imports built. Set `MATHLIB_ROOT` and `LEAN_BIN` to the pinned checkout and executable and run `./build.sh`. The script checks source checksums, compiles into a fresh temporary directory, checks each of the 70 named declarations in source and fresh-import contexts, compares exact reports, and rejects any nonstandard axioms/warnings. No overlay is needed.
