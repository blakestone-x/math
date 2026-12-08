# Dyadic exponent eleven: highest-q branch at \(p=b=11\)

**Theorem.** No \(2048\cdot11^{11}q^cr^d\) with \(q<r\) distinct odd primes, \(q\ge84{,}652\), and \(c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). The proof reduces the potentially 18-million-wide search to fringes of at most 129 integers per ordered exponent factorization, without freezing the relatively small \(11^{11}\) factor.

Let \((H_0,S_0,U_0)=(H(m),\sigma(m),U(m))\) for \(m=2048\cdot11^{11}\), \(\lambda=H_0/(2U_0)\), \(\nu=S_0/(2U_0)\), \(C=c+1,\ D=d+1,\ F=CD\). The normalized target is 1. The [uniform penultimate-prime bound](three-odd-prime.md) gives \(F\ge162\), and \(q\le18{,}304{,}882\). The first integer \(q_0\) with \(\lambda L_{q_0}^2\le1-(1-\lambda)/2\) is \(84{,}652\). For \(q\ge q_0\) the stronger sign test \((\lambda+\nu/F)L_{q_0}^2>1\) makes \(F\le323\). All of these comparisons are rational integer arithmetic, asserted by the checker.

Fix such \(C,D\), and put \(g=1-\lambda-\nu/F>0,\ n=\lambda c/C+\nu/F,\ q_*=n/g\). At fixed exponent \(c\), when the last base tends to infinity the normalized coefficient of \(1/q\) is \(n\), with all later powers of \(1/q\) having nonnegative coefficients at most \(n\). Thus the \(q\)-tail lies between \(n/q\) and \(n/(q-1)\). Since the exact remaining \(r\)-tail is strictly positive, we require \(q\ge q_*\), and after inserting \(q\), the residual constant gap is at least \(g(q-1-q_*)/(q-1)\). The first coefficient of the \(r\)-tail is less than the normalized target 1 (its coefficient is at most \(\lambda h_q(c)+\nu S_q(c)/D<1\)); all later coefficients are at most that first one. With \(\lambda>0.98\) and \(c/C\ge1/2\) we have \(n>0.49\). Consequently, if \(q-1-q_*\ge128\), then
\[
 r-1<\frac{q-1}{g(q-1-q_*)}\le
 \frac{q(q-1)}{128n}<\frac{q(q-1)}{60},\qquad r\le q^2/32 .
\]
We show this last region is impossible.

For an odd base \(s\) with exponent \(e_s\), set \(T_s=s-1,\ E_s=e_s+1,\ P_s=s(T_s E_s-1),\ X_s=s^{e_s}\). As in the earlier [tail-freeze proofs](resonant-linear-bound.md), normalized factors after clearing its squared denominator and dividing by \(X_s\) are \(P_s+X_s^{-1}\) for \(H\), \(T_s(s-X_s^{-1})\) for sigma. The exact cofactor satisfies \(H_0<2^{58},\,S_0<2^{51}\), \(v_2(H_0)=1,\,v_2(S_0)=3\); the checker certifies these directly. The only prime factors of \(2U_0\) are \(2,3,11\).

* If \(c,d\ge8\), then \(C,D\le323/9<2^6\). Freeze \(q,r\), retaining \(11^{11}\). The resulting integer is \(2\bmod4\) by the displayed cofactor valuations and oddness of \(P_q,P_r\), so nonzero. Its \(q\)-tail error is at most
\[
 (2^{64}r^2+2^{51}qr^2)/q^c\le 2^{-10}+2^{-7},
\]
using \(r\le q^2/32,\ q>2^{16}, c\ge8\). The \(r\)-tail error is at most \((2^{64}q^2+2^{51}q^2r)/r^d \le 2^{-32}+2^{-29}\). These telescope through the exact or frozen local factors, whose \(H\) parts are \(\le s^2 E_s\) and sigma parts \(\le s T_s\). The total is below 1, contradiction.
* If \(c\le7\), then \(d\ge20\) by \(CD\ge162\). Retain \(q\) and freeze \(r\) only. The single error is bounded by \((2^{62}q^c+2^{52}r q^c)/r^d<1\), since \(H(q^c)\le2Cq^c,\ \sigma(q^c)<2q^c,\ r>q>2^{16}\). A zero integer would imply \(r\mid 2U_0 CD\) modulo \(r\). But \(r>323\) and \(2U_0\) has no prime factor \(r\), impossible.
* If \(d\le7\), then \(c\ge20\). Retain \(r\) and freeze \(q\) only. The error is at most \((2^{62}+2^{52}q)r^d/q^c\le2^{62}q^{-6}+2^{52}q^{-5}<1\), since \(r\le q^2/32\). Modulo \(q\) the zero integer would imply \(q\mid2U_0 CD\), again impossible.

It follows that only the fringe \(\lceil q_*\rceil\le q\le \lceil q_*+129\rceil-1\) needs primality testing, intersected with \(q_0\le q\le18{,}304{,}882\) and the original upper sign test.

The [exact checker](verify_v2_eleven_high.js) sieves each short interval using primes through 5000 (whose square exceeds the global cap) and applies the exact ceiling with \(H,S,U\) from \(m q^c\). Set \(\eta=D(2U-H)-S>0,\ N=dH+S\). Substitution of the geometric formulas gives
\[
 \eta=\frac{N}{r-1}-\frac{H+r^{-d}((r-1)S-H)}{(r-1)^2}.
\]
Thus \((r-1)\eta<N\); also \(r\eta\ge N\), since after multiplying their difference by \((r-1)^2\) the numerator is
\[
 H\big((r-1)d-r+r^{1-d}\big)+(r-1)S(1-r^{1-d}),
\]
zero for \(d=1\) and positive otherwise. Hence the sole possible last base is \(r=\lceil N/\eta\rceil\). It is rejected if \(r\le q\), not odd, or \(r\nmid H+S\), the last condition coming from reducing modulo \(r\). Any other candidate, including any composite retained by this filter, is tested in the exact divisorial identity.

The asserted run gives 747 ordered exponent factorizations, 198 nonempty fringes, 25,542 fringe integers, 2,099 prime tuples after the upper sign, 2,079 positive gaps, 1,066 ordered odd last-base candidates, and zero passing the last divisibility. Runtime: 20 ms.
