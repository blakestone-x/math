# Two refinement scales for Gaussian entropic trajectory reconstruction

A stationary Hilbert-valued Ornstein--Uhlenbeck reference with covariance operator A and rate α is fitted at every point of a uniform grid of spacing h, with regularization ε. The exact reconstructed grid law and conditional bridges are those of Georgakis–Panaretos (arXiv:2612.46966v1, Section 7).

The weak path limit depends on h/ε: if this tends to λ, the eigenmode of covariance a has effective OU rate α/(1+2αaλ), including a constant random path when λ=∞. The proof gives a mean-square uniform path coupling.

The total variation limit instead depends on ε/√h. At critical ε/√h→c∈(0,∞), the log likelihood converges to a Gaussian under both laws with means ∓I/2 and common variance I=2α²Tr(A²)/c²; both relative entropies tend to I/2 and total variation tends to 2Φ(√I/2)−1. It tends to zero at c=∞ and one at c=0.

Thus h≪ε≪√h gives weak convergence to the original OU law but total variation tending to one.

The source fixed-ε convergence and earlier fixed finite-graph formulation are credited. The analysis concerns a common-rate stationary OU reference, not general Hilbert path references.

[Manuscript](manuscript.pdf)
