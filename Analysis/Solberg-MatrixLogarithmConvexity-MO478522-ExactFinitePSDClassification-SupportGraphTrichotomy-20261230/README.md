# Matrix logarithm convexity: exact finite criterion

Tom Solberg asked in 2024 whether the function
f(x) = Σ_i x_i log((Cx)_i)
is convex on the probability simplex for every positive definite nonnegative correlation matrix C.

The answer is negative already for a strictly positive rational 3×3 matrix; dimensions one and two are affirmative.

This manuscript gives a complete finite criterion for every symmetric nonnegative matrix with positive diagonal. Merge identical rows, require the representative matrix C₀ to be positive definite, and let B=C₀⁻¹. Convexity is equivalent to positive semidefiniteness of every explicit matrix

Mₖ = diag(C₀eₖ)B + B diag(C₀eₖ) − eₖeₖᵀ.

The same criterion determines strict convexity and gives an exact polynomial-time test for rational input. A further structural consequence is that the support graph must be a union of cliques, with a sharp trichotomy over prescribed correlation-matrix support patterns.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact rational counterexample check](check_certificate.py)
- [Original question, MathOverflow 478522](https://mathoverflow.net/questions/478522/proving-this-function-is-convex)

[Companion: arbitrary nonsymmetric matrices and directed support patterns](../Solberg-MatrixLogarithmConvexity-NonsymmetricAllMatrices-ProportionalRowCriterion-DirectedSupportTrichotomy-20261230/README.md)

[Lean formalization of symmetric finite Hessian and singular kernel classes](Lean/MatrixHessian/README.md)

[Full canonical row quotient and simplex-tangent Hessian criterion in Lean (73 declarations together)](Lean/ClassQuotient/README.md)
