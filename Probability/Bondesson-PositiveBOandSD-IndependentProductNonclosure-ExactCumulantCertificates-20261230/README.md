# Independent multiplication fails for positive BO and SD laws

This paper gives negative answers to Questions (iv) and (v) in Section 9, p. 1079, of Lennart Bondesson, *A Class of Probability Distributions that is Closed with Respect to Addition as Well as Multiplication of Independent Random Variables*, J. Theor. Probab. 28 (2015), 1063–1081, [DOI](https://doi.org/10.1007/s10959-013-0523-y).

- [Read the paper](manuscript.pdf) (4 pages).
- [LaTeX source](manuscript.tex).
- [Exact rational certificate](certificate.py): run `python certificate.py` using the standard library.
- [Verification](VERIFICATION.md).

Independent identically distributed shifted generalized Dickman factors yield a non-self-decomposable product; shifted compound Poisson exponential factors yield a product outside the Goldie–Steutel–Bondesson (GCMED or BO) class. Both failures hold for all sufficiently small positive intensity parameters, and explicitly at the same rational parameter 1/1,000,000. Smooth positive density counterexamples with left endpoint zero also follow.

Scope: this does not contradict Bondesson's GGC product theorem or assert whether the two products are infinitely divisible. Prior work on general positive ID nonclosure and the distinct product Thorin-measure reconstruction question is credited in the paper.

[Lean formalization](Lean/Bondesson/README.md): exact finite rational certificates and positive-measure contradictions.
