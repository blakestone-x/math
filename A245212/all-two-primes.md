# No solutions with exactly two odd prime bases in Krizek’s second divisor identity

Consider \(n=2^ap^bq^c\), where \(p<q\) are distinct odd primes and \(b,c\ge1\), in the identity \(H(n)+\sigma(n)=2n\tau(n)\), where \(H(n)=\sum_{d\mid n}d\tau(d)\). **Theorem.** No such integer satisfies the equality conjecture for [OEIS A245212](https://oeis.org/A245212). The proof is computer-assisted, using exact integer search in the finite domain established below.

This proof reduces every pattern left by the earlier [\(b\le9\) or \(c\le10\) certificate](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/A245212/low-exponents-10.md) and [\(D=(b+1)(c+1)\le1024\) certificate](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/A245212/d1024-certificate.md) to a practical exact replay. It isolates all exponent bounds before checking individual candidate primes. The result concerns exactly two distinct odd prime bases, not arbitrary odd support.

## Preliminary bounds

Use \(A=a+1,\ B=b+1,\ C=c+1,\ t=2^A,\ r=p-1,\ s=q-1,\ X=p^b,\ Y=q^c,\ D=BC,\ m=\min(b,c)\). The earlier [two-prime finiteness](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/A245212/single-exponent-finiteness.md) and [tight dyadic cutoff](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/A245212/cutoff-2800.md) exclude \(a=0\) and prove
\[
 2\le A\le2799,\quad q>A,\quad p\le2A+1,\quad m<128 A,\quad
 C\le36(m+1),\quad D\le36 A(m+1)^3.
 \tag{1}
\]
They also give the two mutual prime-power divisibilities, in the following bounding form:
\[
 Y\le\frac32(B+1)tXq,\qquad X\le3(C+3)AtY .
 \tag{2}
\]
The minor sharpening in the first bound uses \(q>A\) in the version \(\frac32tX(q+AB)\). We now treat only \(b\ge10,\ c\ge11\). The [frozen gap estimate](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/A245212/d1024-certificate.md) gives \(A<7p/6\). Indeed put \(F_0=p(rB-1)\), \(S_0=pr\). The positive exact normalized gap at \(q=\infty\) is
\[
 g=ABC r^2-C(a+1/t)(F_0+1/X)-(1-1/t)(S_0-r/X),
\]
and differs from \(g_0=ABC r^2-CaF_0-S_0\) by
\[
 g_0-g=(CF_0-S_0)/t+(Ca-r)/X+(C+r)/(tX)>0.
 \tag{3}
\]
Now \(g_0=C\{prB+A(p-rB)-p\}-pr>0\), so \(A<prB/(rB-p)\le7p/6\), where \(B\ge11,\ p\ge3\). Write \(P=\max(3,\lfloor6A/7\rfloor+1)\), a lower bound for \(p\) without testing primality.

## A larger-prime bound depending only on the exponent product

The ceiling formula \(q=\lceil N/g\rceil\) uses
\[
 N=c(a+1/t)(F_0+1/X)+(1-1/t)(S_0-r/X)\le A p r D.
 \tag{4}
\]
For clarity, the positive gap before scaling \(g\) is a sum of the lower terms in \(H(q^c)/q^c\) and \(\sigma(q^c)/q^c\). The first coefficient is \(N\), and all following coefficients are nonnegative and at most \(N\), so \(N/q\le g<N/(q-1)\). This also proves uniqueness of the last prime once \(A,p,b,c\) are fixed.

There are two upper bounds, used with explicit integer tests in the replay.
* **Uniform full gap.** Freeze the \(X^{-1}\) contribution in \(g\), leaving \(t^{-1}\) exact. The resulting gap is positive by (3) and a multiple of \(1/t\). The subtracted \(X^{-1}\) contribution is \(\{C(a+1/t)-r(1-1/t)\}/X\le AC/X\). If \(X\ge2tAC\), then \(g\ge1/(2t)\), hence \(q\le Q_0(A,D)=25t A^3D\).
* **Polynomial gap.** Suppose a valid upper bound \(D_*\) is known for \(D\), with \(4(2A+1)(2A)D_*<t\). If \(X\ge8AC\), each of the two grouped corrections in (3) is at most \(1/4\). Thus \(g\ge1/2\), since \(g_0\) is a positive integer. From (4), \(q\le Q_1(A,D)=1+4A^2(2A+1)D\).

In either mode, \(Q_i(A,D)\) is increasing and at most linear in \(D\) in the sense \(Q_i(A,\lambda D)\le\lambda Q_i(A,D)\) for \(\lambda\ge1\).

## The parity obstruction and the principal freeze

Set \(G=at+1,\ J=t-1,\ u=rB-1,\ v=sC-1\). After clearing denominators the full identity reads \(I XY+L X+M Y+E=0\), with
\[
 \begin{split}
 I&=G p q u v+Jpqrs-tABC r^2s^2,\\
 L&=p(Gu-Jrs),\qquad M=q(Gv-Jrs),\qquad E=G+Jrs .
 \end{split}
 \tag{5}
\]
Here \(I\) is odd: \(G,p,q,u,v\) are odd and the other terms are even. Moreover \(|L|/t\le A q^2 B,\ |M|/t\le A q^2 C,\ E/t\le A q^2\): for the first two take the maximum of the two positive terms in each difference, use \(G/t\le A,\ J/t<1,\ r\le2A\) and \(p<q\); for the last \(A+rs<A(1+2q)\le A q^2\). Since \(B+C+1\le BC\) in this range, (5) forces
\[
 1\le |I|\le \frac{t A D q^2}{\min(X,Y)}.
 \tag{6}
\]
The same coefficient bounds with \(G=a,\ J=1,\ t=1\) apply when freezing the two odd tails **before** the dyadic term. Unlike \(I\), the principal integer
\[
 K=ABC r^2 s^2-apq u v-pqrs
\]
is not necessarily odd. In fact, using \(W=[H(p^b)H(q^c)-\sigma(p^b)\sigma(q^c)]/(XY)\), the normalized identity gives the inequality
\[
 \left|K-\frac{r^2 s^2 W}{t}\right|
 \le \frac{A D q^2}{\min(X,Y)},\qquad
 \frac7{16}D\le W\le\frac94D .
 \tag{7}
\]
The latter bounds follow from \(B\le H(p^b)/X\le3B/2\), \(1\le\sigma(p^b)/X\le3/2\), and the analogues for \(q\). In particular the principal dyadic term has absolute upper bound \(9 A^2 D q^2/t\).

If \(K=0\), then \(q\mid ABC\), by reduction modulo \(q\). As \(q>A\), \(q\mid B\) or \(q\mid C\). Also (7) and \(r^2s^2\ge q^2\) give \(\min(X,Y)\le(16/7)At\). But if \(q\mid C\) then \(c\ge q-1\ge A\); by (2) both \(X,Y\) are at least \((A+1)^{A-1}/(3Dt)\). If \(q\mid B\), then \(b\ge A\) and both \(X,Y\) are at least \(P^A/(6ADt)\). These lower bounds follow using \(B+1\le2D,\ C+3\le2D\). Consequently the replay excludes \(K=0\) whenever
\[
 7(A+1)^{A-1}>96 A D_*t^2,\qquad 7P^A>96 A^2 D_*t^2 .
 \tag{8}
\]
The first condition is deliberately stronger than needed. This use of the actual \(X,Y\) in (2), rather than bounding both by \(p^m\) again, is important.

## Certified dynamic exponent domain

For each \(A\) independently, set \(d_j=36A(j+1)^3\). Start with the preceding \(m\le128A-1\). Select the polynomial mode if its gap condition holds at the corresponding \(D_*=d_{128A-1}\); otherwise begin in the full gap mode. For \(j\ge10\), the mode's condition on \(X\) is guaranteed throughout \(m\ge j\) if \(P^j\ge72 A(j+1)t\) in the full gap mode, or \(P^j\ge288 A(j+1)\) in polynomial mode. This uses \(C\le36(m+1)\) and the exponential growth of \(P^m\). Equation (6) thus excludes every \(m\ge j\) if also
\[
 P^j>t A d_j Q_i(A,d_j)^2 .
 \tag{9}
\]
Indeed the right hand side when \(j\) is replaced by \(j+1\) increases by a factor at most \(((j+2)/(j+1))^9\le(12/11)^9<3\le P\). This provides a smaller upper bound on \(m\), and if the polynomial gap condition has become true at the improved bound, repeat (9) in polynomial mode.

Lastly, with this upper bound on \(m\), set \(D_*\) accordingly. In polynomial mode, suppose (8) holds and \(18 A^2D_*Q_1(A,D_*)^2<t\). Then whenever \(j\) also meets the polynomial \(X\) condition and
\[
 2A d_j Q_1(A,d_j)^2<P^j ,
 \tag{10}
\]
equation (7) implies \(|K|<1\) for all \(m\ge j\), by the same monotonicity argument. But (8) rules out \(K=0\). Thus (10) improves the bound further. The same test covers every smaller \(A\), whether or not its principal refinement applies. For example, the maximum \(m\) for \(160\le A\le511\) is at most 18, for \(512\le A\le1023\) at most 17, for \(1024\le A\le2047\) at most 16, and for \(2048\le A\le2799\) at most 15.

For an individual \(A\), let \(h\) be the resulting upper bound for \(m\), and \(Q_{\rm low}=\max(A+1,P+2)\), a lower bound for \(q\). Every remaining pattern is produced exactly once by these two loops:
1. For \(10\le b\le h\), admit \(c\ge11\) through \(B+\lfloor\log_{Q_{\rm low}}(\frac32(B+1)t)\rfloor\). This is (2), using \(X<q^b\); the loop computes the logarithmic bound by discrete powers, using no floating-point logarithms.
2. For \(11\le c\le h\), examine \(b>h\). For each fixed \(c\), find the least integer \(k\ge c\) such that \(P^k\) meets the mode's \(X\) condition with exact \(C\), and \(P^k>3(C+3)At\,Q_i(A,(k+1)C)^c\). Every \(b\ge k\) is then impossible by the second inequality in (2). Monotonicity follows because for \(k\ge c\) the right hand side increases by at most \(((k+2)/(k+1))^c<e<3\le P\) per unit increase of \(k\). The checker uses doubling and binary search for the threshold.

## Independent replay

The [executable](verify_all_two_primes.js) uses the two loops with the exact preceding integer inequalities and the parity test below, as well as the same necessary small-prime filters and certified ceiling recovery as [the 1,024-divisor verifier](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/A245212/d1024-certificate.md). Results beyond \(D=4096\) specifically cover every such pattern, with no upper bound on \(D\) supplied to the program.

The smaller-prime loop tests all odd primes \(P\le p\le2A+1\), using trial division up to their square roots. For the parity test, all prime powers in the two odd factors are odd, so \(H(p^b)\) is odd precisely when \(b\bmod4\) is 0 or 1, and \(\sigma(p^b)\) is odd precisely when \(b\) is even. Reducing the exact two-prime identity modulo 2 requires these two products to have equal parity, since \(G,J\) are odd and \(tABCXY\) is even.

Although the exponent-product bound now varies with \(A\), the numerical thresholds of the old frozen-ceiling proof remain valid: the generated envelope satisfies \(D\le78078<2^{17}\), \(p\le5599<2^{13}\), \(A<2^{12}\). In the both-frozen branch the principal numerator and denominator products are less than \(2^{53}\), using the stronger \(p\le5599,\ A\le2799\) (for example \(A p^2 D<7\cdot10^{15}\)), and the rounding-adjustment products are too, since \(N_0+g_0=A D r^2-aF_0<2^{53}\). The error in each numerator or denominator is at most \(2^{43-128}\), by (3) and (4) and direct expansion of \(N-N_0\) where \(N_0=caF_0+S_0\). Since \(N_0<2^{53}\), the integer frozen-ceiling lemma applies unchanged. In the dyadic-only branch \(X<2^{128}\), so \(N_0<2^{158}\) and the maximum perturbation is at most \(2^{147-512}\), again sufficient; operations are BigInt. All final tests use the original equality exactly. The sieve only discards pairs failing necessary congruences for a larger prime, so an empty result does not require a separate final-prime proof.

The replay above \(D=4096\) completed with 305,543 parity-admissible \((A,b,c)\) patterns, 13,625,768 \((A,p,b,c)\) tuples, 1,997,917 after local filters, 438,178 exact larger-base recoveries, 6,798 candidates after the mod-\(p\) check, 1,086 final exact tests, and zero equalities. Its run included exact arithmetic controls for the dyadic identity and larger-prime recovery, and modular evaluations against direct sums; total 27.818 seconds including setup. The default full rerun used the same proof with inclusive lower bound \(D=1025\) and **no upper bound on \(D\)** in the invocation:
 
| Stage | Full residual count |
|---|---:|
| Parity-admissible \((A,b,c)\) patterns | 2,647,110 |
| \((A,p,b,c)\) tuples in the smaller-prime loop | 578,521,830 |
| After frozen gap and local unit filters | 90,970,748 |
| Both tails frozen for candidate screening | 80,466,458 |
| Only dyadic tail frozen for candidate screening | 9,616,738 |
| Exact larger-base recoveries | 904,437 |
| Actual odd \(q>p\) surviving modulo \(p\) | 27,423 |
| After modulo \(q\), tested for exact equality | 1,352 |
| Equalities | 0 |

The default replay took 181.509 seconds, including setup. Its maximum \(b,c,D\) in the proven envelope are 1,182, 260 and 78,078 respectively, drawn from different patterns. The executable asserts the coverage counters. Run with Node.js 18+ as `node verify_all_two_primes.js`; the same checker also supports the independently replayed unbounded tail with `node verify_all_two_primes.js 4097`.

Every exactly-two-odd-prime pattern lies in one of the pinned earlier certificates or in this residual run. The conclusion does not address integers with three or more distinct odd prime divisors.
