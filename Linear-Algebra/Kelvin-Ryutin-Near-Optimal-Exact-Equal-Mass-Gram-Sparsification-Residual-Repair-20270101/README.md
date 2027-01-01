# Near-optimal exact equal-mass Gram realizations

The theorem gives a rank-dependent bound on the number of equal atoms needed to realize a prescribed positive semidefinite Gram matrix exactly, within a factor 1+ε of the best attainable height on any probability space. For fixed accuracy and bounded spectral ratio the sufficient number is O(rank), which has optimal rank order.

The construction sparsifies an augmented optimal representation (including its mass), rounds positive weights by exact amplitude rescaling, and repairs the PSD residual with Ryutin's uniform-height theorem. The supplementary exact I₂ formula illustrates nonmonotonicity in atom count and a necessary Ω(1/ε) all-m threshold.

Prior Carathéodory and equal-mass constant-factor observations, Ryutin's Eq. (4), BSS and classical flat-orthogonal matrix work are credited. No optimal accuracy exponent or computational oracle for the unknown optimum is claimed. Read paper.tex and VERIFICATION.md.


## Exact two unit columns for every correlation and atom count

[New theorem](Two-Unit-Columns-All-Correlations/README.md) gives the exact minimum height for two unit Gram columns with correlation ρ∈[−1,1] and every admissible m. Deficit-simplex sign intervals determine the least scalar deficit by finite elementary inequalities; the prior identity-matrix parity result is recovered. No arbitrary rank-two or unequal-diagonal classification. [PDF](Two-Unit-Columns-All-Correlations/paper.pdf) · [TeX](Two-Unit-Columns-All-Correlations/paper.tex) · [verification](Two-Unit-Columns-All-Correlations/VERIFICATION.md).

- [Joint rank–accuracy lower obstruction Ω(r/ε), with matching Θ(r/ε) all-count threshold for the explicit sign-column family only.](Joint-Rank-Accuracy-Obstruction/README.md)
