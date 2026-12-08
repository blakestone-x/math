# Symbolic mixed and last-base floors on the upper strip

Let \(A=a+1\ge17,\ t=2^A,\ G=(A-1)t+1\), \(\alpha=G/t\), and \(L_v=v/(v-1)\). On an ordered support \(p<q<r\) of [A245212](https://oeis.org/A245212), the usual normalized vertex bound requires \(\alpha L_pL_qL_r>A\), in particular \(\alpha L_p^3>A\). This implies \(p<3A\): at \(p=3A\),
\[
 A(3A-1)^3-(A-1)(3A)^3=A(9A-1)>(3A)^3/2^A.
\]
The last inequality follows, for example, from \(2^A>4A\) and \(A\ge17\). This small-prime condition is essential to the following estimates.

**Upper mixed floor.** Suppose \(A<p<3A\). Write \(\delta=p-A>0,\ B=A(p-1)\). The mixed limit \(\alpha L_pL_q\) crosses \(A\) at
\[
 x=\frac{Bt}{\delta t-p},\qquad \frac{B}{\delta}<x<\frac{B+1}{\delta}.
\]
Indeed \((B+1)p<9A^3<2^A\le\delta t\), where \(9\cdot17^3<2^{17}\) and the exponential outgrows the cubic at each integer step. Thus the sign is positive exactly on integers \(q\le\lfloor B/\delta\rfloor\). The conservative second-base condition \(\alpha L_p L_q^2>A\) implies \(q<2x\), since at \(q=2x\),
\[
 (1-1/x)L_{2x}^2=\frac{4x(x-1)}{4x(x-1)+1}<1
\]
and \(L_q\) is decreasing.


**Exact second-base quadratic.** At \(A\ge28\), the conservative second-base condition also becomes purely integral. First exclude \(\delta q\ge2(B+1)\), since \(q<2x\). In the remaining range \(q<2A^2+2\) and \(p q^2<3A(2A^2+2)^2<2^A=t\) (comparison at 28 and a less-than-two growth ratio). Clearing its positive denominator gives
\[
 \alpha L_pL_q^2>A
 \quad\Longleftrightarrow\quad
 t[B(2q-1)-\delta q^2]+p q^2>0
 \quad\Longleftrightarrow\quad
 B(2q-1)\ge\delta q^2.
\]
The tie is kept because \(p q^2>0\). The standalone supports checker verifies this exact criterion against the direct inequality at every retained second prime and the first excluded one.

**Upper negative last floor.** Suppose in addition either \(\delta\ge2,\ A\ge34\), or \(\delta\ge1,\ A\ge37\). On any integer \(q\) with \(\alpha L_pL_q^2>A\) on the negative mixed side, put \(D=\delta q-B\ge1,\ N=B(q-1)\). The exact last-base crossing satisfies
\[
 \frac ND<\frac{N t}{Dt-pq}<\frac{N+1}D .
\]
Consequently every possible integer last base has \(r\le\lfloor N/D\rfloor\); the exact real crossing is nonintegral. This is an integer candidate bound, not a claim that an allowed prime occurs or that the exponent equation is satisfied.

To prove the interval it suffices to check \((N+1)pq/(D)<t\). The function
\[
 f(q)=\frac{p[Bq^2+(1-B)q]}{\delta q-B}
\]
is convex for \(q>B/\delta\): long division gives an affine function plus a positive multiple of \(1/(\delta q-B)\), since the numerator at \(B/\delta>1\) is positive. The allowed integers lie in the real interval from \(q_1=\lfloor B/\delta\rfloor+1\) to \(q_2=2(B+1)/\delta\). At \(q_1\) use \(D\ge1\), \(q_1\le B/\delta+1\), and \(\delta<B/A\) to get
\[
 f(q_1)\le \frac{pB^3}{\delta^2}(1+1/A)(1+1/A^3).
\]
For \(k=2\) or \(k=1\) in the respective cases, the maximum of \(p(p-1)^3/(p-A)^2\) over \(A+k\le p\le3A\) occurs at \(A+k\). Its logarithmic derivative has the sign of \(2p^2+(1-4A)p+A\), which is increasing there, so the maximum is at an endpoint. The \(3A\) endpoint is below \((81/4)A^2\), while the \(A+k\) endpoint exceeds \(A^4/k^2>(81/4)A^2\) in the stated range. Accordingly
\[
 f(q_1)\le \frac{A^3(A+k)(A+k-1)^3}{k^2}(1+1/A)(1+1/A^3)<2^A.
\]
The last checks are integer comparisons at \((A,k)=(34,2),(37,1)\); the left-side numerator after simplifying is of total degree 8 divided by \(A\), and the growth ratio is less than \((35/34)^8<2\). At \(q_2\), the denominator \(\delta q_2-B=B+2\) gives \(f(q_2)\le p q_2^2\le 3A[2A(A+k-1)/k+2/k]^2<2^A\), checked at the same starting points and decreasing relative to \(2^A\). The endpoint comparison proves the claim.

At \(a=34\) all actual upper supports have \(A=35\), \(p\ge37\), so both floors apply. In particular at \(p=37\), the mixed crossing is strictly between 630 and \(630+1/2\), and at \(q=631\) the last-base integer cap is 396,900. The [standalone partition checker](verify_v2_thirtyfour_supports.js) asserts these symbolic bounds and the whole upper support classification without testing any unknown exponents.
