# Dyadic exponent eleven: four fixed near resonances with smallest prime 13

**Theorem.** For \(q\in\{127,131,137,139\}\), no \(2048\cdot13^bq^cr^d\) with \(q<r\) odd primes can satisfy \(H+\sigma=2U\) when \(b\ge90,\ c\ge45,\ d\ge1\). Thus the four supports need only \(4(89+44)=532\) thin-prefix rows in the mixed replay, with no assumed last-base bound.

Use \(p=13,\ w=12,\ z=q-1,\ A=12,\ t=4096,\ G=45057,\ J=4095,\ P=(G/t)L_pL_q\), and the notation of the [dyadic exponent nine two-tail lemma](v2-nine-heavy.md). For \(B=b+1>1000,\ C=c+1>100\), the exact inequality
\[
 P(1-1/(12000)-1/(100z))>12
\]
would imply \((G/t)h_p(b)h_q(c)>12\), impossible. Orient the smaller bases \(u,v\) with a fixed exponent factor \(B_0\le1000\); in the claimed range \(B_0\ge46\). Compare the exact \(\gamma=(G/t)h_u(e)L_v\) to the strictly increasing \(\gamma_*=P(1-1/((u-1)B_0))\), from which it differs by a positive amount \(<2^{-40}\). The adjacent \(B_0\)-values around 12 are:

| \(q\) | \(u\) | lower neighbor | lower gap | upper gap |
|---:|---:|---:|---:|---:|
| 127 | 13 | 86 | \(275017/2130444288\) | \(1445/307888128\) |
| 127 | 127 | 8 | \(845281/2080899072\) | \(2148605/2341011456\) |
| 131 | 13 | 116 | \(6161/228065280\) | \(10747/230031360\) |
| 131 | 131 | 10 | \(135789/212992000\) | \(47381/234291200\) |
| 137 | 13 | 219 | \(72011/5855772672\) | \(49801/5882511360\) |
| 137 | 137 | 19 | \(518655/5757730816\) | \(861881/6060769280\) |
| 139 | 13 | 304 | \(1667/358612992\) | \(2209/359792640\) |
| 139 | 139 | 26 | \(1619/27131904\) | \(23527/366280704\) |

All exact gaps are therefore larger than \(2^{-18}\) in absolute value. Also \(11<\gamma<13,\ \nu<2/46,\ M=H(2048u^e)+\sigma(2048u^e)<2^{8100}\).

* For \(\gamma>12\), as in the earlier mixed proof, the other fixed-base exponent plus one is below \(\gamma/((v-1)(\gamma-12))<2^{19}\). The mutual divisibility \(v^{d-1}\le2M(f+2)v^f\) gives \(D=d+1<2^{20}\).
* For \(\gamma<12\), \(\nu v<2\gamma\) gives \(r<2^{23}\). The [uniform last-two bound](uniform-last-two.md) applies with \(k=3000\): its auxiliary \(K<2^{14}\), its right side \(<2^{8171}\), and \(v^{3000}>2^{9000}\). An exceptional \(r\mid2U(2048u^e)\) divides \(B_0\); the \(H/\sigma\) ratio exceeds \((G/J)B_0/L_u>r\), making both residual linear coefficients positive and therefore also ensuring nonvanishing. Mutual divisibility with \(k=3000\) makes both remaining exponent factors less than \(2^{16}\).

In all cases \(B,C,D<2^{20}\), \(BC<2^{30}\). Now use the exact twice-cleared last gap of the earlier two-tail lemma. Its frozen-minus-exact difference is positive: the \(X^{-1},Y^{-1},(XY)^{-1}\) coefficients of the exact-minus-frozen gap are all negative, by \(B\ge91,\ C\ge46,\ G/J>11,\ D\ge2\). Since \(P_p<2^{28}, P_q<2^{35}, X=13^b>2^{270}, Y=q^c>2^{270}\), the discrepancy in the gap and numerator is below \(1/2\). The positive gap implies that its frozen integer is at least 1, so the exact gap exceeds \(1/2\). The frozen cofactor satisfies \(H_*<2^{69}, S_*<2^{34}\), and \(N<2^{90}\) (use \(d<2^{20}\)); hence \(r<2^{92}\).

If \(d\ge2,\ Z=r^d\ge2^{74}\), freeze all three tails. The \(p\)-error numerator is bounded by \(2^{255}+2^{215}\), the \(q\)-error by \(2^{248}+2^{211}\), the \(r\)-error by \(2^{69}+2^{34}r\), as follows by telescoping the three local factors. The last quotient is at most \(2^{-5}+2^{-3}\), because \(r\le\sqrt Z\), while the other two errors are tiny. The frozen integer is odd, contradiction. This includes \(d\ge14\), since \(r>127>2^6\).

Otherwise \(1\le d\le13\) and \(Z<2^{92}\). Retain the \(r\)-factor and freeze just \(p,q\), giving \(F=H_*H(r^d)+S_*\sigma(r^d)-W U(r^d)\). Its \(p\)- and \(q\)-error numerators are less than \(2^{150}\) (e.g. \(G q^2 C H(r^d)<2^{16+15+20+1+4+92}=2^{148}\)); hence \(F=0\). But \(H_*\) is odd, and \(8\mid S_*,W\) because \(w=12\) and \(q-1\) is even. The same elementary \(d\le13,\ r\bmod8\) table then excludes \(8\mid H(r^d)\).
