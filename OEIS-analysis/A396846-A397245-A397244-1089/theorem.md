# Three related factorial-normalized OEIS limits

Let \(a_n=\mathrm{A396846}(n)\), \(f_n=\mathrm{A397245}(n)\), and \(g_n=\mathrm{A397244}(n)\). The three canonical entries report numerical evidence for finite, nonzero normalized limits. They in fact have a common constant \(C\in(0,\infty)\), with
\[
\begin{aligned}
 \frac{a_n}{4^n n!(n+1)!}&=C\left(1-\frac{11}{4n}+\frac{101}{32n^2}+O(n^{-3})\right),\\
 \frac{f_n}{4^n(n!)^2}&=C\left(1-\frac{7}{4n}+\frac{21}{32n^2}+O(n^{-3})\right),\\
 \frac{g_n}{4^n(n!)^2}&=C\left(1-\frac{9}{4n}+\frac{53}{32n^2}+O(n^{-3})\right).
\end{aligned}
\]
The underlying formal definitions and numerical observations are due to Hanna; the numerical constant reported in [A397244](https://oeis.org/A397244) is credited there to Kotesovec. Existing work on the [integral recurrence and logarithmic derivative](https://www.trureturing.org/research/oeis-a396846-logarithmic-quarter-normalization-mod-eight/) is credited; this note proves the convergence and corrections, not a congruence. Targeted searches did not locate an earlier convergence proof. That is not an exhaustive priority claim.

The [A396846 definition](https://oeis.org/A396846) and the defining series and examples of [A397245](https://oeis.org/A397245) give \(f_n=4na_n/(4n^2-1)\) for \(n\ge2\). In A397245, the standalone formula numbered (5), read literally, gives \(10\) at \(n=2\) instead of the listed \(8\). The proof uses the defining series, not that line.

## 1. A396846 and the exponential companion

Put \(a_1=f_1=f_0=1\). Formal differentiation of \(\log F(x)=\sum_{n\ge1}a_n x^n/n\), where \(F(x)=\sum_{n\ge0}f_n x^n\), gives for \(n\ge2\)
\[
 s_n=\sum_{i=1}^{n-1}a_i f_{n-i},\qquad
 a_n=(4n^2-1)s_n,\qquad f_n=4n s_n.
\]
This gives positivity and integrality, \(f_j\le a_j\) for \(j\ge1\), and
\(a_n\ge(4n^2-1)a_{n-1}\).
Induction gives \(a_n\le16^{n-1}(n!)^2\): for \(n\ge3\) the normalized sum required by this induction is
\[
 \sum_{i=1}^{n-1}\binom{n}{i}^{-2}
 \le \frac2{n^2}+\frac{n-3}{\binom n2^2}\le\frac4{n^2},
\]
and \(n=1,2\) are immediate.

For \(3\le i\le n/2\), the lower successive ratio and the upper bound imply
\[
 \frac{a_i a_{n-i}}{a_{n-1}}\le 2 T_i,\qquad
 T_i=\frac{4^{i-1}i^2}{\binom{n-1}{i-1}^2}.
\]
Here the multiplier 2 bounds the inverse of any subproduct of
\(\prod_{j\ge1}(1-1/(4j^2))=2/\pi\).
The consecutive ratios of \(T_i\) are \(4(i+1)^2/(n-i)^2\). Up through \(\lfloor n/4\rfloor\) they are at most \(4/9\), so that sum is \(O(T_3)=O(n^{-4})\). From there to \(\lfloor n/2\rfloor\) the sequence is log-convex. Its first endpoint is exponentially small from the ratio bound. The last one is exponentially small since its binomial coefficient is at least \(2^{n-2}/n\). Both halves, using \(f_j\le a_j\), therefore give
\[
 \sum_{i=3}^{n-3}\frac{a_i f_{n-i}}{a_{n-1}}=O(n^{-4}).
\]
Let \(R_n=a_n/a_{n-1}\) and \(t_j=4j/(4j^2-1)\). The four endpoint terms are
\[
 R_n=(4n^2-1)\left(1+t_{n-1}
 +\frac{8+15t_{n-2}}{R_{n-1}}+O(n^{-4})\right).
\]
First use the lower bound on \(R_{n-1}\) to get \(R_n=4n^2(1+1/n+O(n^{-2}))\). Substituting this estimate back gives the bracket
\(1+1/n+3/n^2+7/n^3+O(n^{-4})\).
For \(c_n=a_n/(4^n n!(n+1)!)\), the normalized ratio is consequently
\[
 c_n/c_{n-1}=1+11/(4n^2)+4/n^3+O(n^{-4}).
\]
The logarithms of these positive ratios are absolutely summable, so \(c_n\to C\) with \(0<C<\infty\). Summing the logarithms over indices above \(n\), with
\(\sum_{j>n}j^{-2}=1/n-1/(2n^2)+O(n^{-3})\) and
\(\sum_{j>n}j^{-3}=1/(2n^2)+O(n^{-3})\),
gives \(\log(C/c_n)=11/(4n)+5/(8n^2)+O(n^{-3})\).
Exponentiating proves the first expansion. The second follows from multiplying by the exact factor \(4n(n+1)/(4n^2-1)\).

## 2. The compositional companion A397244

The canonical series satisfy \(G(y)=F(y/G(y)^2)\), where \(G(y)=\sum_{n\ge0}g_n y^n\). Formal Lagrange inversion gives
\[
 g_n=\frac{[x^n]F(x)^{1-2n}}{1-2n}
     =\sum_{j=1}^n (-1)^{j-1}
       \frac{\binom{2n+j-2}{j}}{2n-1}\,[x^n](F(x)-1)^j.
\]
The first term is \(f_n\). We justify uniformly that terms with \(j\ge4\) contribute only \(O(f_n n^{-3})\); in particular the growing negative exponent in Lagrange inversion does not invalidate taking a few terms.

By part 1 there are constants \(l,L>0\) such that \(l\,4^m(m!)^2\le f_m\le L\,4^m(m!)^2\) for \(m\ge1\). Put \(W_s=((s+1)!)^2\) for \(s\ge0\). The convolution \(W*W\) is at most \(3W\) termwise: the two extreme products contribute \(2W_s\) if \(s\ge1\), and each interior ratio is at most \(4/(s+1)^2\) by factorial log-convexity. The total interior allowance is less than 1; \(s=0\) also satisfies the bound. Iteration yields
\[
 ([x^n](F-1)^j)/f_n\le
 \frac{L(3L)^{j-1}}l
 \left(\frac{(n-j+1)!}{n!}\right)^2 .
\]
For \(j\le n\) the binomial prefactor above is at most \((3n)^{j-1}/j!\). Also the largest \(j-1\) integers from 1 to \(n\) have geometric mean at least \((n!)^{1/n}\ge n/e\), the latter by integrating \(\log x\). Each absolute contribution divided by \(f_n\) is therefore bounded by
\((L/l)(9Le^2/n)^{j-1}/j!\), proving the desired tail bound.

The binary coefficient of \(F-1\) is \(2f_{m-1}+O(f_{m-1}/m^2)\): the endpoint terms use \(f_1=1\), and the remaining inverse squared binomial sum is \(O(m^{-4})\) by using \(i=2,m-2\) and the bound \(\binom m3^{-2}\) elsewhere. The triple coefficient is \(3f_{n-2}+O(f_{n-2}/n^2)\). To check it, convolve the binary estimate with \(f_k\) for \(1\le k\le n-2\). The endpoint \(k=1\) contributes \(2f_{n-2}+O(f_{n-2}/n^2)\) and \(k=n-2\) contributes exactly \(f_{n-2}\); all middle terms are \(O(f_{n-2}/n^2)\) in total by the interior binary bound at \(n-1\).

The Lagrange coefficients at \(j=2,3\) are \(-n\) and \(n(2n+1)/3\). Part 1 gives \(f_{n-1}/f_n=(4n^2)^{-1}(1+O(n^{-2}))\), and \(f_{n-2}/f_n=(16n^4)^{-1}(1+O(n^{-1}))\). Thus
\[
 g_n/f_n=1-\frac1{2n}+\frac1{8n^2}+O(n^{-3}).
\]
Multiplication by the second expansion proves the third and the equality of all three limits.

## Verification

Run python3 verify.py for exact integer recurrence checks through \(n=1000\), the three canonical prefixes, independent formal exponentiation through degree 16, and the compositional coefficient checks. The printed numerical values only illustrate convergence; the argument above establishes the limits. Nothing has been submitted to OEIS or other sites.
