# Sharp crossing counts and prescribed-time inverse design for the Markovian Mpemba effect

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

The Mpemba effect is a reversal in the order of relaxation of two systems. For the weighted Hilbert distance of a reversible finite-state Markov chain, this work establishes both a universal limit and an exact inverse design:

- An $n$-state system can have at most $n-2$ isolated distance crossings.
- For any fixed noncollinear preparations with distinct weighted distances, every list of up to $n-2$ positive crossing times can be realized exactly. This includes fixed Gibbs energies with at least three distinct levels and two distinct initial temperatures on the same side of the bath.
- Every realizable exponential-polynomial distance-difference shape is characterized by a rank-two Schur–Horn coefficient budget, up to a common exponential damping factor.

The construction uses strictly positive reversible rates and is compatible with symmetric Arrhenius barriers when the common prefactor is freely chosen. The result is specific to the weighted Hilbert metric; it does not claim experimental water-freezing behavior or universality across other distance measures.

[Lean 4: exact rank-two orthonormal-basis diagonal realization](Lean/RankTwoDiagonal/README.md). The classical rank-two diagonal budget is proved constructively; the generator construction and prescribed-root theorem are given in the paper.
