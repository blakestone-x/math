# Exact sharp minimum cyclic order for failure of complete determinantal coupling

Three independent internal mathematical/source audits passed, with two independently implemented arbitrary-precision full-subset checks. Priority remains provisional.

Companion to the analytic obstruction at n=9 in the separate frozen manuscript (SHA f4541c88f5629d2396523dbfd0bc403c3f3c51453c78255619ef536c31977ccd). Primary source R. Lyons, *Determinantal probability measures*, Publ. Math. IHÉS 98 (2003), 167–212, §11 printed p.206, https://numdam.org/item/10.1007/s10240-003-0016-0.pdf#page=40 ; author copy https://rdlyons.pages.iu.edu/pdf/bases.pdf printed pp.41–42. The source explicitly reports successful computational tests for cyclic orders through seven; those orders are not claimed novel. This companion gives explicit algebraic weights and an exact full-minor certificate through order eight, establishing sharp minimum cyclic order nine when combined with the analytic obstruction. No claim about every order above nine, nor general classification of finite groups.

## 1. Statement and distribution

For every integer \(1\le n\le8\) there is a distribution on permutations \(\pi\) of \(\mathbb Z/n\) such that, for every subset \(J\) of frequencies, the unordered image \(\pi(J)\) has the projection determinantal law of the corresponding Fourier modes. In particular, a complete coupling exists. Together with the separate analytic theorem, order nine is the smallest cyclic order lacking one.

For a permutation \(p\), define its finite orbit
\[
 {\cal O}(p)=\{i\mapsto b\,p(ai+t)+s:
 a\in(\mathbb Z/n)^\times,\ b\in\{a,-a\},\
 t,s\in\mathbb Z/n\}.
\]
All arithmetic in this orbit is modulo \(n\), and repeated permutations are counted once. Note particularly the use of \(b=\pm a\) with the input composition written \(p(ai+t)\); the multiplier is not the inverse. For \(n=1\), use the singleton permutation by convention. Choosing \(a,b,t,s\) uniformly in the acting group with duplicate parameterizations leads to the same uniform orbit law, but the explicit construction uses the set of distinct permutations.

For each \(n\), choose one of the displayed orbit representatives with the accompanying weight, and then choose a uniformly random element of its orbit. The tuple lists \(p(0),p(1),\ldots,p(n-1)\). Put \(\zeta=e^{2\pi i/n}\) in the corresponding row and \(x=2\cos(\pi/7)\) when \(n=7\).

| n | representative | orbit size | weight |
|---|---|---:|---|
| 1 | (0) | 1 | 1 |
| 2 | (0,1) | 2 | 1 |
| 3 | (0,1,2) | 6 | 1 |
| 4 | (0,1,3,2) | 16 | 1 |
| 5 | (0,1,2,3,4) | 10 | (3+\(\zeta^2+\zeta^3\))/5 |
| 5 | (0,2,4,1,3) | 10 | \((2-\zeta^2-\zeta^3)/5\) |
| 6 | (0,1,4,5,2,3) | 24 | 1/4 |
| 6 | (0,1,5,3,4,2) | 36 | 1/8 |
| 6 | (0,2,4,1,5,3) | 36 | 5/8 |
| 7 | (0,1,2,3,6,5,4) | 294 | 2−x |
| 7 | (0,1,4,6,2,5,3) | 196 | (x−1)(2−x) |
| 7 | (0,2,5,1,3,6,4) | 98 | (x−1)^2 |
| 8 | (0,1,2,6,7,4,5,3) | 512 | (3−2√2)/4 |
| 8 | (0,1,3,7,5,2,6,4) | 512 | √2−1 |
| 8 | (0,1,3,7,5,6,2,4) | 512 | (3−2√2)/4 |
| 8 | (0,2,5,7,3,1,6,4) | 128 | 1/2 |

In the n=5 second weight the numerator is \(2-(\zeta^2+\zeta^3)\). These values are real and strictly positive by \(-1<\cos(4\pi/5)<0\); the two weights sum to one. For n=7, \(1<x<2\) since \(0<\pi/7<\pi/3\), so all weights positive, and their sum is one. The n=8 weights are positive since \(1<\sqrt2<3/2\), and sum to one.

## 2. Exact finite proof for every Fourier minor

The \(n\)-by-\(n\) Fourier matrix \(F_{u,j}=n^{-1/2}\zeta^{uj}\) is unitary. For subsets \(J,X\) of common size \(k\), the required mass at \(X\) is
\[
 |\det F[X,J]|^2
 =n^{-k}D_{J,X}(\zeta)D_{J,X}(\zeta^{-1}),
 \quad
 D_{J,X}(z)=\sum_{\sigma\in S_k}\operatorname{sgn}(\sigma)
 z^{\sum_{\ell=1}^k X_\ell J_{\sigma(\ell)}}. \tag{1}
\]
The orbit mixture above assigns mass
\[
 \sum_i w_i
 \frac{\#\{p\in{\cal O}(p_i):p(J)=X\}}{|{\cal O}(p_i)|}. \tag{2}
\]
We verify (1)=(2) exactly in the cyclotomic ring, for every pair of subsets of the same size at most \(\lfloor n/2\rfloor\), including empty subsets. This involves no numerical evaluation of the trigonometric weights or Fourier matrix. Larger subsets then follow from complementing both \(J\) and \(X\): for every permutation \(p\), \(p(J^c)=p(J)^c\); and for a unitary matrix, complementary minors have equal modulus by the inverse-minor (Jacobi) identity and \(|\det F|=1\). Thus the checked equations guarantee the required law for every subset, not merely all pair marginals.

The exact certificates use integer coefficient vectors in \(\mathbb Z[z]/(\Phi_n(z))\), where \(\Phi_n\) is the cyclotomic polynomial and \(z^n=1\) there. For n=7, note \(\zeta^3+\zeta^4=-x\) and \(\zeta^2+\zeta^5=2\cos(4\pi/7)=-(x^3-3x)\). The primitive 14th-root relation gives \(x^3-x^2-2x+1=0\): divide \(\eta^6-\eta^5+\eta^4-\eta^3+\eta^2-\eta+1=0\), \(\eta=e^{i\pi/7}\), by \(\eta^3\) and expand \(\eta+\eta^{-1}=x\). Consequently the three n=7 weights are represented by integer polynomials
\[
 2+z^3+z^4,\quad
 -3+z^2-2z^3-2z^4+z^5,\quad
 2-z^2+z^3+z^4-z^5.
\]
For n=8, \(\sqrt2=\zeta-\zeta^3\), and common denominator four converts all displayed weights to integer polynomials accordingly. For n=5 common denominator five suffices; n=6 use eight. For all other cases denominator one suffices.

The separate reproducible checker enumerates each finite orbit explicitly. For each \(J,X\), it counts each orbit's exact image multiplicity, forms the polynomial numerator of (2) using common integer denominator \(L=\operatorname{lcm}_i(d|{\cal O}(p_i)|)\), with \(d\) the common weight denominator, and separately computes (1) by the signed permutation expansion and cyclic convolution of integer coefficient arrays. Multiplying by \(n^kL\) clears all denominators. The difference is reduced by monic integer polynomial division modulo \(\Phi_n\), and every coefficient of the remainder must vanish. This is an exact proof certificate (not a floating feasibility test). The checker also verifies normalization of the weights in the same ring. Positivity was proved analytically above.

Exact executed checker: Lyons-CompleteCoupling-AllSizesOneThroughEight-Exact-Cyclotomic-FullMinor-Certificate-20261228.js (3185 bytes, SHA 349c3853306a1b09bb95f5f29c18f27f108b680421ffcd08e3dadff6a8557015). Its execution produced the following counts of checked equations and common denominators:

| n | equations | L |
|---|---:|---:|
| 1 | 1 | 1 |
| 2 | 5 | 2 |
| 3 | 10 | 6 |
| 4 | 53 | 16 |
| 5 | 126 | 50 |
| 6 | 662 | 576 |
| 7 | 1716 | 588 |
| 8 | 8885 | 2048 |

The code checks each integer calculation before cyclotomic polynomial reduction for safe exact integer representation. The sizes also directly remain far below JavaScript's safe integer threshold: determinant coefficients are bounded by \(4!^2=576\), the common denominator is at most 2048, and the degree before reduction at most seven, with coefficients of every listed cyclotomic polynomial bounded by one. There are at most seven elimination steps, so even a crude doubling bound is ample. No rounding or tolerance is used. The 11,458 total checked equations can alternatively be verified using arbitrary-precision integers.

## 3. Priority and scope
The original source reports computational feasibility through n=7; exact certification of those orders here corroborates that report. The extension to n=8 and sharp minimum nine are new candidate statements relative to that source. The exact n=9 negative result is separately analytic and independently audited; this positive companion must receive independent execution and mathematical/source audit as well. Current priority screen for the main problem found no exact prior beyond the source's tests. A further focused search for complete coupling at order eight and sharp minimum nine is required before any novelty claim. The positive construction says nothing about all n coprime to nine, and does not resolve the conditional questions concerning extreme points or the barycenter at all n. The code-driven finite proof is separate from the mathematical analytic n=9 theorem; it should be labeled as exact computational certification, not a Lean proof.

