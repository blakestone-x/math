# Separate positive and negative forbidden steps

Let r,s be fixed positive integers, and in a uniform permutation of n let X₊ and X₋ count position pairs at gap r whose values differ by +s and −s, respectively. With x=z₊−1 and y=z₋−1, the mixed probability generating function satisfies, locally uniformly for complex z₊,z₋,
[
mathbb E[z_+^{X_+}z_-^{X_-}]
=e^{x+y}left(1+rac{(1-r-s)(x+y)-2xy}{n}
+O(n^{-2})
ight).
]
More generally it has an expansion to each fixed order in 1/n, with polynomial corrections in x,y and no parity dependence. In particular the two counts tend jointly to **independent Poisson(1)** variables, while the finite-size covariance is −2/n+O(n⁻²).

The run formula in [the main proof](theorem.md) applies to the expansion of the product of the event factors, with each selected run of edge length ℓ given the weight x^ℓ+y^ℓ. Indeed each run is monotone in one direction: a reversal would repeat a value two steps apart along that run. On a fixed compact in z₊,z₋ the magnitude of all sign weights in a term of total length k is at most M^k for a fixed M≥1. Thus the binomial-moment tail bound and uniform Taylor remainders in the main proof apply unchanged, with an adjusted exponential constant.

To see the all-orders polynomial form without division by x+y, write h=k−b for total excess of the b runs. At a fixed asymptotic order only bounded h appear. Choose the q≤h nonsingleton runs, record their ordered edge lengths ≥2 summing to q+h, and put j=b−q. The remaining j singleton runs contribute (x+y)^j, and the factor `binom(b,q)/b!` becomes `1/(q!j!)`. For fixed nonsingleton lengths the relevant Taylor coefficients are polynomials in j: the elementary symmetric polynomials of the run lengths expand by choosing some of the j unit-length runs, and the falling-factorial ratios have polynomial Taylor coefficients in the run counts. Thus each sum over j is e^{x+y} times a polynomial, by the elementary Poisson moment identity. There is no exception on x+y=0.

For the displayed first correction, h=0 contributes `−b²+(2−r−s)b` in the coefficient of 1/n at length b, from the unmarked falling-factorial ratio and the linear rod terms. Summation with `(x+y)^b/b!` gives `−(x+y)²+(1−r−s)(x+y)` after factoring e^{x+y}. When h=1, just one double run contributes, giving x²+y² after the same factor is removed. Adding proves the formula.

## Exact covariance check

Write M_t=(n−t)_+ and A_t=M_t(M_t−1)−2(n−2t)_+. For n≥4,
[
mathbb E X_+=mathbb E X_-=rac{M_r M_s}{n(n-1)},qquad
mathbb E(X_+X_-)=rac{A_r A_s}{n(n-1)(n-2)(n-3)}.
]
Two opposite-sign hits cannot use overlapping position edges: if equal they conflict and if consecutive along the same position chain they force repeated endpoint values. The number of ordered, disjoint gap-t edge pairs is A_t, since the only pairs of distinct edges that share a vertex are the two orderings at each of (n−2t)_+ three-vertex runs. In choosing two disjoint value edges, their orientations are imposed by the two signs. Each prescribed bijection of four distinct positions to four distinct values has probability 1/(n)_4. Expansion yields −2/n+O(n⁻²), in agreement with the mixed term in the logarithm of the generating function. [The small-case literal checker](signs.py) tests both exact moments across all shifts through n=8.

## Uniform control of the distribution

For any fixed R>1, apply the bivariate Cauchy coefficient bound on |z₊|=|z₋|=R to the generating-function error after M terms. Its (i,j)-coefficient is O_R(n⁻ᴹ⁻¹ R⁻ⁱ⁻ʲ), so after choosing R large enough the expansion also holds in every fixed exponentially weighted ℓ¹ norm of the probability masses. For the directed marginal, setting y=0 gives the first signed probability correction at count i as
[
(1-r-s)(i-1)e^{-1}/i!.
]
It is positive only at i=0 and has total sum zero. The directed marginal therefore has total variation distance ((r+s-1)/(en)+O(n^{-2})) from Poisson(1).
