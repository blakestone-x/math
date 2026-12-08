# Dyadic exponent twenty-three: a two-integer fringe for the entire \(p=b=23\) row

**Theorem.** There is no integer \(8388608\cdot23^{23}q^cr^d\) in [A245212](https://oeis.org/A245212) with distinct primes \(23<q<r\) and positive \(c,d\). A single two-integer \(q\)-fringe works throughout this row, including below the earlier high-\(q\) threshold. There is no long scan over either remaining prime.

Let \(m=8388608\cdot23^{23}\), \(H=H(m),S=\sigma(m),W=2U(m),\Delta=W-H,\lambda=H/W,\nu=S/W\), and \(C=c+1,D=d+1,F=CD\). Exact arithmetic gives
\[
 H=201781362894450517149952520735629342285428,\quad
 S=366239560067435132387891854085051128800,\quad
 W=201782086165172959113239313308750155087872.
\]
Thus \(H<2^{138}, S<2^{129},\ \lambda>0.98\), \(v_2(H,S,W)=(2,5,30)\), and \(W=2^{30}3^2 23^{23}\). The [strict penultimate sign](v2-eleven-high.md) gives \(F\ge507\) and \(q\le446062187\). At \(q\ge1115940\), the least integer with \(\lambda L_q^2\le(1+\lambda)/2\), that sign gives \(F\le1012\).

## Preliminary envelopes on the whole row

Let \(\gamma=\lambda L_q\). The real mixed crossing \(W/\Delta\) lies strictly between 278,985 and 278,986. Its adjacent primes are 278,981 below and 279,001 above. For \(\gamma>1\), use
\[
 C<\frac{Hq}{(q-1)(W-\Delta q)}.
\]
The expression decreases before \(\sqrt{W/\Delta}\) and increases afterwards. Its floor is 1 at \(q=29,130000\), so there are no solutions in that range. For \(130000<q\le2^{18}\) its floor is at most 16. The mutual prime-ray bound \(r^{d-1}\le2(H+S)(C+1)q^c\) and \(130000^9>34(H+S)\) give \(D\le C+9\le25\), contrary to \(CD\ge507\). Hence \(q>2^{18}\) in every solution.

When \(2^{18}<q\le278981\), the positive-gap bound and the mutual prime-ray bound give \(C\le61206,D\le61216,CD\le3746786496\). For \(279001\le q\le1115939\) put \(R=1+\lfloor2\gamma/(1-\gamma)\rfloor\). In the bounded negative branch \(r\le R\), \(R\le10081275187\). The [uniform last-two-prime bound](uniform-last-two.md) at this ceiling gives \(K_0=209,k=14\), and then \(C\le34,D\le24,CD\le476\) (in fact contradicting the minimum product). Its exceptional-prime clause is unnecessary since \(r\nmid W\). In the late negative branch \(r>R\), the normalized inequality
\[
 1<\gamma L_r+S_q L_r(\nu/D-\gamma/q),\qquad \gamma L_r<1-(1-\gamma)/2
\]
forces \(D<\nu q/\gamma\); the crude positive sigma term gives \(CD<4\nu L_q/(1-\gamma)\). Across the band these yield \(D\le2025,CD\le36595667,C\le18297833,r\ge743961\). (The first bound increases with \(q\), the product cap and \(R\) decrease.) All endpoints and comparisons are checked exactly in the source. Combined with the high product cap, these estimates give the uniform bounds \(C<2^{25},D<2^{16}\) for every hypothetical solution.

## Extend the two-integer fringe below the high threshold

Fix \(C,D\), and put \(g=1-\lambda-\nu/F>0\), \(n=\lambda c/C+\nu/F>0.49\), \(q_*=n/g\). As in the [dyadic-exponent-nineteen high-fringe proof](v2-nineteen-high.md), the \(q^{-1}\) tail lies between \(n/q\) and \(n/(q-1)\). The necessary \(q\ge q_*\) follows. If \(q\ge q_*+2\), the remaining deficit is at least \(g/(q-1)\), while the last tail is below \(1/(r-1)\); consequently \(r\le3q^2\).

We exclude every such \(q\) **using the uniform bounds above, not the high product cap**. Normalize an odd local factor by multiplying by \((u-1)^2/u^e\); its exact and frozen \(H,\sigma\) factors are bounded by \(u^2(e+1)\) and \(u^2\), and their respective inverse-power coefficients are \(1\) and \(-(u-1)\).
* If \(c,d\ge14\), freeze both tails. The \(H\) term in the resulting integer has valuation 2 while the other two have valuations at least 7 and 34. The \(q\)-error is less than
\[
 \frac{2^{154}r^2+2^{129}qr^2}{q^c}<9(2^{-26}+2^{-33}),
\]
and the \(r\)-error is less than \((2^{163}q^2+2^{129}q^2r)/r^d<2^{-53}+2^{-69}\), using \(q>2^{18}\) and \(r\le3q^2\). The sum is below 1, impossible.
* If \(c\le13\), then \(D\ge\lceil507/14\rceil=37\), so \(d\ge36\). Freeze just \(r\), with error at most \((2^{143}+2^{130}r)q^c/r^d<2^{-271}+2^{-266}\). A zero frozen integer would force \(r\mid WCD\) modulo \(r\), impossible because \(r>q>2^{18}\), \(D<2^{16}\), \(C\le14\), and the factors of \(W\) are \(2,3,23\).
* If \(d\le13\), then \(c\ge36\). Freeze just \(q\). Its correction coefficient with \(r\) retained is \(H H(r^d)-S(q-1)\sigma(r^d)\), strictly negative since \(H(r^d)\le D\sigma(r^d)\le14\sigma(r^d)\) and \(S(q-1)>14H\). The frozen integer cannot be zero, yet its discrepancy is at most
\[
 (2^{143}+2^{130}q)\frac{r^d}{q^c}
 <2^{-16}+2^{-11},
\]
using \(r^d\le3^{13}q^{26}<2^{21}q^{26}\). This is again impossible.

Thus every possible \(q\) on the whole top row lies in the two-integer fringe
\[
 \left\lceil q_*\right\rceil\le q\le\left\lceil q_*+2\right\rceil-1.
\]
As these are at most two consecutive integers, at most one can be an odd prime.

## Bound the medium exponents and close the positive side

The [parity-guarded large-\(c\) cutoff](v2-nineteen-top-envelope.md), with \(v_2(H,S,W)=(2,5,30)\), applies with the above positive and late envelopes. In fact if the scaled gap with \(q^c\) frozen were zero, \(v_2(D)=v_2(S)+v_2(q-1)-v_2(H)\ge4\), so no separate small-\(D\) tests are needed. For large \(q^c\) the prime-ray contradiction rules out this zero gap, and the double-tail discrepancy or single-tail sign applies as in that proof.

With the positive bounds above and base \(q_{\min}=r_{\min}=2^{18},Q=278981\), the exact cutoff has \(d_0=11\), temporary last-prime envelope of bit length 207, and \(Y_0\) of bit length 2212. Since \((2^{18})^{123}>Y_0\), it gives \(C\le123\); the mutual divisor then gives \(D\le133\). If \(q_*\le q\le q_{\max}=278981\), then \(D[(q_{\max}\Delta-H)C+H]\ge(q_{\max}+1)S\). But \(q_{\max}\Delta<H\), and \(133H<(q_{\max}+1)S\). Thus no positive support survives the fringe.

In the medium late band \(279001\le q\le1115939\), the same cutoff with \(r_{\min}=743961\) gives \(d_0=11\), temporary last-prime envelope of bit length 204 and \(Y_0\) of bit length 2187. Since \(279001^{121}>Y_0\), one has \(C\le121\). This also bounds the (already impossible) bounded-negative medium branch. Throughout the medium band, \(D\ge507\) would give
\[
 q_*-H/\Delta=\frac{SW-H\Delta D}{\Delta(\Delta CD-S)}\le0,
\]
because \(507H\Delta\ge SW\). But \(q_*>q-2\ge279001-2>H/\Delta\). Therefore \(D\le506\).

## Exact fringe replay

Only the medium domain \(C\le121,D\le506\) and the high domain \(507\le CD\le1012\) remain. For prime interval \([q_1,q_2]\), the necessary conditions \(q_*\le q_2\) and \(q_*>q_1-2\) give the exact pattern interval
\[
 D[q_2\Delta C-H(C-1)]\ge(q_2+1)S,\qquad
 D[(q_1-2)\Delta C-H(C-1)]<(q_1-1)S .
\]
The bracketed coefficients are positive on the two scopes. For each admitted \(C,D\) the verifier examines only the two-integer fringe, tests primality using primes through 22,000, and recovers \(r\) by the [exact last-base ceiling](v2-eleven-high.md). It finds no \(r\) passing even the necessary congruence \(r\mid H(mq^c)+\sigma(mq^c)\).

| Selector | \(q\) interval | Ordered patterns | Fringe integers | Prime tuples after sign | Ordered odd last ceilings | Congruence survivors |
|---|---:|---:|---:|---:|---:|---:|
| Medium | 279001–1115939 | 57,751 | 115,491 | 9,133 | 2,311 | 0 |
| High | 1115940–446062187 | 799 | 1,598 | 118 | 35 | 0 |

Run [the exact checker](verify_v2_twentythree_top.js) with Node.js 18+ and selector `medium` or `high`. Both scopes assert their literal coverage and replay totals.
