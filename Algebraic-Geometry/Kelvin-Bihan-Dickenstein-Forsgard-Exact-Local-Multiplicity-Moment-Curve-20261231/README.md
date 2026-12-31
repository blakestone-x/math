# Exact local multiplicity of the moment-curve sparse systems

Bihan, Dickenstein and Forsgård conjecture in the introduction of [arXiv:2402.08410v2](https://arxiv.org/abs/2402.08410v2) that their explicit finite-difference system in dimension n and codimension m has local intersection multiplicity C(n+m,n) at the all-ones point. Their Theorem 7.4 gives the lower bound and Proposition 7.6 proves equality for n=2.

The accompanying proof establishes equality for every n,m≥1, and more generally for arbitrary distinct complex moment nodes with the moment-annihilating coefficient space. In logarithmic coordinates, assigning weight j to coordinate u_j gives a local associated graded algebra with Hilbert series

    product_{i=1}^n (1-q^(m+i))/(1-q^i).

This is the Gaussian binomial coefficient; evaluating at q=1 gives the exact length. The proof uses the recurrence for the coefficients of exp(sum u_j z^j), which proves that the consecutive initial forms have only the origin as their common zero, followed by a precise regular-sequence filtered argument.

Scope: this is the equality conjecture for the source's explicit family, not the wider maximum-multiplicity conjecture over arbitrary sparse systems, or a solution to its real-root perturbation question. The newer global positive-root result [Bihan 2026](https://arxiv.org/abs/2612.02674v1) uses different systems and is distinct.

See paper.tex for the analytic proof and VERIFICATION.md for review and priority scope.
