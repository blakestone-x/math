# Sharp exact tree distance factor for the finite Poisson model

Source: Chiclana–Norris–Peres–Zhai, [proof](https://github.com/blakestone-x/math/blob/47a87aafb1eff97dea28a132e0d5e8d5dc1c113e/Probability/ChiclanaNorrisPeresZhai-TreeHittingTimeNonconcentration-ExactDistanceSharpBound-AndUniformSizeDistanceLogarithmicPhase-20270102/proof.md).

- `TreeHit.tree_moment_sharp_distance` proves the upper bound for every finite Mathlib simple tree, for literal first and second raw-moment and Green occupation Poisson equations, with nonnegative occupation potential and zero boundary.
- `TreeHit.sharp_actual_profile` constructs for every positive distance n and positive error ε a literal finite simple tree of that distance, and actual functions satisfying all those equations, such that the denominator is positive and the squared mean to energy ratio is at least oddSum n−ε. The leaf multiplicities are explicit nonnegative integers, connectedness and acyclicity are proved, and the energy follows from exact finite neighbor sums and existence of the Dirichlet solution.
- `TreeHit.dirichlet_solution_exists` and `dirichlet_unique` prove existence and uniqueness for arbitrary finite connected simple graphs.
- No probability path-space identification, Theorem 2 log phase, or stronger stochastic law is asserted.

The first four modules agree byte for byte with the separately frozen upper-bound package. Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=... LEAN_BIN=... bash build.sh`; the script checks source and fresh-import axiom reports for all 130 declarations, permitting only the standard Lean axioms.
