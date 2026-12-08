# Uniform thin-prefix reduction for a negative mixed limit

**Theorem.** Put \(A=a+1\ge2\), \(t=2^A\), \(G=(A-1)t+1\), \(J=t-1\), \(\alpha=G/t,\beta=J/t\). Let \(p<q\) be fixed odd primes with \(\gamma_\infty:=\alpha L_p L_q<A\). Then one can generate finite explicit cutoffs \(b_*,c_*\) such that
\[
 H(2^ap^bq^cr^d)+\sigma(2^ap^bq^cr^d)=2U(2^ap^bq^cr^d),\quad
 q<r\text{ prime},\quad b,c,d\ge1
\]
implies \(b<b_*\) or \(c<c_*\). The cutoffs do not enumerate the third prime. The theorem supplies a finite alternative to scanning every fully fixed prime support at a near-negative mixed limit. In fact the sign hypothesis implies \(p>A\), because \(\alpha L_p-A=(A-p+p/t)/(p-1)\) is positive for \(p\le A\). The [specific \((17,257)\) row](v2-fifteen-q257.md) uses sharper numerical constants than the general formulas here.

## Uniform exponent bounds

Let \(R=\lceil A/(A-\gamma_\infty)\rceil\). The ordered vertex bound gives \(r<R\); if there is no admissible \(r\), there is nothing to prove. Put
\[
 K=2+\big\lceil\max(A,\gamma_\infty L_{q+1})\big\rceil,\quad
 U_0=3K t R^3 .
\]
In any admissible support \(C_\infty:=\alpha L_p L_q L_r>A\), its rational denominator is below \(tR^3\), and \(C_\infty<K\). If all exponent factors \(E_s=e_s+1\) exceeded \(U_0\), the difference between \(C_\infty\) and the product of the exact \(h\)-factors would be bounded by \(K\sum_s 1/E_s<1/(tR^3)\), impossible. Thus one exponent factor \(E_0\le U_0\), on some base \(u\); call the other bases \(v,s\).

Set
\[
 D_2=tR^4 U_0,\quad Q_0=4K D_2,\quad D_3=tU_0 Q_0 R^2,\qquad
 U_1=8K\max(D_2,D_3)+8R.
\]
The mixed top after fixing \(u^{e_0}\) is \(T=\alpha h_u(e_0)L_vL_s\). If \(u^{e_0}\ge Q_0\), its lower-tail frozen form has odd numerator \(Guvs((u-1)E_0-1)\) and denominator less than \(D_2\). Hence it cannot equal \(A\), its gap from \(A\) is greater than \(1/D_2\), and its discrepancy from \(T\) is less than \(K/u^{e_0}\le1/(4D_2)\). If \(u^{e_0}<Q_0\), the exact denominator of \(T\) is below \(D_3\). Thus whenever \(T\ne A\), \(|T-A|>1/(2\max(D_2,D_3))\). The two remaining exact factors change the mixed top by at most
\[
 K(E_v^{-1}+E_s^{-1})+4/(E_v E_s),
\]
which is smaller than that gap if \(E_v,E_s>U_1\).

If \(T=A\), write \(x=(1-v^{-E_v})/((v-1)E_v)\), \(y=(1-s^{-E_s})/((s-1)E_s)\). The normalized equality implies \(A(x+y-xy)\le4/(E_v E_s)\), whereas \(x+y-xy\ge x>1/(2(v-1)E_v)\). Hence \(E_s<8R/A\le U_1\). In all cases a second exponent factor \(E_1\) is bounded by \(U_1\).

For the remaining prime \(s'\), take \(m\) to be the cofactor with both fixed exponents. The local geometric formula gives
\[
 {s'}^{e'}\mid(s'-1)\sigma(m)-H(m).
\]
If the bracket vanished in a solution, \(2U(m)=s'\sigma(m)\), so \(s'\mid A E_0E_1\). Since \(s'>A\), one of \(E_0,E_1\) is a multiple of \(s'\). But the corresponding local \(H/\sigma\) is at least \(E_i/L_u\), and the dyadic ratio \(G/J\) is strictly greater than \(L_u\) (even at \(a=1\)), so \(H(m)/\sigma(m)>E_i\ge s'\), contradicting \(H(m)/\sigma(m)=s'-1\). Thus the bracket is nonzero. Its magnitude is at most \(R(G+J)E_0E_1R^{E_0+E_1}\): each of the two local factors is at most \(2E_i u^{E_i-1}\), using the geometric sum bound, and \(4<R^2\). For example a uniform integer cap on all three exponent factors is
\[
 U=\ell(G+J)+\ell(U_0)+\ell(U_1)+(U_0+U_1+1)\ell(R)+2,
\]
where \(\ell\) is binary bit length. This cap needs no construction of the exponentially large power on the right of the divisor inequality.

## Uniform lower-power freeze

Let
\[
 Z_0=8(G+J)R^5 U^2,\qquad X_0=8(G+J)R^3U^2 Z_0 .
\]
Use \(B=b+1,\ C=c+1,\ X=p^b,\ Y=q^c,\ Z=r^d\), and \(w=p-1,\ z=q-1\). If \(X,Y\ge X_0\) and \(Z\ge Z_0\), freeze all three tails. Each \(H\) numerator is bounded by \(G R^4 U^2\) by telescoping the two normalized factors other than the one whose inverse-power error is being considered. Each sigma numerator is bounded by \(J R^5\), using three linear denominator factors and two first powers. Thus all three errors are at most \(1/8\), contradicting oddness of the completely frozen integer.

If \(Z<Z_0\), retain \(r\) and freeze the lower two. Here \(H(r^d),\sigma(r^d)\le2U Z_0\), so each telescoping numerator is bounded by \(2(G+J)R^3U^2 Z_0\) and each error is at most \(1/4\). If 
\[
 B\ge \lceil Jz/G\rceil+2,\qquad C\ge\lceil Jw/G\rceil+2,
\]
the two single-tail correction coefficients are positive: for example \(G P_q H(r^d)>Jwzq\,\sigma(r^d)\) from \(P_q=q(zC-1)\) and the stated \(C\) bound. The mixed coefficient is positive too. The doubly frozen integer is therefore negative at a solution, not zero. This contradicts its distance below 1 from the exact identity.

Thus we may take
\[
 b_*=\max\bigl(\lceil\log_p X_0\rceil,\,\lceil Jz/G\rceil+1\bigr),\qquad
 c_*=\max\bigl(\lceil\log_q X_0\rceil,\,\lceil Jw/G\rceil+1\bigr).
\]
The logarithmic ceilings here are exact comparisons with integer powers. These explicitly generate the complementary thin prefixes. The consequence \(p>A\) of the negative-limit hypothesis is used in the prime-ray nonvanishing step. \(\square\)
