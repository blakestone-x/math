# Almost-avoiding permutations: finite 321 comparison and deterministic uniqueness in Lean

This formalization accompanies Blake Stone, *Sharp growing-budget asymptotics and unique deletion witnesses for almost-avoiding permutations*, immutable public commit `a4a88afacc14693bcc932a5cb167b009cc3f9c6a`, path `Combinatorics/BrignallEkhadSmithVatter-AlmostAvoidingPermutations-GrowingBudgetSharpAsymptotics-UniqueDeletionWitnesses-20261231/manuscript.tex`. The byte-identical final manuscript is included as `source.tex` (Git blob `74ad409b455d47396baddfe894bde471627eb27f`; SHA-256 `5760d3b6e45f36e3c4b8706c12c6d1820296f18cb055cff4d5502f568f1bea63`), containing the final 231 range t=o(sqrt n).

## Exact mathematical coverage

* `AlmostAvoid.exact_hook_factorization` proves the manuscript's hook-length comparison using literal finite downclosed Ferrers cell diagrams, top two rows of lengths a,b, and a shifted tail of size t. The cardinality, validity as a partition, and hook-length changes are proved as finite cell-set identities. The hook value is defined from the factorial divided by the actual positive hook product; no independent hook-length formula for tableau counts is assumed within that identity.
* `AlmostAvoid.reduction_bounds` gives the explicit finite rational bound 1−2t/(b−t+1) ≤ R ≤ 1 for b≤a, t≤b. It uses the fact that no affected column has index ≥t, hooks at least b−t+1, the exact tail column heights, and the elementary product loss inequality. This finite bound supplies the uniform factor tending to 1 in the source t=o(n) regime.
* `AlmostAvoid.sum_hook_squared_lower` verifies summation over all actual tail partitions of size t and large admissible second rows, with no repeated joined shapes. `AlmostAvoid.source_321_lower` then derives a finite lower bound for the cardinality of the **actual permutations of Fin(N+t)** that admit at most t deletions and avoid pattern 321. For t≤B and delta=1−2t/(B−t+1)≥0, the bound is delta² binom(N+t,t)² t! times the sum of squared two-row hook values over B≤b≤N−b. Its hypotheses explicitly invoke the cited RSK shape enumeration, hook-length theorem and Greene/Dilworth deletion-distance implication, as well as the RSK sum of squared tail hook values t!. This proves the entire finite combinatorial comparison used in Section 321, not the externally cited RSK or asymptotic tails.
* `AlmostAvoid.unique_exact_means_unique_atMost` proves for any hereditary deletion predicate that a unique exact-t witness, t<n, is the unique successful deletion set of size at most t. A putative smaller set creates two distinct exact extensions by replacing a deleted element. `AlmostAvoid.fibre_deficit` proves the source finite fiber inequalities: eligible permutations ≤ presentations, bad permutations ≤ presentation-minus-permutation deficit, and bad presentations ≤ twice that deficit. `AlmostAvoid.unique_321_atMost` instantiates the actual 321 predicate.
* `AlmostAvoid.force_all_231` proves the deterministic two-disjoint-core-pair argument in the final 231 proof using literal permutation pattern 231. If every mark has two 231 witnesses using disjoint core pairs, with all pair supports disjoint across marks, then an avoiding deletion set of at most the marked-set cardinality must equal the marked set. The finite proof counts two disjoint hits per retained mark, giving precisely the charging contradiction t−r+2r>t for r>0.

The manuscript credits Brignall–Ekhad–Smith–Vatter, the classical Greene/RSK/Dilworth and hook-length results, and He for the already resolved fixed-budget generating-function conjecture; these credits remain unchanged. This formalization does **not** assert proofs of the cited RSK/Greene results themselves, exact presentation-insertion enumeration, binomial/Catalan asymptotics, the random pointed-tree stopping estimates, or the full 231 or 321 asymptotic limit. The actual finite combinatorial comparison and deterministic uniqueness arguments are the formalized components.

## Reproduction

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script validates the source hashes, builds all six modules into a fresh temporary directory, reimports them, and compares all 54 theorem axiom reports byte-for-byte. Only the standard axioms propext, Classical.choice, Quot.sound are permitted. No custom axioms, admissions, native_decide, or precompiled local object files are used.
