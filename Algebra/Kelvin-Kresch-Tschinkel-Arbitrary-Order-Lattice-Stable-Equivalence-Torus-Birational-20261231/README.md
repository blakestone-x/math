# Effective stable equivalence of arbitrary lattices and algebraic tori

**Status:** Complete proof within the stated adequate-support scope; two independent internal analytical audits passed. External review and priority confirmation pending.

## Main result
Given an explicit integral order in a semisimple rational algebra, arbitrary lattices (M,N), and finitely many stabilizer types whose sum has adequate rational support, one can decide in finite time whether adjoining sums of those types makes (M,N) isomorphic. An affirmative answer produces explicit multiplicities and an integral unimodular intertwiner.

For arbitrary finite groups, this decides stable permutation equivalence and stable equivalence upon adding free group-ring lattices. In particular it decides **stable birational equivalence of algebraic tori given their explicit character lattices over a common finite Galois splitting extension**, in any characteristic.

## Mechanism
The recent Kresch–Tschinkel effective subgroup computation in projective (K_0) (arXiv:2612.49039, Theorem 3.2) is applied to the endomorphism order of the sum of the two input lattices and all stabilizer types. A positive group-membership relation initially gives an isomorphism after an auxiliary arbitrary summand. Local Krull–Schmidt cancellation and two copies of each allowed stabilizer put that summand within the scope of classical Jacobinski–Swan cancellation. This removes it. The torus application uses the classical flasque-class criterion.

## Scope and attribution
This is an arbitrary-pair decision algorithm, not an independent computation of the arithmetic (K_0) theorem. The single-lattice stably permutation test is already Kresch–Tschinkel Corollary 3.3; the arithmetic cancellation and torus criteria are also classical. Prior work on effective low-dimensional torus classification and flasque resolutions is credited in the manuscript.

No ordinary birational equivalence algorithm, rational map construction, practical complexity estimate, inadequate-support criterion, or fixed quotient classifying entire arbitrary lattice families is claimed.

- [Proof (LaTeX)](paper.tex)
- [Verification](VERIFICATION.md)
- [Kresch–Tschinkel source](https://arxiv.org/abs/2612.49039)
- [Hijikata cancellation theorem](https://doi.org/10.2969/jmsj/04930431)
- [Hoshi–Yamasaki torus criterion](https://arxiv.org/abs/2112.02280)


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

[Finite-family extension: effective Presburger monoid presentation, canonical representatives and first-order decision](Finite-Family-Presburger-Monoid/README.md). This stratifies by support unions rather than assuming a single auxiliary $K_0$ quotient.
