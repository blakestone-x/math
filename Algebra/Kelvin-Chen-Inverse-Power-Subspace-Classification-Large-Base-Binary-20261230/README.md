# Inverse-power subspaces over finite fields

Let q = 2^h, gcd(k,n) = 1, and π(x) = x^{−(q^k+1)}, with π(0) = 0. This note proves the complete equal-dimensional subspace-image classification for q ≥ 2r, where r is the subspace dimension, and for dimension two for **every power of two**, including q = 2. The only positive-dimensional candidates in those ranges are scalar multiples of odd-degree subfields and of the cubic trace-zero plane.

In addition, for the binary problem, every proper admissible subspace has dimension at most half the ambient dimension, except the known cubic trace-zero plane. This follows from indicator polynomials, generalized Moore determinants, and cyclic binary carrying.

The proof uses rational interpolation and simple-pole cancellation in large base fields, and a separate quadratic/Vieta argument in the binary plane case. It also classifies the bilinear form parameters of permutations A(x) + L(x^{q^k+1}) in these same ranges, retaining all linear-map and radical prerequisites.

**Prior work and limitations.** [Ruikai Chen, arXiv:2612.46533v1](https://arxiv.org/abs/2612.46533v1), specifically Corollary 10 and the following problem, is the primary source; Proposition 11 provides the sufficiency families, Theorem 23 already gives the complete (k=1) result (and (k=n−1) by Frobenius equivalence), and Lemma 25/Theorem 26 and Lemma 7 provide prior form classification and realization methods. [Chase–Lisoněk, arXiv:2110.15582v1](https://arxiv.org/abs/2110.15582), Problem 3.7, is the binary compatible-subspace question for odd ambient degree: they establish the cubic examples and report exhaustive two-dimensional exclusions through (n=17). Their exponent is inverse to ours in odd degree, so the present binary plane result resolves that dimension-two part. No classification for all higher-dimensional binary spaces, noncoprime (k,n), odd-characteristic fields, or cryptographic construction is claimed. Literature searches cannot guarantee priority.

[Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Finite-field checker](checker.js) · [High-rank arithmetic checker](high-rank-checker.js) · [Verification](VERIFICATION.md).
