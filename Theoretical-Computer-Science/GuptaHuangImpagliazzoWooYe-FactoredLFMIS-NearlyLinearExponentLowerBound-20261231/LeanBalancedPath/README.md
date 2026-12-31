# Lean: balanced lexicographic successor formulas and exact computation-grid substitution

Exact parent [near-linear exponent paper](https://github.com/blakestone-x/math/blob/45e285eb55bf9bcaddcb9441533a49fd7303ec9d/Theoretical-Computer-Science/GuptaHuangImpagliazzoWooYe-FactoredLFMIS-NearlyLinearExponentLowerBound-20261231/paper.md), 13329 bytes, Git blob `25354d42b925f07b37265ecf0feb5ea728da0a60`, SHA-256 `c85ba53c95d9b9ec06ebeb8914bb45085ebb68e55df7509590bdb9167a2e38a8`.

## Exact formal scope

This formalizes the source's full balanced carry Lemma 2 and the exact graph/leaf-count portion of the substitution in §3.

* `Digits.lean`: literal finite-digit lists, base-b rank, append identity, strict rank bound, injectivity at fixed length and existence of every rank. `LFMIS.immediate_lex_iff` proves adjacency by consecutive rank is precisely immediate successor in List.Lex order among lists of the same length.
* `Carry.lean`: `LFMIS.path_carry` proves the exact high-/low-block successor relation, including the wrap-only carry branch and no successor for the all-maximal tuple.
* `Formula.lean`: actual formula trees with one leaf per occurrence, full length-indexed tuple vertex set, Cartesian/tensor/union adjacency on flattened tuples, well-formed unions, and exact edge reversal preserving leaves/arity.
* `BasicPath.lean`: actual empty and single-wrap expressions, each exactly d leaves, with exact adjacency and full vertex set. `Final.wrap_exact_literal` identifies the unique wrap relation by all maximal digits and all zero digits.
* `Balanced.lean`: balanced recursive path expression and exact recurrence T(d)=T(floor(d/2))+T(ceil(d/2))+d, with proved bound d(1+Nat.clog 2 d). `Final.actual_lex_paths` proves existence for every b≥2, d≥1 with full original tuple sets, exact forward/reverse immediate lexicographic adjacency and that bound. No shared expressions are counted for free.
* `Grid.lean`: final state-symbol factor of arbitrary type S (allowed to differ from digit alphabet). The actual five-summand union of two ordered-digit-block graph products and final-state relation has the full tuple/state vertex set and exact directional adjacency in `LFMIS.grid_literal`. `grid_count` proves exactly 4d+6T(d)+5 leaves; `grid_bound` gives 10d+6d ceil(log₂d)+5. The final state-symbol edges are arbitrary predicates, so this is literal graph algebra independent of a particular machine.

The original Turing-machine history simulation, graph encoding construction-time bound, LFMIS greedy equivalence and deterministic time-hierarchy transfer of the near-linear exponent obstruction are not formalized. This package does not formalize a linear-exponent improvement; it proves the original balanced formula mechanism and exact substitution.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with imported dependencies built. Set MATHLIB_ROOT and LEAN_BIN and run ./build.sh. The script uses exact source checksums, fresh compilation, source and fresh-import reports on all 78 named declarations, and rejects warnings and nonstandard axioms. No overlay.
