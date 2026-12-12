# No solutions at dyadic exponent two with exactly three odd primes

**Theorem.** No integer \(4p^bq^cr^d\), where \(p<q<r\) are distinct odd primes and \(b,c,d\) are positive, belongs to [OEIS A245212](https://oeis.org/A245212). The proof is computer-assisted, with exact arithmetic and a finite reduction of the unbounded largest-prime branches.

Write \(H(n)=\sum_{e\mid n}e\tau(e)\), \(U(n)=n\tau(n)\), and use the local \(h_v(e)=H(v^e)/U(v^e)\), \(S_v(e)=\sigma(v^e)/U(v^e)\), \(L_v=v/(v-1)\) of the [three-prime proof](three-odd-prime.md). As \(H(4)=17,\sigma(4)=7,U(4)=12\), the normalized equation is
\[
 A=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d),
 \qquad A=3,\quad\alpha=17/8,\quad\beta=7/8.
 \tag{1}
\]

## First two prime bases

In the variables \(1-S_v\), the right side of (1) is separately affine on the unit cube. Its value at the origin is \(A\); at any other vertex it is \(\alpha\) times the product of the \(L_v\) over its nonempty support. Thus \(\alpha L_pL_qL_r>A\) is necessary: if all vertices are at most \(A\), some are strictly below, and the actual point is in the open cube. For \(p\ge7\), the sorted primes give the upper bound \(\alpha L_7L_{11}L_{13}=17017/5760<3\), so \(p=3\) or 5.

If \(p=3\), \(b\le7\) by \(\alpha h_3(8)>3\) and monotonicity. To bound \(q\) without bounding either remaining exponent, fix \(b\), write \(\lambda=\alpha h_3(b)\), \(\nu=\beta S_3(b)\), \(\delta=3-\lambda>0\), and \(D=(c+1)(d+1)\). At a solution, \(\lambda+\nu/D<3\). Hence \(D\ge D_0=\max(4,\lfloor\nu/\delta\rfloor+1)\). Also the actual right side of (1) is strictly below \((\lambda+\nu/D)L_q^2\), since \(h_v<L_v\), \(S_v(e)<L_v/(e+1)\), and \(L_r<L_q\). As \(D\ge D_0\), \((\lambda+\nu/D_0)L_q^2>3\) is necessary. This gives the following exact odd-integer caps and prime counts (the successful comparison is strict).

| \(b\) | \(D_0\) | Odd \(q\) cap | Odd primes \(q>3\) tested |
|---:|---:|---:|---:|
| 1 | 4 | 15 | 4 |
| 2 | 4 | 25 | 7 |
| 3 | 4 | 47 | 13 |
| 4 | 4 | 91 | 22 |
| 5 | 4 | 257 | 53 |
| 6 | 5 | 2,313 | 342 |
| 7 | 15 | 7,971 | 1,004 |

If \(p=5\), the sign condition \(\alpha L_5 L_q^2>3\) confines \(q\) to 7, 11, 13. For \(q=11,13\) the sign condition \(\alpha L_5 L_q L_r>3\) bounds \(r\), yielding ten fixed supports. For \(q=7\), choose the first doubling threshold \(E\) such that \(\alpha h_5(E)h_7(E)>3\). Then at least one of \(b,c\) is less than \(E\), so fix its prime \(u\) and exponent \(e\) in either orientation and let \(v\) be the other smaller prime.

## Mixed split and fixed supports

In all remaining branches one smaller odd prime \(u\) and exponent \(e\) and the other smaller prime \(v\) are fixed, with unknown exponent \(f\) at \(v\). Put
\[
 \gamma=\alpha h_u(e)L_v,\qquad B=\beta S_u(e).
\]
The mixed nonresonance in the three-prime proof applies since \(A\le2\min(u,v)\), so \(\gamma\ne3\). If \(\gamma>3\), double a cap on \(f\) until \(\alpha h_u(e)h_v(f)>3\). Every larger \(f\) is excluded. Once both lower powers are fixed, with exact cofactor quantities \(H,S,U\), the positive ray gap \(\eta=2U-H\) satisfies
\[
 0<\eta\le H/(r-1)+2S/(d+1).
\]
Thus either \(r-1\le2H/\eta\), handled by a finite prime sieve and ray divisibility, or \(d+1\le4S/\eta\), handled by the unique ceiling candidate
\[
 r=\left\lceil\frac{dH+S}{(d+1)\eta-S}\right\rceil
\]
when its denominator is positive. This follows because the denominator is the sum of terms in \(1/r,\ldots,1/r^d\), with leading coefficient \(dH+S\) and all further coefficients positive and no larger.

If \(\gamma<3\), set \(\delta=3-\gamma\) and \(R=1+\lfloor 2\gamma/\delta\rfloor\). For primes \(r\le R\) the problem has fixed prime support and two free exponents. Apply the [two-free-exponent cutoff](last-two-exponents.md), with the valuation improvement below. The ten wholly fixed supports are handled by weighted rational-box thresholds and lower exponent screens as in the [dyadic exponent one proof](v2-one-three-primes.md), followed by the same two-free-exponent and exact last-ray tests.

The improvement is a precise extension of the parity case of the last-two-exponent cutoff. For fixed cofactor \(m\) and odd prime bases \(v<r\), the cleared coefficient of \(v^f r^d\) is
\[
 I=H(m)vr((v-1)(f+1)-1)((r-1)(d+1)-1)
 +\sigma(m)vr(v-1)(r-1)-2U(m)(f+1)(d+1)(v-1)^2(r-1)^2.
\]
With \(\ell=v_2(v-1)+v_2(r-1)\), if
\[
 v_2(H(m))<\min\big(v_2(\sigma(m))+\ell,\,1+v_2(U(m))+2\ell\big),
\]
the first summand has uniquely lowest 2-adic valuation, so \(I\ne0\) for every exponent pair. Then the logarithmic \(k_0\) cutoff applies without the sign-based enlargement for even \(H(m)\). Otherwise use the original sign-based cutoff. In particular the largest problematic partial interval, \(u=3,e=7,v=257\), has \(v_2(H(4\cdot3^7))=2\), \(v_2(\sigma(4\cdot3^7))=4\) and \(v_2(v-1)=8\), so the valuation improvement applies on the entire interval.

## Unbounded largest-prime branch

Assume \(\gamma<3\) and \(r>R\). Write \(s=S_v(f), t=S_r(d)\). In (1) the expression is
\[
 \gamma L_r(1-s/v)(1-t/r)+Bst.
\]
As \(r-1>2\gamma/\delta\), \(\gamma L_r<3-\delta/2\). Discarding the factor \(1-t/r<1\) shows the expression is at most \(\gamma L_r+(Bt-\gamma L_r/v)s\). Hence \(Bt>\gamma L_r/v\) is necessary, and since \(t<L_r/(d+1)\),
\[
 d+1<Bv/\gamma.
 \tag{2}
\]
Also \(\delta/2<Bst < B L_v(1+1/R)/((f+1)(d+1))\). Thus
\[
 f+1 < \frac{2B L_v(1+1/R)}{\delta(d+1)} .
 \tag{3}
\]
This leaves a finite loop in \(f,d\) while \(r\) is still arbitrary. Purely forming the exact integer \(v^f\) at each such pair is unnecessary.

For this loop use \(H_0,\Sigma_0,U_0\) at the fixed cofactor \(4u^e\), \(w=v-1,C=f+1,X=v^f\), and define
\[
 P_0=H_0v(wC-1),\qquad Q_0=\Sigma_0vw,\qquad M_0=2U_0 C w^2 .
\]
After dividing the exact lower-power quantities by \(X/w^2\), their corresponding \(H,\sigma,2U\) are
\[
 P=P_0+H_0/X,\qquad Q=Q_0-\Sigma_0 w/X,\qquad M_0.
\]
The exact candidate ceiling is \(r=\lceil N/g\rceil\), where \(N=dP+Q,\ g=(d+1)(M_0-P)-Q>0\). Freeze \(X^{-1}\) to zero to obtain integer \(N_0=dP_0+Q_0,\ g_0=(d+1)(M_0-P_0)-Q_0\). The two errors are bounded by
\[
 |N-N_0|,\ |g-g_0|\le E_0/X,\qquad E_0=(d+1)H_0+\Sigma_0w .
\]
For each \(d\), let \(F_+\) be the integer upper bound on \(f+1\) from (3), and \(N_{\max}=dH_0vw F_+ +\Sigma_0 vw\ge N_0\). Starting at the first \(f\) with \(X>4(1+N_{\max})E_0\), the error \(\epsilon=E_0/X\) is small enough for exact ceiling screening: if \(g_0<0\) then \(g<0\); if \(g_0=0\), use the exact formula. If \(g_0>0\),
\[
 \left|\frac{N}{g}-\frac{N_0}{g_0}\right|
 \le\frac{\epsilon(g_0+N_0)}{g_0(g_0-\epsilon)}
 <\frac1{g_0}.
\]
Consequently the ceiling is unchanged if \(N_0/g_0\) is not integral, and otherwise it is one of \(N_0/g_0,N_0/g_0+1\). Both are screened in the integral case. Below the freeze threshold use exact arithmetic.

For a prospective \(r>R\) that is odd and greater than \(v\), the following necessary congruences can be evaluated before constructing \(v^f\).
1. **Modulo \(v\):** since \(H(v^f),\sigma(v^f)\equiv1\pmod v\), require \(H_0H(r^d)+\Sigma_0\sigma(r^d)\equiv0\pmod v\). For \(z=r\bmod v\) reject \(z=0\) because the primes are distinct. If \(z=1\), the two local sums modulo \(v\) are \((d+1)(d+2)/2\) and \(d+1\), computed as integers first. Otherwise multiply by \((z-1)^2\); the two residues become \(((d+1)(z-1)-1)z^{d+1}+1\) and \((z^{d+1}-1)(z-1)\).
2. **Modulo \(r\):** require \(r\mid H(4u^e v^f)+\sigma(4u^e v^f)\) from the last-ray divisibility. Since \(r>v\) is prime, \(w^2\) is invertible modulo \(r\); use its cleared form
\[
 H_0\{v(wC-1)X+1\}+\Sigma_0w(vX-1)\equiv0\pmod r
\]
with \(X\) obtained by modular exponentiation.

If any candidate survives, recover the original exact \(r\) and retest the modular conditions and \(r^d\mid(r-1)\sigma(4u^e v^f)-H(4u^e v^f)\) before the final exact equality. Candidate pools may temporarily include composite \(r\); all rejections are necessary for prime \(r\), and the replay encounters no exact equality even when composites are admitted into a final candidate test. Thus no primality assumption about a recovered integer is used to certify the empty search.

## Exact replay

Run the [checker](verify_v2_two_three_primes.js) with Node.js 18+. These are the asserted full replay totals.

| Stage | Count |
|---|---:|
| \(p=3\) pairs \((b,q)\) | 1,445 |
| Fully fixed prime supports | 10 |
| Partially fixed prime supports | 50,584 |
| Modular pair-ray screens | 793,772 |
| Exact final-ray exponent recoveries / equality tests | 1,617 / 17 |
| Fixed lower-prime-power pairs from \(\gamma>3\) | 1,511 |
| Bounded last-prime candidates / larger ceiling candidates | 2,883,907 / 9,827 |
| Terminal exact equality tests there | 886 |
| Exponent pairs in the unbounded \(\gamma<3\) branch | 115,215 |
| Frozen ceilings / exact ceiling recoveries there | 52,940 / 45,483 |
| Pass modulo \(v\) / pass modulo \(r\) in frozen screening | 13 / 0 |
| Equalities in all branches | 0 |

The maximum partial-support \(R\) was 392,318; the maximum terminal bounded-prime cap was 4,047,860. The largest bound on \(f\) from the weaker mixed cap was 42,902. The exact arithmetic replay took 2.606 seconds before adding asserted counters and positive modular-evaluation controls. All search bounds and equality tests are integer/rational, and the Number-based residue loops and sieves have explicit safe-integer envelopes. The conclusion concerns \(v_2(n)=2\), not any larger dyadic exponent.
