# Dyadic exponent sixteen: adaptive resonant reduction at \(p=17\)

**Theorem.** If \(65536\cdot17^bq^cr^d\), \(17<q<r\) distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212), then \(b\le160\) and \((b,q)\) belongs to an explicitly generated list of 51,851 supports. This standalone adaptive result does not claim exact exclusion of those supports.

The [linear-log bound](resonant-linear-bound.md) gives \(17^b<2^{2975}\), and exact powering gives \(17^{727}<2^{2975}<17^{728}\). Thus \(B\le728<2^{16}\); the [resonance lemma](resonant-p-a.md) gives \(D_0=4,\ q\le288 B\). With \((H_0,\sigma_0,U_0)\) the local values at \(65536\cdot17^b\), put \(P=H_0,\ S=\sigma_0,\ M=2U_0,\ \Delta=M-P>0\). The stronger exact penultimate-prime condition is
\[
 (4P+S)q^2>4M(q-1)^2 .
\]
The support sieve starts at \(q=19\), the first prime strictly above 17.

## Envelopes and integer freeze tests

Use the [row-wise and support-wise adaptive proof at \(p=13\)](v2-twelve-p13-adaptive.md) with the new minimum prime 19. In the sign-positive branch use the largest bound \(Pq/((q-1)(M-\Delta q))\) on \(C=c+1\), attained at one of the two admitted endpoints below \(M/\Delta\). If the integral bound is \(F\), then \(D=d+1\le F+1+\lceil\log_{19}(2(H_0+\sigma_0)(F+2))\rceil\). In the negative branch use the first admitted prime above \(M/\Delta\) to bound each of \(R=1+\lfloor2Pq/(\Delta q-M)\rfloor\) and the late \(CD\) by \(4Sq/(\Delta q-M)\). In the bounded branch the [uniform last-two-exponent cutoff](uniform-last-two.md) at base 19, plus mutual divisibility, gives \(CD\le k(1+\max(c_{\max},d_{\max}))\). If \(r\mid2U_0\), then \(r\mid B\), while the prefix \(H/\sigma>B\ge r\) makes both residual coefficients positive, preserving the cutoff. For a prescribed \(q\) all these bounds use that \(q\) itself and the logarithmic base \(q\).

Let \(Q,L,T\) be the bit lengths of the upper bounds on \(q,B,CD\), respectively. Use the [standard gap and telescoping tests](v2-twelve-p13-adaptive.md) with
\[
 G=2097153<2^{22},\quad J=131071<2^{17},\quad w=p-1<2^5,\quad p<2^5,\quad p^2<2^9 .
\]
Their exact bit thresholds become
\[
\begin{aligned}
 y_0&=4+\max(T+31+L,27+Q),\\
 \rho_1&=\max(T+32+L+y_0,28+y_0),\\
 \rho_2&=\max(T+31+L+2Q,27+2Q),\\
 z_1&=\max(34+L+2Q+T,\,2(30+2Q),\,\rho_2+1),\\
 y_1&=4+\max(31+L+2\rho_2+T,\ 27+Q+2\rho_2,\ 32+L+T+z_1,\ 28+Q+z_1).
\end{aligned}
\]
Use the single/frozen lower gap for \(Y\le2^{y_0}\) and the double-frozen lower gap for \(Y>2^{y_0}\); if the necessary \(X\)-tail margins hold, the frozen gap is a nonzero multiple of 17, giving \(g>8\) and \(r<2^{\rho_1}\) or \(r<2^{\rho_2}\). For \(Y\le2^{y_0}\) and \(2^{y_0}<Y\le2^{y_1}\) use \((y,\rho)=(y_0,\rho_1),(y_1,\rho_2)\), respectively, with split \(Z=2^z\) and \(z=3+\max(T+32+L+y,28+\rho+y)\); freeze \(p\) or \(p,r\). For \(Y>2^{y_1}\) split at \(Z=2^{z_1}\), freezing \(p,q\) or all three. The same integer error margins used in the earlier adaptive proof make each frozen discrepancy below 1 against a nonzero integer. The checker explicitly verifies every logarithmic inequality, using only bit lengths and exact arithmetic.

The [adaptive checker](verify_v2_sixteen_p17_adaptive.js) asserts that 574 of the 727 first-exponent rows fail the row-wise test. The 153 rows not excluded at that stage are \(1,\ldots,150,\ 157,\ 160,\ 165\). The support-wise test excludes 17,735 further \((b,q)\) and leaves exactly 51,851, with no support at \(b=165\). No \(c,d,r\) is enumerated in this computation.
