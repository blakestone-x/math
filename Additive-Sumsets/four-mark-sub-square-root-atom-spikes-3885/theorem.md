# Arithmetic spikes below the square-root scale in the four-mark generator law

December 19, 2026 UTC. Independently internally audited. Let \(G_b\) be the ordinary number of minimal generators of the projective monomial curve with uniformly chosen primitive \(0<p<q<b\) and marks \((0,p,q,b)\). The [limiting Haar local law](https://github.com/blakestone-x/math/blob/0a455e443818a45566f8b95978006ab5bb6609a3/Additive-Sumsets/sharp-local-generator-law-3866/theorem.md) has probabilities asymptotic to \(12/(\pi^2N^2)\). There are arbitrarily large **prime** degrees \(b_j\) and integers \(N_j\to\infty\), \(N_j=o(\sqrt{b_j})\), such that
\[
 N_j^2\Pr(G_{b_j}=N_j)\longrightarrow\infty.
\]
In particular, the limiting point law cannot hold relatively throughout the whole \(N=o(\sqrt b)\) window. The construction below gives such failures at
\[
 \frac{N_j}{\sqrt{b_j}}=
 \exp\left[-\left(\frac{\log 2}{16}+o(1)\right)\frac{\log b_j}{\log\log b_j}\right]
\]
and a lower bound \(\exp[(\log 2/8+o(1))\log b_j/\log\log b_j]\) on the normalized spike size. This result does not rule out convergence throughout any fixed power \(N\le b^{1/2-\epsilon}\).

## One opposite-sign direction supplies linearly many identical labels

Use the opposite-sign exact theorem [3867](https://github.com/blakestone-x/math/blob/f3de5ff877c0b928230ce69a58b9db3e55033986/Additive-Sumsets/exact-plateau-generator-unit-window-3867/theorem.md). Fix coprime positive \(B\le A\le2B\), prime \(b>A\), and \(\delta=\min(p,q-p,b-q)/b\). In the lines \(Ap-Bq=-hb\), \(h>0\), the direction \(v=(A,-B)\) has exact residue order one. Under the theorem's guard \(b\delta\ge8(A^2+B^2)\), take any integer \(w^*=(w_1,w_2)\) with \(B w_1+A w_2=1\). The exact equation number is
\[
 \left\lceil \frac b{AB}-\beta\right\rceil+2+\mathbf1_{\beta>0},
 \qquad \beta=\frac{(bw_1\bmod A)}{A}.
\]
Indeed \(bw^*\) is a congruence lattice vector with determinant \(b\) relative to \(v\), and the transverse unit interval of 3867 has this phase. Since \(w_1\) is a unit modulo \(A\) and \(b>A>1\) is prime, \(0<\beta<1\). Most importantly, the exact label depends on \(A,B,b\), not \(h,p,q\) along *any* one of these negative levels.

Restrict \(2/5\le h/B\le9/20\), \(1/8\le p/b\le1/6\), and require \(q=(Ap+hb)/B\) integral. Then \(q/b\) is between \(21/40\) and \(47/60\); all three normalized gaps are at least \(1/8\). There are \(\gg B\) integers \(h\) for \(B\) large; for each such \(h\), \(p\) lies in one progression modulo \(B\) since \(A\) is invertible mod \(B\). There are \(\gg b/B\) choices when \(b/B\to\infty\), with absolute constants. All weights are primitive at prime \(b\). Thus every balanced direction supplies \(\gg b\) pairs in the interior rectangle, provided \(A^2+B^2\le b/64\) and \(B\) grows. This also gives an elementary super-square-root obstruction without stacking: choose \(A=B+1\) with \(B\to\infty\), \(B=o(b^{1/4})\). Then the single label has \(N\sim b/B^2\) and probability \(\gg b^{-1}\), so \(N^2\Pr(G_b=N)\to\infty\). For any target scale \(\sqrt b\ll S_b\ll b\) along primes, taking \(B\sim\sqrt{b/S_b}\) puts that spike at \(N\sim S_b\).

## Stack exponentially many directions with the same product

For each large \(j\) choose \(2j\) distinct primes \(r_1<\cdots<r_{2j}\) in \([4j\log j,8j\log j]\), possible by the prime number theorem. (For the qualitative assertion, the elementary divergence of the sum of reciprocal primes already forces dyadic intervals with arbitrarily many primes.) Pair consecutive primes, and write \(P=\prod_{i=1}^{2j}r_i\). Select one prime out of every pair for one factor, the other for the other factor. This yields \(2^{j-1}\) distinct unordered factorizations \(P=AB\), \(\gcd(A,B)=1\). On ordering \(A\ge B\), all obey
\[
 \frac AB\le\prod_{i=1}^j\frac{r_{2i}}{r_{2i-1}}
 \le\frac{r_{2j}}{r_1}\le2.
\]
Both factors are comparable to \(\sqrt P\). Choose any prime \(b\) between \(X=\lfloor P^2/2^{\lfloor j/2\rfloor}\rfloor\) and \(2X\) by Bertrand's postulate. Then \(P=o(b)\) and the single-direction argument and guard apply to each factorization simultaneously since \(A^2+B^2\ll P\).

No one weight pair can arise from two different chosen directions. Indeed its congruence lattice has determinant \(b\); two distinct chosen vectors \((A,-B)\), \((A',-B')\) are independent (same product, positive coordinates and distinct ratio), and their determinant has magnitude \(O(P)<b\). This contradicts divisibility by \(b\) if both are in that lattice.

Each of the \(2^{j-1}\) directions therefore adds \(\gg b\) disjoint pairs, and all labels belong to \(\{\lfloor b/P\rfloor+3,\lfloor b/P\rfloor+4\}\) by the exact formula and \(0<\beta<1\). At least one of these two labels \(N_j\) has \(\gg 2^j b\) pairs, giving
\[
 \Pr(G_b=N_j)\gg 2^j/b,\qquad
 N_j^2\Pr(G_b=N_j)\gg 2^j b/P^2\gg 2^{j/2}.
\]
The total probability denominator is \(\binom{b-1}{2}\). Also \(N_j/\sqrt b\asymp 2^{-j/4}\to0\) and \(N_j\to\infty\). Finally \(\log P=2j(\log j+\log\log j+O(1))\) and \(\log b=2\log P+O(j)\), giving the displayed quantitative statement. The non-universal behavior is an exact arithmetic feature, not an inference from differences of survival equivalents.

## Verification and scope

Run `node check.cjs`. The exact regression counts the line progressions and phase labels on five moderate prime-degree fixtures (up to 12,189,257), spanning seven directions and 61,563 pairs in the defined rectangles. On 33 selected pairs it independently checks the generator count by the two-dimensional Gale-sail oracle used in 3874; all pass. The oracle is the antipodal count away from complete intersections (the large exact labels here are well outside that case). This tests finite examples, not the asymptotic argument. Credits: [Li–Patil–Roberts](https://doi.org/10.1080/00927872.2010.526678) for the projective monomial-curve generator framework, batch 3867 for the exact opposite-sign phase formula, and the classical prime number theorem (see [Hadamard's 1896 paper](https://www.numdam.org/item/BSMF_1896__24__199_1/)) and Bertrand's postulate for prime selection. No external priority or review is asserted.
