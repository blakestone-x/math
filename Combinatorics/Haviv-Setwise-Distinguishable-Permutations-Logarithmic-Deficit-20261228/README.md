# Setwise distinguishable permutations: the logarithmic-order deficit

For Haviv's MFCS 2026 extremal family, we prove $c4^n/n^3\le m(n)\le C_n$, where $C_n$ is the Catalan number. Thus $2n-\log_2 m(n)=\Theta(\log n)$, improving both original bounds and resolving the order of the concluding gap. The lower construction connects unique maximum displacement to a fixed-area Motzkin excursion, and the upper bound uses the Boolean-cube tensor representation and Schur–Weyl theory.

Exact polynomial exponent and the stronger covering/fixed-cardinality construction remain open; no kernelization lower-bound improvement claimed.

[Proof](Proof.md) · [Independent audit A](Audit-A.md) · [Independent audit B](Audit-B.md) · [Primary source](https://doi.org/10.4230/LIPIcs.MFCS.2026.83). Two internal cold audits; priority provisional.

**Algorithmic application:** [Catalan upper bound for arbitrary split-graph list obstructions](Split-List-Coloring-Catalan-Upper/README.md), improving the original kernel vertex upper exponent by a factor of order q via existing transfer. No lower bound improvement.
