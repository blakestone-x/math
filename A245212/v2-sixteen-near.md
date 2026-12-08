# Dyadic exponent sixteen: five nonresonant heavy supports

**Theorem.** For \((p,q)\in\{(19,137),(19,139),(19,149),(19,151),(23,61)\}\) and prime \(r>q\), no \(65536p^bq^cr^d\) with \(b\ge90,\ c\ge70,\ d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). These supports are nonresonant in their smallest prime: \(p\ne A=17\). Their complementary search needs \(5(89+69)=790\) thin-prefix rows.

Let \(A=17,\ t=131072,\ G=2097153,\ J=131071,\ P=(G/t)L_pL_q\) and use \(w=p-1,z=q-1,B=b+1,C=c+1,D=d+1,X=p^b,Y=q^c,Z=r^d\). The exact comparison \(P(1-1/(1800w)-1/(240z))>17\) holds at all five supports. Thus \(B>1800,\ C>240\) is impossible by the product lower bound. Orient the smaller bases so the fixed exponent factor \(B_0=e+1\) on \(u\) satisfies \(71\le B_0\le1800\), with other base \(v\). The exact \(\gamma=(G/t)h_u(e)L_v\) exceeds \(\gamma_*=P(1-1/((u-1)B_0))\) by less than \(2^{-40}\). The adjacent exact gaps around 17 for \(\gamma_*\) are:

| \(p,q\) | \(u\) | lower neighbor \(B_0\) | lower gap | upper gap |
|---|---:|---:|---:|---:|
| 19,137 | 19 | 72 | \(2188643/46204452864\) | \(6205171/46846181376\) |
| 19,137 | 137 | 9 | \(35763899/43637538816\) | \(27656029/48486154240\) |
| 19,139 | 19 | 83 | \(5736835/54046752768\) | \(1608479/54697918464\) |
| 19,139 | 139 | 10 | \(52257157/49922703360\) | \(4056917/54914973696\) |
| 19,149 | 19 | 313 | \(1490345/218584055808\) | \(612469/219282407424\) |
| 19,149 | 149 | 38 | \(139925/11484004352\) | \(14631229/223938084864\) |
| 19,151 | 19 | 634 | \(90697/448738099200\) | \(963617/449445888000\) |
| 19,151 | 151 | 76 | \(41767/23592960000\) | \(7992377/454164480000\) |
| 23,61 | 23 | 127 | \(2888111/161134673920\) | \(962347/32480690176\) |
| 23,61 | 61 | 46 | \(214317/2306867200\) | \(2070569/54211379200\) |

Hence \(17-\gamma>2^{-23}\) for a negative gap and \(\gamma-17>2^{-19}\) for a positive gap. Also \(16<\gamma<18,\ \nu<2/71\) and \(M=H(65536u^e)+\sigma(65536u^e)<2^{14500}\). For \(\gamma>17\), the remaining smaller-base exponent plus one is below \(\gamma/((v-1)(\gamma-17))<2^{19}\); the mutual divisibility then gives \(D<2^{20}\). For \(\gamma<17\), \(\nu v<2\gamma\) implies \(r<2^{28}\). The [uniform last-two bound](uniform-last-two.md) with \(k=4000\) applies, since its auxiliary \(K<2^{14}\), comparison right side \(<2^{14586}\), and \(v^{4000}>2^{16000}\). If \(r\mid2U(65536u^e)\), then \(r\mid B_0\); \(H/\sigma>B_0\ge r\) makes both residual linear coefficients positive, also establishing nonvanishing. The mutual divisibilities give both remaining exponent factors below \(2^{16}\). Thus in either case \(B,C,D<2^{20},\ BC<2^{31}\).

Clear the lower denominators in the [last gap](v2-fourteen-near.md). The exact-minus-frozen coefficients at \(X^{-1},Y^{-1},(XY)^{-1}\) are all negative, since \(B\ge91,\ C\ge71,\ G/J>16\). The discrepancy in gap and numerator is less than \(1/2\) using \(P_p<2^{30},P_q<2^{35},X>2^{360},Y>2^{350}\). The exact gap is positive, so \(g>1/2\); and \(r<2^{101}\) follows from \(H_*<2^{78}, S_*<2^{41}, N<2^{99}\).

If \(d\ge2\) and \(Z\ge2^{88}\), freeze all three tails. The \(p\)- and \(q\)-error numerators are at most \(2^{279}+2^{239}\) and \(2^{274}+2^{236}\), and the \(r\)-error is at most \((2^{78}+2^{41}r)/Z\le2^{-10}+2^{-3}\). These are the standard telescoping bounds with \(p^2<2^{10},q^2<2^{15},r<2^{101}\). Their sum after division by the omitted powers is below 1, contradicting oddness of the frozen integer.

Otherwise \(Z<2^{101}\), since either \(d=1\) or \(Z<2^{88}\). Retain \(r\) and freeze only \(p,q\). The two single inverse-tail coefficients \(G P_q H(r^d)-Jwzq\,\sigma(r^d)\) and \(G P_p H(r^d)-Jwzp\,\sigma(r^d)\) are strictly positive by the same lower-exponent inequalities and \(H(r^d)\ge\sigma(r^d)\); their mixed coefficient is positive as well. Therefore the frozen integer is negative at a solution, not zero. However \(H(r^d)\le2D Z<2^{122}\), so the two telescoping error numerators are less than \(2^{180}\) and \(2^{175}\), respectively, before division by \(X>2^{360},Y>2^{350}\). Their sum is below 1, contradiction. \(\square\)
