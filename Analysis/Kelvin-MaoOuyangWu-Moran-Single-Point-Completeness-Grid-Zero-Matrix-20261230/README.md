# Single-point completeness tests for nonstationary Moran digit measures

Two theorems extend [Mao–Ouyang–Wu, arXiv:2612.45660v1](https://arxiv.org/abs/2612.45660), which treats the middle-fourth Cantor measure and explicitly suggests broader Moran extensions.

1. **General matrix test.** For any fixed dimension, nonsingular integer matrices, finite integer digit sets, positive digit weights, absolutely summable physical digit scales, and the stipulated Fourier grid-zero condition, equality in the Jorgensen–Pedersen completeness functional at a single fixed frequency proves that a supplied normalized orthogonal family is a spectrum. Choose the frequency with coordinates $\sqrt{r_i}/(2\pi)$ for distinct primes $r_i$. The proof uses Lindemann–Weierstrass algebraic independence, finite-dimensional Bessel equality, and a branch argument. Equality also forces uniform digit weights. No boundedness of the matrices, no no-overlap assumption, and no a priori spectrality are needed.
2. **Exact consecutive-digit test.** For nonstationary scaled consecutive digits with $q_j\mid b_j$, $q_j\ge2$, allowing unbounded radices and $b_j=q_j$, every noninteger point suffices, and every integer is exceptional. A first-moment criterion and a single nonreal-exponential criterion also hold. A balanced-digit spectrum construction proves the exceptional-point statement for the full class.

The preceding middle-fourth theorem, classical Jorgensen–Pedersen criterion and residue-tree mechanism are prior. Earlier [finite-codimension results](../Mao-Wu-Wang-Yin-Moran-Orthogonal-Exponential-Finite-Codimension-Dichotomy-20261229), [analyticity/Carleman criteria](../DongLuYanYang-SpectralMeasures-SharpUniversalAnalyticity-CarlemanLocalGlobal-20261229), and [An–Liu–Wei finite-level Parseval frames](https://arxiv.org/abs/2612.21539) are expressly distinguished. The new scope is the fixed universal test for the specified matrix laws and the exact nonstationary consecutive-digit criteria.

Two independent nonauthor analytic reviews passed both theorems and the supporting sharpness construction. No numerical replay or Lean formalization is claimed. Priority remains provisional; not externally peer-reviewed. The matrix theorem does not assert existence of spectra for every matrix digit law, nor an algorithm for deciding an arbitrary infinite-series equality. The exact noninteger/complex/moment results are restricted to the consecutive-digit class.

Build the standalone manuscript with pdflatex twice.


[Compiled manuscript](manuscript.pdf).