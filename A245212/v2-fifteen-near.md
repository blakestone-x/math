# Dyadic exponent fifteen: seven \(p=17\) near-resonant supports

**Theorem.** Put \(Q=\{223,227,229,233,239,241,251\}\). For \(q\in Q\) and prime \(r>q\), no \(32768\cdot17^bq^cr^d\) with \(b\ge100,\ c\ge70,\ d\ge1\) satisfies \(H+\sigma=2U\). The complementary replay needs only \(7(99+69)=1176\) fixed-prefix rows. It retains the exceptional, very close \((17,241)\) thin row rather than rounding its mixed gap to zero.

Use the [sign-based heavy proof at dyadic exponent fourteen](v2-fourteen-near.md), with \(p=17,\ w=16,\ z=q-1,\ A=16,\ t=65536,\ G=983041,\ J=65535,\ P=(G/t)L_pL_q\). At all these supports,
\[
 P(1-1/(16\cdot2200)-1/(160z))>16.
\]
Thus \(B=b+1>2200,\ C=c+1>160\) would force \((G/t)h_p(b)h_q(c)>16\), impossible. Orient \(u,v\) so its fixed exponent factor \(B_0=e+1\le2200\), and in the claimed range \(B_0\ge71\).

The exact \(\gamma=(G/t)h_u(e)L_v\) exceeds \(\gamma_*=P(1-1/((u-1)B_0))\) by less than \(2^{-40}\), so the exact neighboring rational gaps suffice:

| \(q\) | \(u\) | lower exponent factor | lower gap | upper gap |
|---:|---:|---:|---:|---:|
| 223 | 17 | 107 | \(17696383/398525988864\) | \(16967281/402250530816\) |
| 223 | 223 | 7 | \(360000065/361746137088\) | \(120958273/413424156672\) |
| 227 | 17 | 124 | \(490957/15166603264\) | \(15250781/473956352000\) |
| 227 | 227 | 8 | \(350394595/428456542208\) | \(80000483/482013609984\) |
| 229 | 17 | 134 | \(1309687/26977763328\) | \(183673/27179089920\) |
| 229 | 229 | 9 | \(9896507/25820135424\) | \(11383873/28689039360\) |
| 233 | 17 | 161 | \(744937/626662572032\) | \(23435687/630554886144\) |
| 233 | 233 | 11 | \(37015873/620824100864\) | \(313603175/677262655488\) |
| 239 | 17 | 223 | \(261599/52378468352\) | \(790801/52613349376\) |
| 239 | 239 | 15 | \(130049/52407828480\) | \(15524401/55901683712\) |
| 241 | 17 | 255 | \(1/60397977600\) | \(1052945/68719476736\) |
| 241 | 241 | 17 | \(1/60397977600\) | \(236912863/1087163596800\) |
| 251 | 17 | 789 | \(4137019/3309305856000\) | \(1174133/3313500160000\) |
| 251 | 251 | 50 | \(45298447/3276800000000\) | \(2216959/196608000000\) |

Thus a negative exact gap \(16-\gamma\) is \(>2^{-36}\) and a positive gap \(\gamma-16\) is \(>2^{-22}\). We also have \(15<\gamma<17,\ \nu<2/71,\ M=H(32768u^e)+\sigma(32768u^e)<2^{17800}\). If \(\gamma>16\), the other smaller-base exponent plus one is below \(\gamma/((v-1)(\gamma-16))<2^{23}\), and mutual divisibility gives \(D=d+1<2^{24}\). If \(\gamma<16\), \(\nu v<2\gamma\) gives \(r<2^{41}\). The [uniform last-two-exponent bound](uniform-last-two.md) then works with \(k=5000\): its auxiliary \(K<2^{15}\), its comparison right side is \(<2^{17925}\), and \(v^{5000}>2^{20000}\). An exceptional \(r\mid2U(32768u^e)\) divides \(B_0\); then the cofactor \(H/\sigma>B_0\ge r\) makes both linear residual terms positive, supplying the same nonvanishing. Mutual divisibility gives both remaining exponent factors below \(2^{17}\). In all cases \(B,C,D<2^{24}\) and \(BC<2^{36}\).

Clear the two lower denominators in the [last gap](v2-fourteen-near.md). As \(G/J>15,\ B\ge101,\ C\ge71,\ z\le250\), the exact-minus-frozen coefficients of \(X^{-1},Y^{-1},(XY)^{-1}\) in the gap are negative. Their total magnitude is below \(1/2\), by \(P_p<2^{33},P_q<2^{40},X>2^{400},Y>2^{490}\). The exact gap is positive; hence it exceeds \(1/2\). The frozen prefix has \(H_*<2^{81},S_*<2^{41}\) and \(N<2^{106}\), so the last-gap inequality implies \(r<2^{108}\).

For \(d\ge2,\ Z\ge2^{88}\), freeze all three odd tails. The \(p\)- and \(q\)-error numerators are bounded by \(2^{300}+2^{252}\) and \(2^{293}+2^{249}\), respectively, using \(p^2<2^9,\ q^2<2^{16}\). Their denominators are \(X,Y\), respectively. The \(r\)-error is at most \((2^{81}+2^{41}r)/Z\le2^{-7}+2^{-3}\) since \(r\le\sqrt Z\). A discrepancy below 1 contradicts the odd completely frozen integer.

Otherwise \(Z<2^{108}\), allowing us to retain \(r\) exactly and freeze \(p,q\). As in the sign proof at dyadic exponent fourteen, both single-tail coefficients
\[
 G P_q H(r^d)-Jwzq\,\sigma(r^d),\qquad G P_p H(r^d)-Jwzp\,\sigma(r^d)
\]
are positive, as is the mixed coefficient. Thus the partially frozen integer is negative at a solution, so cannot be zero. Yet its two telescoping error numerators are bounded by \(2^{194}\) and \(2^{187}\), respectively, using \(H(r^d)\le2D Z\). Division by \(X>2^{400},Y>2^{490}\) makes their sum below 1, contradiction.

The fit between \(B=255\) and \(C=17\) at \((17,241)\) only makes the two-large-base exact gap very small; no limit equality or special retained-factor congruence is assumed. \(\square\)
