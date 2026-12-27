# Poisson limits for small divisors on the interval

**27 December 2026 · Proposed results**

[Manuscript](paper.pdf) · [Source](paper.tex) · [Independent internal review](reviews/divisors-review.md) · [Related papers](../reviews/spacing-prior.md)

Take the first $N$ Dirichlet eigenvalues of $-d^2/dx^2+\rho\xi$ on $(0,\pi)$ with standard real white noise and fixed nonzero $\rho$. Add $p$ different eigenvalues and compare with a sum of $p$ others. How close can the two answers get? The case $p=2$ is a small-divisor question for the cubic nonlinear Schrödinger equation raised by [Dong, Jian and Yuan](https://arxiv.org/abs/2606.22426v1) on pp. 5–6. Their [subsequent Theorem 3.3](https://arxiv.org/abs/2609.22808v1) gives exact nonvanishing for all finitely supported nontrivial integer combinations.

* Theorem 1 proposes Poisson limits for all fixed orders $p\ge2$, independently across orders and jointly with the original noise. Encode each unordered pair of disjoint subsets by a signed row $c$. Write $d_c=\sum c_i i^2$, $s_p^2=p\rho^2/\pi$. Multiply the absolute differences by
$$
\mathcal R_p(N)=\sum_c \frac{2}{\sqrt{2\pi}s_p}e^{-d_c^2/(2s_p^2)} .
$$
  The rescaled minimum has the mean-one exponential limit. This normalizer is of order $N^2\log N$ for two terms per side and $N^{2p-2}$ for larger orders. For $p=2$ the equal sums of squares alone yield the same limit. The result allows multisets too.
* Theorem 2 gives the almost sure exponent $2-2p$ for the minimum, and the dyadic convergence and divergence test at the indicated scales for arbitrary deterministic thresholds. The review led to the removal of a monotonicity assumption.

The error of [first-order perturbation](fourier.tex) exceeds the spacings being tested. We instead keep a bounded number of Gaussian coordinates free and change variables to the exact energies with derivative bounds. The [counting argument](arithmetic.tex) orders rows by decreasing size before extracting a basis. A dependent row then forces a prior overlap. That loss in the count pays for dependent constraints in [the factorial moments](limits.tex).

```sh
set -o pipefail
latexmk -pdf -halt-on-error -outdir=/tmp/interval-divisors paper.tex
python3 -B verify.py | diff -u checks.txt -
```

With Python and SymPy the [checks](verify.py) compare two exact counts, by equal sums and by factorization. Both give 39,015 quartic rows of zero detuning at $N=384$. The [transcript](checks.txt) also tests mixed-order ranks. These examples establish no asymptotic law. No formal verification, external peer review or definitive priority claim.
