# Lean: the diamond seed's exact all-address critical transfer bound

Source: Alves–Baldasso–Moreira–Teixeira, *Percolation on hierarchical lattices*, arXiv:2606.11503v1, Eq. (7.8) and §12 Question 2. The included exact source lemma supplies the finite all-address transfer and invariant-cone argument.

## Actual theorem

`ABMT.exact_diamond_all_addresses` proves for every positive real p satisfying p²+p=1 that:

* the actual four-edge seed's Bernoulli terminal-crossing probability at p is p, and its derivative at p is 4p²;
* for every finite address, with arbitrary orientation of every marked seed edge, the product of its actual 3-state deleted-edge transfer matrices applied to the initial both-endpoints state is entrywise nonnegative, its third entry is at least p² times its total mass, and its total mass is at least (2p²)^n;
* (4p²)(2p²)>1, the strict comparison of scale growth with the uniform critical survival bound.

The transfer definition sums the exact Bernoulli weights over all Boolean open-edge configurations with the marked edge excluded. No assumed table of graph connectivity is used. `reached_iff` proves that the finite breadth-first flood equals the actual reflexive-transitive closure of undirected open-edge adjacency; saturation follows from the vertex-count bound. The 144 diamond coefficient counts and five full-crossing coefficient counts are then kernel-computed from the literal graph, not asserted as input. `oriented_diamond_matrix` proves that reversing an edge orientation swaps the first two endpoint columns and gives the exact L/R matrices in the manuscript. The full seed is represented by the same four edges plus a deleted inert loop at the left terminal, so its crossing probability is the corresponding exact left-to-both row event.

This is the finite-graph and finite-address mathematical component of the quenched exceptional-time work. No claim is made here to have formalized the stochastic dynamics, random-address Lyapunov limit, Hausdorff dimension, or the decorated-seed nonexistence results.

## Reproduce

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set `MATHLIB_ROOT` to the pinned checkout with its imported libraries built, and `LEAN_BIN` to the pinned Lean binary, then run `bash build.sh`. The script builds five modules in a fresh temporary directory and compares theorem axiom reports with a fresh import. No native decision, admissions, or nonstandard axioms accepted.
