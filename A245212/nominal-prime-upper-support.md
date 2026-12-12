# Exact nominal upper support for ordered primes

Let \(A=a+1\ge34\), \(t=2^A\), \(\alpha=A-1+1/t\), \(A<p<q<r\) distinct odd primes, and \(L_v=v/(v-1)\). On an ordered support of A245212 one may restrict \(p<3A\). In this upper strip the signs used to retain ordered prime bases are unchanged on removing \(1/t\) from \(\alpha\):
\[
 \alpha L_pL_q^2>A\ \Longleftrightarrow\ (A-1)L_pL_q^2>A,\qquad
 \alpha L_pL_q>A\ \Longleftrightarrow\ (A-1)L_pL_q>A,
\]
and, on retained pairs,
\[
 \alpha L_pL_qL_r>A\ \Longleftrightarrow\ (A-1)L_pL_qL_r>A .
\]
This statement concerns prime bases and necessary vertex signs, not the full divisor-sum identity.

Let \(\delta=p-A,\ B=A(p-1)\), \(D=\delta q-B\), and \(N=B(q-1)\) on the negative mixed side \(D>0\). The exact useful prime cap is
\[
 r\le R_0=\left\lfloor\frac{N-1}{D}\right\rfloor.
\]
For any certified smaller cap \(R\le R_0\) with \(R>q\), every retained prime \(r\le R\) has rationally spaced excess
\[
 \alpha L_pL_qL_r-A
 > \frac{N-Dr}{(p-1)(q-1)(r-1)}
 \ge \frac{N-DR}{(p-1)(q-1)(R-1)} >0 .
\]
Thus a composite last base close to an integer crossing cannot make the negative-tail gap artificially small.

## Proof

Use the [symbolic upper-strip floors](upper-symbolic-floors.md). Their exact quadratic for the first comparison allows the integer tie \(B(2q-1)=\delta q^2\), but the tie would force \(q\mid B\), impossible since \(q>p>A\). The exact mixed split differs from the nominal \(B/\delta\) without crossing a new integer; a nominal equality would also force \(q\mid B\). This gives the first two assertions. On a positive mixed pair the last comparison is positive for both coefficients, even without using primality of \(r\).

On a negative mixed pair, the previous integer last-cap theorem applies for \(\delta\ge2,\ A\ge34\) or \(\delta\ge1,\ A\ge37\). It gives \(r\le\lfloor N/D\rfloor\). Its nominal tie \(D r=N\) at a prime \(r\) would imply \(r\mid B(q-1)=A(p-1)(q-1)\), impossible because all three factors are less than \(r\). The only missing prime case in these thresholds is \(A=36,p=37\), since \(p=A+1\) is composite at \(A=34,35\).

In that last case \(B=1296\). At \(q\ge1298\), the same convex endpoint calculation works with left endpoint 1298 and right endpoint \(2(B+1)=2594\): the two exact numerator comparisons are \(80{,}727{,}527{,}738<137{,}438{,}953{,}472\) and \(322{,}536{,}852{,}362<89{,}197{,}880{,}803{,}328\), respectively. At \(q=1297\), put \(N=1679616,\ Y=37\cdot1297=47989\). Then \((N+1)Y>2^{36}\) and \((N+2)Y<2\cdot2^{36}\); the exact real cap \(N2^{36}/(2^{36}-Y)\) lies strictly between \(N+1\) and \(N+2\). The extra possible endpoint \(N+1=1679617=17\cdot98801\) is composite, and \(N\) is even. Thus even this prime case has the strict nominal cap, and the last sign is unchanged. Subtracting the nominal curve gives the displayed gap inequalities.

For the [a35 support](v2-thirtyfive-scoped.md) at \((37,1297)\), the nearby odd integers \(1679615,1679613,1679611\) factor as \(5\cdot335923,\ 3\cdot559871,\ 31\cdot54181\), respectively. Hence \(R=1679609\) is certified without any unbounded search. The support checker uses at most 64 odd predecessor trials per negative-near cap, bounded by 2,000,000, and never needs to enumerate possible large last bases.
