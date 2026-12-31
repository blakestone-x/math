# Exact asymptotic singular ladders of block-recursive matrices

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Diagnostic source](verify.py) · [Diagnostic log](verify.log)

Addressing the singular-value/conditioning question in Putievskiy arXiv:2612.48704v1, we give exact extreme singular-value limits for arbitrary real rectangular generators. The top values normalized by B^{3(r−1)/2} converge to those of an explicit compact arrowhead. The j-th smallest positive singular value normalized by B^{(r−1)/2} converges to the j-th ordered element of the geometric multiset B^t σ_i(W), where W is the orthogonal interaction matrix and t≥0. Thus the bottom ladders ignore arbitrary border defects. The positive condition number has an exact geometric equivalent, the empirical logarithmic spectrum converges uniformly to the uniform law, and symmetric generators admit signed ladders.

The proof is a Schur reduction of the arrowhead followed by a Moore–Penrose inverse projection estimate. Earlier exact doubly affine compounding is credited; the claims are asymptotic for arbitrary borders, not a formula for every finite singular value. The diagnostic uses exact Sympy ranks and Penrose identities and high-precision mpmath singular probes.
