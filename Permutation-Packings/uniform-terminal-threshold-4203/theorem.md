# Exact onset of positivity for every terminal power

Use the [homogeneous all-anchor transfer law](../terminal-power-laws-4202/theorem.md) of gap \(g\ge2\), with earlier-anchor exponent \(a>-1\), terminal exponent \(b>-1\), and normalized moments \(R_n(a,b)\). Thus the integral has \(n+1\) anchors and uses the factorial \((gn+1)!\), normalized by its zeroth moment and the scale \((g/(g+a))^{gn}\).

**Theorem.** \(R(a,b)\) is a Stieltjes moment sequence for **every** \(b>-1\) if and only if
\[
 g\ge4,\qquad a\ge\frac{2g}{g-3}.
\]
In particular the exact uniform terminal threshold for gap four is \(a=8\). Above threshold each law here is a probability measure on \([0,1]\). The condition is uniform in \(b\); below threshold some sufficiently large finite \(b\) fails, not necessarily every \(b\).

## The limiting terminal tilt

Put \(d=g+a\), \(r_0=(a+1)/d\), and \(r=(b+1)/d\). The exact beta-integral formula from 4202 has the real gamma interpolation
\[
 R_s(a,b)=\frac{r}{s+r}T(s),\qquad
 T(s)=\frac{s+r_0}{r_0}R_s(a,a).
\]
After canceling the paired shift \(1\) in the tied formula, the factor \(s+r_0\) changes the denominator gamma shift \(1+r_0\) to \(r_0\). Thus \(T(s)\) is a normalized ratio of equally many gamma factors of slope one. In increasing order the numerator shifts and denominator shifts are
\[
 A=(2/g,3/g,\ldots,(g-1)/g,(g+1)/g),\qquad
 B=((a+1)/d,(a+2)/d,\ldots,(a+g-1)/d).
\]
The introductory list in \(A\) is empty for \(g=2\), and \(T(0)=1\). The total denominator-minus-numerator shift equals \(S-1\), where \(S=(g-1)a/(2d)\).

## Positivity at and above the threshold

Assume \(S\ge1\), equivalently \(g\ge4\) and \(a\ge2g/(g-3)\). For \(1\le k\le g-2\) the difference of the sums of the first \(k\) shifts is
\[
 \sum_{j\le k}(B_j-A_j)
  = \frac{k\{a(2g-k-3)-2g\}}{2g(g+a)} \ \ge0,
\]
because \(2g-k-3\ge g-1\) and \(a\ge2g/(g-3)\). The last prefix is nonnegative by the assumption on \(S\).

For every \(u\ge0\), a sum \(\sum_j(u-A_j)_+\) is the maximum over \(k\) of \(ku-\sum_{j\le k}A_j\), including \(k=0\). It therefore dominates the corresponding sum for \(B\). Integrating the difference against \(t^2e^{-tu}\,du\) gives
\[
 K(t)=\sum_j e^{-A_jt}-\sum_j e^{-B_jt}\ge0\qquad(t>0).
\]
This is the classical gamma-ratio positivity route of [Karp–Prilepkina](https://arxiv.org/abs/1501.05388); the shift arrays and exact terminal threshold are specific to this transfer.

The digamma difference formula, followed by integration in \(s\) and \(T(0)=1\), yields
\[
 T(s)=\exp\!\left(-\int_0^\infty (1-e^{-st})\,\frac{K(t)}{t(1-e^{-t})}\,dt\right).
\]
All shifts are positive. Since the two lists have the same size, \(K(t)=O(t)\) as \(t\downarrow0\), and at infinity it decays exponentially. Therefore the displayed nonnegative jump measure has finite integral of \(1\wedge t\). To see positivity directly, truncate jumps below \(\epsilon>0\) and realize the formula as the Laplace transform of a nonnegative compound Poisson variable \(Y_\epsilon\). The laws of \(e^{-Y_\epsilon}\) on \([0,1]\) have moments converging to \(T(n)\). A weakly convergent subsequence exists by compactness and gives the claimed compact law for \(T(n)\). Finally \(r/(n+r)\) is the moment sequence of an independent \(\operatorname{Beta}(r,1)\) factor. Its product with the \(T\)-law proves positivity for every \(b>-1\), including exact equality in the threshold.

## Necessity and the terminal set below threshold

When \(S<1\), the gamma ratio asymptotic gives \(T(n)\sim C n^{1-S}\) with \(C>0\). Choose a positive integer \(n\) with \(T(n)>1\). Taking finite \(r>n/(T(n)-1)\) gives \(R_n(a,b)=T(n)r/(n+r)>1\). For each fixed finite \(r\), the same asymptotics give \(\lim_{n\to\infty}R_n(a,b)^{1/n}=1\). Thus a Stieltjes probability law would be supported on \([0,1]\), contradicting \(R_n(a,b)>1\). This also gives an obstruction when \(a<0\); the stronger pointwise prohibition at \(a<0\) already appears in 4202.

For each fixed \(a\ge0\) the set of admissible \(b>-1\) is downward closed. Decreasing \(r\) from \(r_2\) to \(r_1\) multiplies the moments by
\[
 \frac{r_1}{r_2}\frac{n+r_2}{n+r_1},
\]
which is a positive mixture of an atom at 1 and a \(\operatorname{Beta}(r_1,1)\) law. A finite upper endpoint is included by compactness on \([0,1]\) and continuity in \(b\). Consequently below the uniform threshold there is a finite largest admissible terminal exponent. The sharp value at each intermediate \(a\) is not asserted; 4202 gives it at and below first resonance. This proves neither positivity for a general two-sided beta weight nor the raw BKS packing conjecture.

**Independent internal audit.** A separate referee verified the exact shift arrays, prefix signs, stop-loss implication, jump integral and finite-\(b\) obstruction, and checked the prior gamma-ratio criterion. The sufficiency and necessity proofs concern the same factorial normalization. No external peer review.

Run `node check.cjs` for 351 exact prefix inequalities, 23,868 exact finite differences, and six explicit below-threshold finite obstructions. For gap four at earlier exponent 7, the finite terminal exponent 28,654,482 already gives a normalized moment greater than one at rank 266. The large exponent is just a witness, not the first failure.
