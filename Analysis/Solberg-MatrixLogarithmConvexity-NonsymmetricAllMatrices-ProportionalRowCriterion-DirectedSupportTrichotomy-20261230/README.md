# Matrix logarithm convexity without symmetry

A generalization of the symmetric matrix question posed by Tom Solberg in 2024, and of the exact symmetric criterion.

For an arbitrary nonnegative square matrix C with positive diagonal, convexity of Σᵢ xᵢ log((Cx)ᵢ) is equivalent to:

- Identical columns within every proportional-row class.
- An invertible representative matrix C₀, after collapsing those classes.
- Positive semidefiniteness of every explicit column matrix B diag(C₀eₖ) + diag(C₀eₖ)Bᵀ − eₖeₖᵀ, where B=C₀⁻¹.

The reduced function is strictly convex even on the closed nonnegative orthant. Convexity forces the directed positive-entry relation to be transitive; every transitive pattern has a rational invertible convex example. For unit-diagonal matrices with entries at most one, the paper gives the exact classification of support patterns on which all, some or none are convex.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Symmetric companion](https://github.com/blakestone-x/math/tree/2050608428cc2986ac8687d5fc57a6d1001f41d3/Analysis/Solberg-MatrixLogarithmConvexity-MO478522-ExactFinitePSDClassification-SupportGraphTrichotomy-20261230)
- [Original source question](https://mathoverflow.net/questions/478522/proving-this-function-is-convex)
