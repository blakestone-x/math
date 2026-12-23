# Polynomiality without effectiveness for every nontrivial finite group

[Paper (PDF)](paper.pdf) • [TeX source](paper.tex) • [Optional recurrence checker](check.py)

Every nontrivial finite group admits a faithful integral affine action on a lattice polytope with polynomial but noneffective equivariant Ehrhart numerator. Thus the trivial group is the only finite group for which polynomiality always implies effectiveness. The proof builds a prime cyclic counterexample by adapting the earlier prism/simplex free-join method, and then induces over all cosets of a prime-order subgroup. The explicit dimension bound is |G|²+2|G|+[G:Cℓ]−1.

This is a group-by-group strengthening of the earlier disproof of Stapledon's Effectiveness Conjecture, not the first disproof. Prior order-two and S3 examples are credited, including Ziegler's free-join construction discussed by [Clarke, arXiv:2610.17988v1, Example 9.2](https://arxiv.org/abs/2610.17988v1), and [Ziegler–Chalmers, Preprints 202611.1588](https://www.preprints.org/manuscript/202611.1588). The free-join formula for separate factors and prism computations are in [Stapledon, arXiv:2311.17273v3](https://arxiv.org/abs/2311.17273v3). No minimum dimension is asserted.

Two independent internal mathematical audits passed (not external peer review or formal Lean verification). Literature scope and limitations are documented in the source and audit receipts. The exact supplemental checker covers admissible prime/coset-cycle profiles and is not a proof dependency.
