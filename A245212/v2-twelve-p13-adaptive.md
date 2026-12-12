# Dyadic exponent twelve: adaptive resonant reduction at \(p=13\)

**Theorem.** If \(4096\cdot13^bq^cr^d\) belongs to [OEIS A245212](https://oeis.org/A245212) with distinct odd primes \(13<q<r\) and positive exponents, then \(b\le157\), and its \((b,q)\) support lies in an explicitly generated remaining list of 39,755 rows. This is a reduction, not a completed exclusion of \(p=13\).

The [linear-log resonant bound](resonant-linear-bound.md) gives \(13^b<2^{2275}\). Exact powering yields \(13^{614}<2^{2275}<13^{615}\), hence \(1\le b\le614\). With \(B=b+1\) we have \(B\le615<2^{12}\); the [resonance lemma](resonant-p-a.md) gives \(D_0=4\) and \(q\le216B\). Write \(H_0,\sigma_0,U_0\) for the exact cofactor data of \(4096\cdot13^b\). Put \(P=H_0,\ S=\sigma_0,\ M=2U_0,\ \Delta=M-P>0\). The tighter penultimate-prime requirement
\[
  (4P+S)q^2>4M(q-1)^2
\]
gives an integer cap on \(q\) by binary search.

## Row-wise and support-wise exclusion

Use the same exact exponent envelope as in the [dyadic exponent ten adaptive proof](v2-ten-p11-adaptive.md). For clarity, its application here is as follows. Set \(M_1=H_0+\sigma_0\). In the sign-positive branch \(q<M/\Delta\), bound \(C=c+1\) by \(Pq/((q-1)(M-\Delta q))\), whose maximum lies at the smallest admitted prime (here 17) or the greatest admitted prime below \(M/\Delta\). If its integral upper bound is \(F\), then \(D=d+1\le F+1+\lceil\log_{17}(2M_1(F+2))\rceil\). For the negative branch use \(R=1+\lfloor 2Pq/(\Delta q-M)\rfloor\) and \(CD<4Sq/(\Delta q-M)\) in the corresponding bounded and late cases. Each right side is decreasing for \(q>M/\Delta\), so use the least admissible prime above \(M/\Delta\). For the \(r\le R\) case, the [uniform last-two exponent bound](uniform-last-two.md) with base 17 gives \(k\), bounding \(\min(c,d)\) strictly. The two mutual divisibilities give the same explicit \(c_{\max},d_{\max}\) as in the dyadic exponent ten proof with base 17, hence \(CD\le k(1+\max(c_{\max},d_{\max}))\). There is no lost exceptional prime: \(r\mid2U_0\) implies \(r\mid B\), and \(H_0/\sigma_0>(12/L_{13})B>r\), making both residual linear coefficients positive. For a single prescribed \(q\), the same bounds use only that \(q\), and the base in the logarithmic bound is \(q\) itself.

Take the bit lengths \(Q,L,T\) of the upper bounds on \(q,B,CD\), respectively. Use the same frozen-gap and telescoping procedures as in the [previous adaptive proof](v2-ten-p11-adaptive.md), with the numerical substitutions
\[
 G=98305<2^{17},\quad J=8191<2^{13},\quad w=p-1<2^4,\quad p<2^4,\quad p^2<2^8
\]
in place of the values there. These bounds give
\[
\begin{aligned}
 y_0&=4+\max(T+25+L,21+Q),\\
 \rho_1&=\max(T+26+L+y_0,22+y_0),\\
 \rho_2&=\max(T+25+L+2Q,21+2Q),\\
 z_1&=\max(28+L+2Q+T,2(24+2Q),\rho_2+1),\\
 y_1&=4+\max(25+L+2\rho_2+T,21+Q+2\rho_2,26+L+T+z_1,22+Q+z_1).
\end{aligned}
\]
Indeed \(Y\le2^{y_0}\) uses the single \(p\)-frozen gap and \(Y>2^{y_0}\) the double lower-frozen gap. If the requisite \(X\)-tail margins are satisfied, the frozen gap, a nonzero multiple of \(13\), gives \(g>8\) and \(r<2^{\rho_1}\) or \(r<2^{\rho_2}\). In the two regions \(Y\le2^{y_0}\), \(2^{y_0}<Y\le2^{y_1}\), use \((y,\rho)=(y_0,\rho_1)\), \((y_1,\rho_2)\) respectively. Split at \(z=3+\max(T+26+L+y,22+\rho+y)\): freeze just \(p\) if \(Z\le2^z\), or \(p,r\) otherwise. For \(Y>2^{y_1}\), split at \(Z=2^{z_1}\) and freeze \(p,q\) or all three accordingly. The checker uses three spare bits for each \(p\)-error; with these thresholds every error sum is below 1, against the nonzero integers of the [resonant freeze proof](resonant-linear-bound.md).

The [adaptive checker](verify_v2_twelve_p13_adaptive.js) asserts 459 of the 614 first-exponent rows entirely excluded at the row stage; the 155 remaining rows there are \(1,\ldots,152\), \(155\), \(157\), and \(169\). Applying support-wise freezes to those leaves exactly 39,755 \((b,q)\) supports, after another 16,499 support exclusions. The largest first exponent with a remaining support is \(157\); in particular the entire \(b=169\) row is excluded at the support stage. Runtime in Node.js: 0.896 seconds. No \(c,d\) or \(r\) are enumerated in this adaptive reduction.
