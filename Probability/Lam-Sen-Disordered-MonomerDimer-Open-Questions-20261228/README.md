# Central limit theorems in disordered monomer–dimer models

**Status:** independently internally audited; priority provisional. [Lam–Sen, RSA (2025), §4](https://arxiv.org/abs/2208.02151) Questions 1 and both clauses of 3: free energy and Gibbs expected dimer count obey disorder-standardized CLTs on all bounded-degree graphs of positive edge density with only finite second moments, including exponential volume growth; averaged dimer count disorder variance is bounded below linearly in the edge count for every fixed nondegenerate iid edge law, including atoms, without moment restrictions. Mechanisms: complex fugacity gradient localizes resampling increments, L² clipping, and local ANOVA change of measure. Prior real locality and Chatterjee coupling are credited. No sampled matching or zero-temperature claim; Question 2's explicit sparse Erdős–Rényi example is treated separately below.

[CLTs](CLT-Finite-Second-Moment.md) · [audit A](CLT-Audit-A.md) · [audit B](CLT-Audit-B.md) · [general variance theorem](Variance-NonGaussian.md) · [audit A](Variance-Audit-A.md) · [audit B](Variance-Audit-B.md).

## Sparse random graphs: Question 2

[Quenched CLT](Sparse-ER-Quenched-CLT.md) · [audit A](Sparse-ER-Audit-A.md) · [audit B with independent cavity-log localization](Sparse-ER-Audit-B.md). Both free energy and Gibbs averaged dimer count, conditionally centered and scaled given G(n,c/n), converge in graph probability to a normal law for fixed c>0 and finite second-moment weights. No joint annealed centering/variance or arbitrary stochastic-degree graph claim. 

## Joint graph-and-disorder fluctuations

[Annealed theorem](Sparse-ER-Joint-Annealed-CLT.md) · [audit A](Joint-Audit-A.md) · [audit B](Joint-Audit-B.md). Both free energy and Gibbs averaged dimer count, centered by unconditional graph-and-disorder mean and normalized by actual joint variance, converge to a standard normal for G(n,c/n) and finite second moment disorder. Verifies prior Wemheuer local approximation theorem and uses activity-weighted clipping. No limiting variance constant or Gibbs-sampled claim.
