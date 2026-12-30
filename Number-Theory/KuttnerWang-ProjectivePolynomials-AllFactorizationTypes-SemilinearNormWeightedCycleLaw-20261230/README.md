# Exact Factorization Laws for Generalized Projective Polynomials

A complete joint law for the ordinary irreducible factorization degrees of all generalized projective polynomials sharing one separable linearized polynomial, for arbitrary characteristic, dimension, coefficient field, scalar field, and every divisor of the scalar group order.

The law is an explicit weighted rational-canonical distribution on the general linear group over the common fixed subfield. Equivalently, sample an ordinary uniform invertible matrix and condition on a prescribed number of independent random vectors jointly generating its matrix module. The probability of acceptance is exactly (1-1/q), where (q) is the order of the coefficient field. The unconditioned model approximates all coupled factorization patterns with total variation error at most (1/q), uniformly in all other parameters. There is also a sharp first-order coefficient for ordinary projective factorization and an exact criterion for which norm classes occur.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact arithmetic diagnostic](check.py)
- [Diagnostic output](check.out)
- [Verification](VERIFICATION.md)

The ten-case diagnostic uses only Python's standard library. Run `python check.py` to compare exact joint factor counts over finite fields with the weighted norm model.

Source: [Kuttner–Wang, arXiv:2611.18927v1](https://arxiv.org/abs/2611.18927), whose irreducibility classification/count and simple central-polynomial mechanism are credited. Shintani norm descent, Ore and Le Borgne's skew module theory, deterministic Frobenius matrices, McGuire–Sheekey root counts, Jia et al.'s two-dimensional factorization, Fulman's general-linear cycle indices and classical finite-field reachability formulas are also credited. The new theorem concerns the exact weighted joint law and uniform error, not the first study of projective factorization or random generating vectors.

