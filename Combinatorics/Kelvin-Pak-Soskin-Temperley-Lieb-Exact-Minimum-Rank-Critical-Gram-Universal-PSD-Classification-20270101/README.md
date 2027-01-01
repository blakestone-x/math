# Exact rank and PSD laws for Temperley–Lieb immanants

Theorems over all fields (including finite fields) give the exact minimum rank n−m of a nonzero evaluation of a Temperley–Lieb diagram immanant with m cups per row, via an explicit binary block witness isolating one basis element. They identify the intersection of the TL span with each determinantal ideal over every commutative unital ring. At the critical rank, the matrix of immanants indexed by pairs of partial link patterns factors through binomial(n−m,m) coordinates, sharply over every infinite field. For Hermitian positive semidefinite inputs this factorization is a Gram factorization.

**Complete classification:** for fixed n,m and prescribed input rank r, every positive semidefinite input has a PSD link-pattern matrix if and only if m≤1 or r≤n−m. A rank-three positive Gram matrix on four vertices produces a negative diagonal; block sums and small positive diagonal updates give all excluded ranks. For one cup at positive definite inputs the rank is n minus the number of connected components of the nonzero off-diagonal support graph.

Primary source: [Pak–Soskin, arXiv:2612.47933v1](https://arxiv.org/abs/2612.47933v1), Lemma 5.1. Classical prior [Rhoades–Skandera (2005)](https://doi.org/10.1007/s00026-005-0268-0) already provides TNN isolation, complementary-minor and Dyck triangular identities, generalized Cauchy–Binet, and block factorization. The present witness is binary and attains the exact minimum rank, and the critical-rank coordinates and complete PSD classification are the focus. The one-cup proof uses the classical [Fiedler inequality](https://doi.org/10.1016/j.laa.2015.07.016). No solution to the source's general complexity questions, or claim concerning arbitrary KL immanants.

## Files
- `paper.pdf`, `paper.tex`: theorem statements and complete proofs.
- `verify.py`, `verify.out`: exact Bareiss determinant / rational rank / PSD checker and expected output.
- `VERIFICATION.md`: audit scope, reproduction instructions and limitations.

`python3 verify.py` needs only the Python standard library.

