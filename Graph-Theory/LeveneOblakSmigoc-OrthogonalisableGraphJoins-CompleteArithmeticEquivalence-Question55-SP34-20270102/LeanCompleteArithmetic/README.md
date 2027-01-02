# Complete arithmetic classification for Levene–Oblak–Šmigoc Question 5.5

[Immutable source manuscript](https://github.com/blakestone-x/math/blob/748cdeae5082d10ded26aba19b5029b1b70f37b1/Graph-Theory/LeveneOblakSmigoc-OrthogonalisableGraphJoins-CompleteArithmeticEquivalence-Question55-SP34-20270102/proof.md).

Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the pinned Mathlib cache and dependencies.

The literal binary-incidence property `Interior` uses finite rows whose left and right subsets have equal cardinality, with specified column counts and a shared row for every left/right coordinate pair. `Compatible` adds the exact binary endpoint allowances (zero, one or two) while retaining positive interior column counts. `BasicTests`, `FullTests`, and `StrongTests` express the original arithmetic Conditions (1), (1)–(2), and (1)+(12), with source star-count and cumulative cap identities proved.

For all positive k≤l, ψ=ceil(l/k), the main theorems are:
- `JoinIncidence.exact_SP34_equivalence`: `Compatible` and `FullTests` are equivalent for all size vectors of the given lengths if and only if r=l−(ψ−1)k equals one or d=ψk−l is less than ψ.
- `JoinIncidence.exact_SP34_all_conditions`: all three distinct arithmetic/incidence properties (including `StrongTests`) are universally equivalent if and only if d<ψ.

The proof constructs the cyclic balanced fill and single-exception partition, reduces arbitrary positive component sizes to equal totals by bounded integer allocation, extends using paired singleton token rows, and proves the explicit padded counterexample by full-row saturation. The necessary singleton inequality is separately derived from the actual finite-row cardinal capacity. The exceptional r=1 counterexample to the stronger original Condition(i) is also explicit.

Scope: the entire arithmetic classification underlying both named manuscript results is formalized. The cited prior graph inverse-eigenvalue/orthogonal-realization equivalence is not formalized in this module, and no additional graph spectral theorem is asserted as a Lean axiom or checked theorem.
