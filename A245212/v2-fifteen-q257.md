# Dyadic exponent fifteen: the fixed-pair negative-limit row \((17,257)\)

**Theorem.** No \(32768\cdot17^b257^c r^d\) with prime \(r>257\), \(b\ge200,\ c\ge100,\ d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). Thus the row \((17,257)\) is covered by fixing \(b<200\) or \(c<100\), rather than enumerating roughly seven thousand last primes. It is a different split from the positive-limit [near pairs](v2-fifteen-near.md).

Let \(p=17,\ q=257,\ A=16,\ t=65536,\ G=983041,\ J=65535\), with the usual notation \(B=b+1,\ C=c+1,\ D=d+1\), \(X=p^b,\ Y=q^c,\ Z=r^d\). By the ordered vertex sign, \(C_\infty:=\alpha L_pL_qL_r>A\). Here \(\gamma_\infty:=\alpha L_pL_q<A\), so \(r<A/(A-\gamma_\infty)<70218<2^{17}\), an exact rational inequality. Also \(C_\infty<17\), since \(r>257\) and the product upper bound at \(r=259\) is already below 17.

## Uniform exponent caps without scanning \(r\)

The denominator of \(C_\infty\) before reduction, \(t(p-1)(q-1)(r-1)\), is below \(2^{45}\). Thus \(C_\infty-A>2^{-45}\). The normalized product of the three exact \(h\)-factors differs downward from \(C_\infty\) by at most
\[
 C_\infty\bigl(B^{-1}+C^{-1}+D^{-1}\bigr).
\]
If all three exponent factors were at least \(2^{52}\), this error would be at most \(51\cdot 2^{-52}<2^{-45}\), contradicting the fact that the \(h\)-product alone is strictly below the target. Hence choose one factor \(E_0=e_0+1<2^{52}\), on whichever of the three prime bases \(u\) attains it, and denote the remaining bases by \(v,s\).

Put \(T=\alpha h_u(e_0)L_vL_s<17\). If \(u^{e_0}\ge2^{140}\), freeze the tail for \(u\) in this mixed limit only. The frozen limit \(T_*\) has odd numerator \(Guvs((u-1)E_0-1)\) and denominator \(t(u-1)^2(v-1)(s-1)E_0<2^{136}\), so \(T_*\ne A\) and \(|T_*-A|>2^{-136}\). The difference \(|T-T_*|<2^{-140}\) by the local geometric formula. If instead \(u^{e_0}<2^{140}\), then \(E_0<2^6\) since \(u\ge17>2^4\); the exact denominator \(t E_0 u^{e_0}(v-1)(s-1)\) is below \(2^{196}\). Thus in either case if \(T\ne A\), then \(|T-A|>2^{-200}\). The actual target differs from \(T\) by at most
\[
 17(E_v^{-1}+E_s^{-1})+4/(E_v E_s).
\]
When both remaining factors exceed \(2^{208}\) this is below \(2^{-200}\), impossible.

If \(T=A\) exactly, write \(x=(1-v^{-E_v})/((v-1)E_v)\), \(y=(1-s^{-E_s})/((s-1)E_s)\). The exact identity gives \(A(x+y-xy)\le4/(E_v E_s)\). Since \(x+y-xy\ge x>1/(2(v-1)E_v)\), this gives \(E_s<8(v-1)/A<2^{16}\). Thus in every case a second exponent factor can be taken at most \(2^{208}\).

For the third base \(s'\) with cofactor \(m\) made up of the dyadic and the two fixed odd factors, the local formula implies
\[
 {s'}^{e'}\mid (s'-1)\sigma(m)-H(m).
\]
The right side cannot vanish in a solution. If it did, then \(H(m)=(s'-1)\sigma(m)\), and substituting the local normalized equation would give \(2U(m)=s'\sigma(m)\). Since \(s'\nmid2m\) and \(s'\nmid16\), we obtain \(s'\mid E_0E_1\). But the ratio \(H(m)/\sigma(m)\) exceeds \(E_i\ge s'\) when \(s'\mid E_i\), using \(G/J>15\), \(H(u^e)/\sigma(u^e)\ge(e+1)/L_u\), and the other local ratio \(\ge1\). This contradicts the asserted value \(s'-1\). Now \(\log_2(H(m)+\sigma(m))<2^{214}\), since the two fixed exponent factors are below \(2^{52}\) and at most \(2^{208}\), and all bases are below \(2^{17}\). The divisor bound gives \(E_{s'}<2^{215}\). In particular \(B,C,D<2^{215}\) uniformly over all \(257<r<70218\).

## Tail comparison at the two large lower exponents

Suppose \(b\ge200,\ c\ge100\), so \(X>2^{800},Y>2^{800}\). Use the same [retained-tail sign](v2-fourteen-near.md) as in the positive near rows: with \(P_p=p((p-1)B-1), P_q=q((q-1)C-1)\), the correction coefficients to the doubly frozen identity with \(r\) retained are positive because \(G/J>15\), \(B\ge201\), \(C\ge101\). Thus this doubly frozen integer is nonzero at a solution. The completely frozen integer is odd too.

If \(Z\ge2^{480}\), freeze all three tails. The \(p\)-error numerator is at most \(2^{501}+2^{71}\), the \(q\)-numerator at most \(2^{493}+2^{67}\), the \(r\)-numerator at most \(2^{476}+2^{59}\). These follow by telescoping, using \(p^2<2^9,\ q^2<2^{17},r^2<2^{34},G<2^{20}, B,C,D<2^{215}\). Each is divided by its respective power, and the sum is below 1, contradicting oddness. If \(Z<2^{480}\), retain \(r\) and freeze \(p,q\) only. Then \(d<60,\ D\le60\) as \(r>2^8\), so \(H(r^d)\le2D Z<2^{487}\). The two error numerators are below \(2^{740},2^{732}\): for example the \(p\)-tail \(H\)-coefficient is below \(G q^2 C H(r^d)<2^{739}\). Their sum after division by \(X,Y\) is below 1, contradicting the nonzero frozen integer. \(\square\)
