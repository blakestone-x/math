# A 2-adic exponent-product sieve for A245212

Let \(H(n)=\sum_{d\mid n}d\tau(d)\), \(S(n)=\sigma(n)\), \(U(n)=n\tau(n)\). This gives a startup sieve not requiring any candidate odd prime to be known: for a fixed prefix \(m\) and possible two further distinct odd primes \(q,r\nmid m\), it excludes certain exact exponent factors \(C=c+1,D=d+1\) in the equation \(H(mq^c r^d)+S(mq^c r^d)=2U(mq^c r^d)\). In particular it can raise the lower product bound for \(CD\), thereby shrinking the allowed second-prime interval before any mixed replay.

## Exact local valuations

Write \(\operatorname{ord}_2\) for the binary valuation. For any odd prime \(v\) and \(E=e+1\),
\[
 \operatorname{ord}_2 H(v^e)=\operatorname{ord}_2(E)+\operatorname{ord}_2(E+1)-1,\quad
 \operatorname{ord}_2 S(v^e)=
 \begin{cases}
 0,&E\text{ odd},\\
 \operatorname{ord}_2(E)-1+\operatorname{ord}_2(v+1),&E\text{ even}.
 \end{cases}
\]
To see this, let \(V_j=\sum_{i=0}^{j-1}(i+1)v^i\), \(S_j=\sum_{i=0}^{j-1}v^i\). With \(j=2u\) for odd \(u\), \(V_j\) has precisely \(u\) odd summands and is odd, while \(S_j=(1+v^u)S_u\) and \(\operatorname{ord}_2(1+v^u)=\operatorname{ord}_2(1+v)\). For even \(j\),
\[
 V_{2j}=(1+v^j)V_j+jv^jS_j,\qquad S_{2j}=(1+v^j)S_j.
\]
Here \(1+v^j\) has valuation 1 and \(S_j\) is even, so doubling proves the formulas for even \(j\) by comparing distinct valuations in the two summands. For odd \(j\), \(S_j\) is odd and \(V_j=V_{j+1}-(j+1)v^j\) has valuation \(\operatorname{ord}_2(j+1)-1\) by the already proved even case.

As immediate global consequences, if \(n\) has any odd-prime factors and all their exponents are odd, it cannot solve the equation: the \(H(n)\)-valuation is smaller than both the \(S(n)\)-valuation and the \(2U(n)\)-valuation. If all odd-prime exponents are even, each must be a multiple of 4, since \(S(n)\) is odd, \(2U(n)\) even, and thus every odd local \(H\)-factor must be odd.

## Pair admissibility test

Set \(h_0=\operatorname{ord}_2 H(m), s_0=\operatorname{ord}_2 S(m), w_0=\operatorname{ord}_2(2U(m))\), and write \(v(x)=\operatorname{ord}_2(x)\). The exact valuations of \(H\) and \(2U\) at the full integer are
\[
 h=h_0+v(C)+v(C+1)+v(D)+v(D+1)-2,\qquad w=w_0+v(C)+v(D).
\]
If \(C,D\) are both odd, the sigma valuation is exactly \(s_0\); a pattern passes only if
\[
 \begin{cases}
 w>h,&h=s_0,\\
 w=\min(h,s_0),&h\ne s_0 .
 \end{cases}
\]
If at least one of \(C,D\) is even, the sigma valuation is no smaller than \(s_{\min}=s_0+v(C)+v(D)\), as every odd prime plus 1 is even. A necessary relaxed test is
\[
 h=w\qquad\text{or}\qquad \min(h,w)\ge s_{\min}.
\]
Indeed when \(h<w\) the sigma valuation must equal \(h\), and when \(h>w\) it must equal \(w\); when \(h=w\) it may exceed \(w\). Candidates are not asserted to exist just because a valuation pattern survives.

With \(P=H(m),S=S(m),W=2U(m)>P\), strict lower bounds for the local normalized factors give \(F=CD\ge F_0=\max(4,1+\lfloor S/(W-P)\rfloor)\). Find the first integer \(F\ge F_0\) for which a factorization \(CD=F\), \(C,D\ge2\), survives the pair test. Since the test is symmetric in \(C,D\), only divisors \(C\le\sqrt F\) need testing. This first surviving product \(F_2\) is a necessary floor for every actual \(CD\). It can also supply the per-column lower bound \(D\ge\lceil F_2/C\rceil\) in any exact mixed replay, including bounded affine intervals and ordinary late branches.

Finally any solution must satisfy
\[
 (P+S/F_2)L_qL_{q+2}>W,\qquad L_v=v/(v-1),
\]
since \(r\ge q+2\) and the exact local ratios are below the indicated limit factors. This bound tightens the earlier sign \((P+S/F_0)L_q^2>W\). It is an integer comparison after clearing positive denominators.

## Exact dyadic-exponent twenty-four startup

Use \(A=25,t=2^{25},H(2^{24})=805306369,\sigma(2^{24})=33554431,U(2^{24})=419430400\). For the prescribed prefix rows below, the [checker](verify_v2_twentyfour_parity.js) asserts both the old and new caps and exact prime counts.

| \(p\) | \(b\) | \(F_0\) | \(F_2\) | Old integer \(q\) cap | New integer \(q\) cap | Old prime count | New prime count |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 13 | 1 | 8 | 14 | 5,199 | 1,298 | 686 | 205 |
| 17 | 1 | 4 | 14 | 308 | 193 | 56 | 37 |
| 17 | 2 | 12 | 12 | 30,600 | 30,599 | 3,295 | 3,295 |
| 19 | 1 | 4 | 9 | 210 | 159 | 38 | 29 |
| 19 | 2 | 4 | 6 | 1,045 | 647 | 167 | 110 |
| 19 | 3 | 15 | 30 | 54,151 | 5,142 | 5,505 | 677 |
| 23 | 1 | 4 | 21 | 143 | 108 | 25 | 19 |
| 23 | 2 | 4 | 6 | 246 | 214 | 44 | 38 |
| 23 | 3 | 4 | 21 | 387 | 273 | 67 | 49 |
| 23 | 4 | 4 | 6 | 588 | 487 | 98 | 84 |
| 23 | 5 | 4 | 21 | 898 | 548 | 145 | 92 |
| 23 | 6 | 4 | 4 | 1,441 | 1,440 | 219 | 219 |
| 23 | 7 | 4 | 21 | 2,633 | 1,099 | 373 | 175 |
| 23 | 8 | 4 | 6 | 7,382 | 3,037 | 929 | 426 |
| 23 | 9 | 5 | 21 | 22,407 | 2,751 | 2,498 | 392 |
| 23 | 10 | 8 | 10 | 56,043 | 15,297 | 5,678 | 1,777 |
| 23 | 11 | 22 | 62 | 290,451 | 18,333 | 25,253 | 2,092 |

This reduces the total prescribed prime/exponent supports from 45,076 to 9,716. At \(p=23,b=11\), the factor-product floor rises from 22 to 62 and the \(q\) cap drops from 290,451 to 18,333. This is a scope reduction, not by itself a complete exclusion of \(v_2(n)=24\).
