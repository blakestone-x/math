# Dyadic exponent thirteen: two \(p=17\) near resonances

**Theorem.** For \(q\in\{71,73\}\), no \(8192\cdot17^b q^c r^d\), where \(q<r\) are odd primes, belongs to [OEIS A245212](https://oeis.org/A245212) when \(b\ge80,\ c\ge60,\ d\ge1\). Consequently each pair needs only the 138 thin-prefix rows \(b<80\) or \(c<60\).

Use the general two-tail notation of the [dyadic exponent eleven near-resonance lemma](v2-eleven-near.md), with \(p=17,\ w=16,\ z=q-1,\ A=14,\ t=16384,\ G=212993,\ J=16383,\ P=(G/t)L_pL_q\). If \(B=b+1>500,\ C=c+1>150\), then the exact inequality
\[
 P(1-1/(16\cdot500)-1/(150z))>14
\]
would force \((G/t)h_p(b)h_q(c)>14\), impossible. Orient the two fixed bases as \(u,v\) with \(B_0=e+1\le500\). In the claimed range \(B_0\ge61\). The exact \(\gamma=(G/t)h_u(e)L_v\) is above \(\gamma_*=P(1-1/((u-1)B_0))\) by less than \(2^{-40}\). The neighboring gaps of this monotone rational function are:

| \(q\) | \(u\) | lower neighbor | lower gap | upper gap |
|---:|---:|---:|---:|---:|
| 71 | 17 | 88 | \(21139/335544320\) | \(1275193/26130513920\) |
| 71 | 71 | 20 | \(3079151/25690112000\) | \(9621019/26974617600\) |
| 73 | 17 | 198 | \(79115/5435817984\) | \(153437/20031995904\) |
| 73 | 73 | 44 | \(79115/5435817984\) | \(5117327/61152952320\) |

So \(|\gamma-14|>2^{-18},\ 13<\gamma<15,\ \nu<2/61\), and \(M=H(8192u^e)+\sigma(8192u^e)<2^{3600}\). For \(\gamma>14\) the other fixed-base exponent plus one is \(<\gamma/((v-1)(\gamma-14))<2^{18}\); mutual divisibility gives \(D=d+1<2^{19}\). For \(\gamma<14\), the condition \(\nu v<2\gamma\) implies \(r<2^{23}\) and the [uniform last-two-exponent bound](uniform-last-two.md) applies with \(k=1000\). Indeed its auxiliary \(K<2^{13}\), the comparison right side \(<2^{3671}\), and \(v^{1000}>2^{4000}\). If \(r\mid2U(8192u^e)\), then \(r\mid B_0\); the \(H/\sigma\) ratio exceeds \(B_0\ge r\), so both residual linear coefficients are positive and nonvanishing still holds. The two mutual divisibilities give both remaining exponents plus one below \(2^{19}\). Thus \(B,C,D<2^{19}\) and \(BC<2^{28}\).

Clear the lower \(p,q\) denominators in the last gap as in the [earlier two-tail proof](v2-nine-heavy.md). All three coefficients of exact minus frozen \(g\) at \(X^{-1},Y^{-1},(XY)^{-1}\) are negative since \(B\ge81,\ C\ge61,\ G/J>13,\ D\ge2\). The discrepancy in \(g,N\) is less than \(1/2\), from \(P_p<2^{28},\, P_q<2^{32},\, X>2^{320},\,Y>2^{360}\). It follows that \(g>1/2,\ r<2^{90}\) using \(H_*<2^{68}, S_*<2^{36}\), \(N<2^{88}\).

For \(d\ge2,\ Z\ge2^{78}\) freeze all three tails. The \(p\)- and \(q\)-error numerator bounds are \(2^{249}+2^{212}\), \(2^{245}+2^{209}\), while the \(r\)-error is bounded by \((2^{68}+2^{36}r)/Z\le2^{-10}+2^{-3}\). These estimates use \(p^2<2^9,\ q^2<2^{13}\) and the established exponent bounds in the standard telescoping identity. They contradict oddness of the fully frozen integer. This covers \(d\ge14\), since \(r>71>2^6\).

Otherwise \(d\le13,\ Z<2^{90}\). Retain the \(r\)-factor and freeze the lower two. Its numerator discrepancies are below \(2^{150}\), by the same telescoping terms and \(H(r^d)\le2D Z\). Hence the partially frozen integer is zero. But \(H_*\) is odd and \(8\mid S_*,W\), so it would require \(8\mid H(r^d)\), impossible by the exact four-residue \(r\bmod8\) table.
