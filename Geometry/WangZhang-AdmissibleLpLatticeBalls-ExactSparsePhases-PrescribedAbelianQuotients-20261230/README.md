# Admissible lattice ℓp-balls at large exponents

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

A lattice containing the integer lattice is admissible if its closed unit ℓp-ball contains only the origin and signed coordinate vectors. This paper determines:

1. **Exact sparse phases.** For n ≤ 2^(p+1) − 1 every admissible quotient is elementary abelian of exponent two. The lattice problem is exactly a binary linear-code optimization. Uniformly below n = (2 − δ)2^p, for fixed δ > 0 and sufficiently large p, the exact maximum index follows from the Griesmer sum, including the integer phase thresholds.
2. **All fixed finite quotients.** The sharp leading minimum dimension as p tends to infinity is explicit for every nontrivial finite abelian group, in terms of its smallest odd prime torsion rank or its 2-power torsion subgroup sizes.
3. **All real p ≥ 1 for fixed 2-groups.** A dyadic Fourier recurrence gives the exact fractional dimension optimum. The true integer minimum is strictly above that value and at most |G| − 1 above it.

This studies the large-exponent and prescribed-quotient regimes of [Wang–Zhang, arXiv:2612.41649v1](https://arxiv.org/abs/2612.41649v1), not their separate fixed-p large-dimension limit question. The coding arguments credit Griesmer and Solomon–Stiffler, and the lattice reduction uses the standard Construction A and extension-lattice viewpoint.


## Complete sparse-phase formalization

[Lean: all-p finite quotient classification and actual attained uniform large-p maximum index](Lean/BinaryLatticeExactPhase/README.md). The fixed-p normalized limit and general prescribed-quotient asymptotics remain separate.
