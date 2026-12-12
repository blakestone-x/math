# Complete exclusion with a low exponent on either odd prime

For Krizek's [second divisor identity](https://oeis.org/A245212), write a candidate as \(2^a p^b q^c\), \(p<q\) distinct odd primes, \(b,c\ge1\). **Theorem.** No such integer satisfies the identity if \(b\le4\) or \(c\le5\). This concerns all bases and all other exponents in these subfamilies, not only the earlier \((b+1)(c+1)\le256\) range. It is not an exhaustive classification of the full two-odd-prime class.

We use the [absolute cutoff and effective reduction](single-exponent-finiteness.md) and its [separate tightening](cutoff-2800.md). Recall \(A=a+1,\ B=b+1,\ C=c+1,\ t=2^A,\ r=p-1,\ G=at+1,\ J=t-1\), and \(F_p=H(p^b)/p^b,\ G_p=\sigma(p^b)/p^b\), with corresponding \(q\) definitions. We need only the previously proved bounds and inequalities
\[
 2\le A<2800,\quad A/2\le p\le2A+1,\quad q>A,\quad
 c\le35B,\quad B\le32C^2 A,
 \quad p^b\le3(C+3)A t q^c,\quad q^c\le\tfrac32(B+1)t p^b q .
 \tag{1}
\]
When \(c=1\), the sharper \(p-1<3A/2+1/3\) also holds. See the cited proof for the divisibility behind the last two inequalities. The earlier fixed-pattern theorem in [prime-rays](prime-rays.md) covers every ordered exponent pair with \(BC\le256\); no larger \(BC\) restriction is used in this note.

## 1. Cutting the other exponent and the dyadic exponent when \(c\le5\)

The principal equation is \(ABC-aF_pF_q-G_pG_q=W/t\), with \(0<W\le9BC/4\). First put \(\ell=\lfloor\log_2 p\rfloor\). If \(p^b<2tAC\), then \(b\ell\le A+1+\log_2 A+\log_2 C\). Otherwise the [full gap bound](single-exponent-finiteness.md) gives \(q\le25tA^3BC\), hence by (1)
\[
 b\ell\le C A+(3c+1)\log_2 A+c\log_2 B+
          \log_2(3(C+3))+c\log_2(25C)
 \le6A+347 .
\]
Here \(C\le6,\ A<2^{12},\ B\le32 C^2 A<2^{22}\) justify the last bound, and the first case also obeys it. Thus
\[
 b\le \left\lfloor\frac{6A+347}{\ell}\right\rfloor \le1800, \tag{2}
\]
using \(p\ge\max(3,\lceil A/2\rceil)\). The last finite inequality can be checked at all \(2\le A\le2799\) using integer binary lengths.

**High-power exclusion.** Set \(R=64(c+1)\). A solution cannot satisfy both \(A\ge R\) and \(p^b\ge2^R\). To prove it, put \(X=p^b,\ F_0=p(rB-1),\ S_0=pr\), and use the exact scaled smaller-base quantities
\[
 U_0=(a+1/t)(F_0+1/X),\qquad V_0=(1-1/t)(S_0-r/X).
\]
The positive exact gap and first tail coefficient are \(g=ABC r^2-CU_0-V_0,\ N=cU_0+V_0\), so \(q<N/g+1\). Freeze both \(1/t\) and \(1/X\) in the gap, obtaining the integer \(g_0=ABC r^2-CaF_0-S_0\). The correction \(g-g_0\) is negative: \(C F_0>S_0\), \(Ca>r\) (use the sharper bound for \(c=1\) and \(A\ge R\); otherwise \(r\le2A\)), and the mixed correction has the same sign. Its modulus is at most \(2^{40-R}<1/2\), using \(F_0<2^{36}\), \(C\le6\). Thus \(g_0\ge1,\ g>1/2\). Also
\[
 N\le caF_0+S_0+1<2^{50} ,
\]
using \(a\le2798,\ p\le5599,\ r\le5598,\ B\le1801\), so \(q<2^{52}\).

Freeze \(p^{-b}\) in the principal equation, retaining \(q\) exact:
\[
 K'=ABC-aF_p^\infty F_q-G_p^\infty G_q
 =W/t+p^{-b}\big(aF_q/r^2-G_q/r\big).
\]
After multiplying by \(r^2q^c\), the two contributions are bounded by \(2^{42+52c-R}\) and \(2^{16+52c-R}\), respectively (use \(W\le9BC/4,\ r\le2A,\ F_q\le3C/2,\ G_q\le3/2\)). Their sum is less than 1, so \(K'=0\). Reduction of \(r^2q^c K'\) modulo \(p\) forces \(p\mid ABC\). By (1) and the bound on \(q\),
\[
 b\log_2 p\le A+52c+\log_2(3(C+3)A)<2A.
\]
Since \(A\ge R\ge128,\ p\ge A/2\), this gives \(B<p\), and \(C<p\) is immediate. Also \(b\ge2\), so \(A<2p\) by [the ratio bound in the earlier proof](single-exponent-finiteness.md). Thus \(A=p\). Substitution \(a=p-1\) into \(K'=0\) gives \((p-1)B(F_q-C)=F_q-G_q=q(F_q-C)\), impossible since \(F_q>C\) and \(q\) is prime. This proves the high-power exclusion.

It follows that in the range \(A\ge R\) we need only try \(p^b<2^R\), in particular \(b\le\lfloor(R-1)/\ell\rfloor\). Also the dyadic exponent obeys
\[
 A<(c+1)R+28c+16. \tag{3}
\]
For \(A<R+16\) this is immediate. Otherwise \(X<2^R\), and \(t\ge(9/2)BCX\) since \((9/2)BC<2^{16}\). The positive principal \(q=\infty\) gap has denominator dividing \(X\); subtracting \(W/t\) leaves at least \(1/(2X)\), giving \(q\le4 X ABC<2^{R+28}\) by the geometric-tail bounds. The positive principal residual \(W/t\) has denominator dividing \(Xq^c\), so \(t\le W X q^c<2^{(c+1)R+28c+16}\). This proves (3), with all tests independent of the size of the larger prime.

## 2. Cutting the remaining \(b\le4\) cases

The preceding case already handles \(c\le5\). For \(b\le4,\ c\ge6\), use \(c\le35B\) from (1). We must have \(A<192\). Indeed for \(A\ge192\), the ray bound for \(q^c\) in (1) gives
\[
 c\le b+1+\frac{A+1+\log_2(B+1)}{\log_2 q}<A-1,
\]
so \(B,C\le A\). The proof of [the asymmetric exponent bound](single-exponent-finiteness.md#bounding-the-exponent-of-the-larger-prime-at-fixed-b) from that point needs only \(t\ge144p^{3b}A^5B^3\) and \(3(B+1)/(2q)<1/2\) to force \(c\le b+1\). The logarithm of the former right side is \(<39+17\log_2 A<A\) here (at 192 use \(\log_2 192<8\), then differentiate), and the latter follows from \(q>A\ge192\). This would give \(c\le5\), contradiction.

## 3. Exact replay and its independent controls

The [Node.js verifier](verify_low_exponents.js) runs exactly the two resulting domains, without overlap in the two branches. Positivity and the two bounds on \(p\) give \(2\le A\le2p\), \(p\le2A+1\); the sharper \(c=1\) bound is tested with the integer comparison \(6(p-1)<9A+2\). All compared prime bases are exact odd primes by trial generation up to 5,599; the last base is tested as an odd integer **strictly greater than \(p\)**, so it need not be proved prime to establish the negative result.

The parity filter uses \(t\mid H(p^bq^c)-\sigma(p^bq^c)\): \(\sigma(m)\) for odd \(m\) is odd exactly when both exponents are even, while \(H(p^b)\equiv\sum_{j=1}^{b+1}j\bmod2\) is odd exactly when \(b\equiv0,1\bmod4\). Thus these two conditions on \(b,c\) must agree. The optional unit-residue filters at \(\ell=3,5,7,11\) apply only when \(\ell<p<q\): they retain an entry if at least one unit \(q\bmod\ell\) satisfies the normalized equation. The table period \(\ell(\ell-1)\) is valid in \(a\) and \(b\): for \(a\) use the order of 2, and for \(b\) the recursive normalized sums \(F_{b+1}=b+2+p^{-1}F_b,\ G_{b+1}=1+p^{-1}G_b\); each stored recurrence is explicitly checked to return to its initial state after that period. The recurrence coefficients also return because the period is a multiple of \(\ell\).

For each retained tuple the verifier recovers the sole possible \(q\) by the exact gap ceiling, requiring exact divisibility in the linear case \(c=1\). It uses \(q\mid (a t+1)H(p^b)+(t-1)\sigma(p^b)\), and the analogous residue equation modulo \(p\), **before** forming \(q^c\). Every surviving equality is tested with BigInt. The program has positive controls for dyadic equalities and exact synthetic last-base recovery at the odd prime \(q=101>3\), then checks the coverage counters. Its synthetic controls are tests of the last-base arithmetic, not purported two-odd-prime solutions.

| Scope | After parity | After unit filters | Odd candidates \(q>p\) | After mod \(q\) | Final exact tests |
|---|---:|---:|---:|---:|---:|
| \(c=1\) |188876|64595|0|0|0|
| \(c=2\) |935856|212763|45261|180|2|
| \(c=3\) |5154654|948704|226961|478|6|
| \(c=4\) |5927805|1589444|404131|515|11|
| \(c=5\) |12631531|3512919|935645|734|14|
| \(b=1,c\ge6\) |178728|178728|55127|490|13|
| \(b=2,c\ge6\) |270800|270800|86623|376|6|
| \(b=3,c\ge6\) |731160|731160|226756|992|57|
| \(b=4,c\ge6\) |460360|460360|141957|720|11|
| Total |26479770|7969473|2122461|4485|120|

There were zero integer equalities in these domains, even before a primality check on the last base. This proves the stated subfamily theorem. No conjecture about the remaining \(b\ge5,\ c\ge6\) classes is inferred.

The recorded exact replay (including the positive controls and coverage assertions) took about 11.3 seconds with Node.js in the test workspace. Timing is not part of the certificate.
