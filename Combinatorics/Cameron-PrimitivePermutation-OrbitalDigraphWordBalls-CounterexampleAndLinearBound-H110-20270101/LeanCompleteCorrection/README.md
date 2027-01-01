# Lean: Cameron H110, degree-five counterexample and universal linear corrected bound

Parent manuscript: [Cameron H110](https://github.com/blakestone-x/math/tree/488226004906554862c88899de3dc2f7aa8070a9/Combinatorics/Cameron-PrimitivePermutation-OrbitalDigraphWordBalls-CounterexampleAndLinearBound-H110-20270101).

The formalization uses the actual positive words in arbitrary generators of finite permutation groups. `PrimitiveGenerators` asserts transitivity of the generated subgroup and that every equivalence relation invariant under that subgroup is discrete or indiscrete. This is the usual primitive-action condition.

- `S5_generates`, `S5_primitive` establish the explicit group is the full symmetric group on five vertices, hence primitive.
- `mem_pairs5` proves exact equality of finite word-ball enumerator and the mathematical edge relation; `radius4_exact`, `sink5_closed`, `radius5_reach_verified` give the exact radius-4 obstruction and radius-5 strong connectivity. `actual_H110_counterexample` combines these in the literal primitive-group model.
- `short_positive_transitive` proves the n−1 point-action bound without inverse letters.
- `strong_components_drop` proves the component count strictly decreases unless strong, after a nontrivial SCC has appeared. The proof uses the actual quotient SCC setoid, coarsening surjection and invariant-partition contradiction.
- `initial_scc_bound` extracts distinct source and sink SCCs of size ≥2 using the quotient partial order and an explicit injection of its SCC set plus two extra vertices into the original vertex set.
- `corrected_linear_bound` proves D_(2n−4) is strongly connected for every primitive group with n≥4, and `small_degree_bound` proves the radius n−1 bound for n=2,3.

The full universal correction (Theorem 2) and the explicit degree-five refutation of H110 are formalized. The entire parametric composite n−1 family of Theorem 1 is not included in this package. Finite computations use normal kernel checking; no unchecked evaluation.

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Set `MATHLIB_ROOT` and `LEAN_BIN`, run `bash build.sh`; six modules compile independently, and 74 reported names are checked against fresh-import reports.
