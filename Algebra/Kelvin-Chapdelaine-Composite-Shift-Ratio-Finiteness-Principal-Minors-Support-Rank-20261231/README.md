# Composite-order single-shift ratio finiteness

This companion addresses the explicit ratio-variety finiteness question in [Chapdelaine, arXiv:2612.46650v1](https://arxiv.org/abs/2612.46650v1), Section 2.

- A nondegenerate radical quotient of order n with a principally nonsingular Fourier matrix gives finiteness even for the relaxed equations, with explicit quotient complete-intersection length exactly 2^(n−1). This is a scheme length, not a claim of simplicity.
- A separate full-column-rank test uses the actual coset-product constraints, even when principal minors are singular.
- Exact rank certificates and known principal-minor results prove actual ratio finiteness at every abelian group order from 2 through 11, for every symmetric bicharacter, nonzero shift and either normalization.
- The principal-minor criterion supplies infinite composite families, including towers with arbitrarily many prime factors. No general squarefree or arbitrary-group claim is made.

The source's prime-order projective argument and finite distinguished pair, previous elementary-two-group classification, and cited principal-minor theorems are credited explicitly. The December 2026 order-210 counterexample to all-squarefree principal nonsingularity is a limitation of the method, not a counterexample to ratio finiteness.

## Reproduce
Run `python3 check.py` and `python3 independent_check.py` (standard library only). Each checks 66 nondegenerate pairings, 462 shifts, 27,680 admissible support-rank tests, and 12,634 excluded supports. Both have zero failures.

- `manuscript.tex` and `manuscript.pdf`: statements and proofs.
- `VERIFICATION.md`: independently reviewed scope, source checks and exact replay counts.
- `checker-output.txt`, `independent-checker-output.txt`: actual replay output.
