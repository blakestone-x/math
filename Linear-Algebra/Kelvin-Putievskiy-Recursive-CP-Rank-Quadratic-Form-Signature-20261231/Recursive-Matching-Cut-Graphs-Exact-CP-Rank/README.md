# Exact CP rank of pair-interaction tensors on recursively matching-cut graphs

A matching cut partitions a graph into two induced sides with crossing edges forming a matching. Every graph recursively decomposable into forests by such cuts has an exact ordinary CP-rank formula over **every field**, allowing arbitrary singular and rectangular edge matrices.

For a pair-only tensor (constant, singleton and pair entries; no higher interactions), let b be the sum of edge matrix ranks and d the number of singleton vectors outside their incident edge-image span. When d=0 let C be the attainable central scalars obtained by distributing each singleton among incident image spaces and adding the canonical edge bilinear pairings.

The exact rank is

- b+d if d>0;
- b if d=0 and the central entry belongs to C;
- b+1 otherwise.

The set C is always either one scalar or the whole field, decidable by linear and multi-affine coefficient tests. This covers arbitrary subgraphs of hypercubes, rectangular grids, triangle-free cactus graphs (all unicyclic graphs with cycle length at least four), and finite Cartesian products and subgraphs of these classes, including odd toroidal grids.

At recursive level r the edge sum scales by r and d remains fixed. For a singleton C={κ} the correction is exactly whether σ_r(c0−κ) is nonzero, where σ_r is the significance-weight sum. The result includes finite fields, characteristic two and σ_r=0, provided the radix product is nonzero.

The proof's new step is matching-cut closure: grouped tensor flattening, quotient dimension lower bounds from the exact side graphs, Sylvester rank amplification, then disjoint projected factor bases and a Schur complement to establish scalar necessity. The [preceding forest theorem](https://github.com/blakestone-x/math/tree/cb995a3f6daccc665c5e0e1034bae33b0bdcf302/Linear-Algebra/Kelvin-Putievskiy-Recursive-CP-Rank-Quadratic-Form-Signature-20261231/Forest-Pair-Interactions-Exact-CP-Rank) and classical exact rank-one slice substitution are credited. This is not a formula for arbitrary cyclic graphs or multiplicative graph tensors. A known obstruction outside the class is the scalar all-one pair tensor on K_{3,3}, with zero singleton and central terms: over the complex numbers it is the six-party tensor W_3 ⊗ W_3, of rank 8 rather than edge sum 9 (Christandl–Jensen–Zuiddam, [arXiv:1705.09379v4, Proposition 14 and Remark 16](https://arxiv.org/abs/1705.09379), with Chen–Friedland lower bound credited). This is a prior counterexample, not a new theorem.

- `paper.tex`, `paper.pdf`: analytic proof and precise class.
- `checker.py`, `checker.out`: modular constructive checks (Python 3 standard library).
- `rank-bfs.js`, `rank-bfs.out`: actual exhaustive rank over F2 of all binary four-mode C4 profiles (Node.js).
- `VERIFICATION.md`: exact evidence and scope.

Source: [Putievskiy, arXiv:2612.48704v1](https://arxiv.org/abs/2612.48704), Remark 7.10 and Conclusion.
