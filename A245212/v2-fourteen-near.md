# Dyadic exponent fourteen: three heavy near-resonant supports

**Theorem.** For \((p,q)\in\{(17,113),(19,67),(23,41)\}\), no \(16384\cdot p^bq^c r^d\) with odd prime \(r>q\) and \(b\ge80,\ c\ge55,\ d\ge1\) satisfies \(H+\sigma=2U\). The remaining part of these three supports needs only \(3(79+54)=399\) thin-prefix rows. The argument uses a sign obstruction in the retained last factor, not a parity claim about that last factor.

Let \(A=15,\ t=32768,\ G=458753,\ J=32767,\ P=(G/t)L_pL_q,\ w=p-1,\ z=q-1,\ B=b+1,\ C=c+1,\ D=d+1,\ X=p^b,\ Y=q^c,\ Z=r^d\). The exact rational comparison
\[
 P\bigl(1-1/(1500w)-1/(450z)\bigr)>15
\]
holds at each of the three supports. Thus \(B>1500,\ C>450\) is impossible by the positive \(h\)-product lower bound. Orient the two fixed bases as \(u,v\) with fixed \(B_0=e+1\le1500\) and \(B_0\ge56\).

The exact \(\gamma=(G/t)h_u(e)L_v\) exceeds the monotone \(\gamma_*=P(1-1/((u-1)B_0))\) by less than \(2^{-40}\); the neighboring values around 15 give:

| \(p,q\) | \(u\) | lower neighbor \(B_0\) | lower gap | upper gap |
|---|---:|---:|---:|---:|
| 17,113 | 17 | 119 | \(243713/6576668672\) | \(3227647/112742891520\) |
| 17,113 | 113 | 17 | \(243713/6576668672\) | \(47452255/118380036096\) |
| 19,67 | 19 | 485 | \(749999/339844792320\) | \(452563/340545503232\) |
| 19,67 | 67 | 132 | \(1952561/339144081408\) | \(129307/17984913408\) |
| 23,41 | 23 | 295 | \(1155369/187144601600\) | \(307169/187778990080\) |
| 23,41 | 41 | 162 | \(165469/16986931200\) | \(839001/188009676800\) |

Consequently \(|\gamma-15|>2^{-20}\), \(14<\gamma<16\), \(\nu<2/56\), and \(M=H(16384u^e)+\sigma(16384u^e)<2^{10600}\). When \(\gamma>15\), the other fixed-base exponent plus one is \(<\gamma/((v-1)(\gamma-15))<2^{20}\), and \(v^{d-1}\le2M(f+2)v^f\) bounds \(D<2^{21}\). When \(\gamma<15\), \(\nu v<2\gamma\) gives \(r<2^{25}\). The [uniform last-two-exponent bound](uniform-last-two.md) applies with \(k=3000\), since its auxiliary \(K<2^{14}\), its comparison right side is \(<2^{10677}\), and its left side \(v^{3000}>2^{12000}\). An exceptional \(r\mid2U(16384u^e)\) divides \(B_0\); the prefix \(H/\sigma>B_0\ge r\) makes both linear residual coefficients positive, so nonvanishing still holds. The mutual divisibilities bound both other exponent factors by \(2^{16}\). Thus \(B,C,D<2^{21}\) and \(BC<2^{32}\).

## Last-prime bound while the two fixed powers are large

Use \(P_p=p(wB-1),\ P_q=q(zC-1)\) and the exact last-gap calculation of the [earlier two-tail proof](v2-nine-heavy.md), with both \(p,q\) denominators cleared. The two singly omitted coefficients of \(g-g_*\) are \(Jqwz-DG P_q,\ Jpwz-DG P_p\), both negative; the mixed coefficient \(-DG-Jwz\) is negative as well. For the first sign use \(G/J>14,\ C\ge56,w\le22\), and for the second use \(G/J>14,\ B\ge81,z\le112\). The discrepancy in the gap and its numerator is below \(1/2\) from \(P_p<2^{31},P_q<2^{35},X>2^{320},Y>2^{275}\). Therefore the positive exact gap has \(g_*\ge1\) and \(g>1/2\). The frozen cofactor has \(H_*<2^{75},S_*<2^{39}\), so \(N<2^{97}\) and \(r<2^{99}\) by \((r-1)g<N\).

## Freeze comparison

If \(d\ge2\) and \(Z\ge2^{84}\), freeze all three odd tails using the standard telescoping formulas of the two-tail proof. For the \(p\)-error numerator use \(2^{273}+2^{232}\), for the \(q\)-error \(2^{269}+2^{230}\), and for the \(r\)-error \(2^{75}+2^{39}r\). These follow directly from \(G<2^{19},J<2^{15},p^2<2^{10},q^2<2^{14}\), the exponent bounds above, and \(r<2^{99}\). The first two are divided by \(X>2^{320}\), \(Y>2^{275}\); the last is divided by \(Z\) and at most \(2^{-9}+2^{-3}\) because \(r\le\sqrt Z\). The total is less than 1, contradicting oddness of the completely frozen integer.

Otherwise \(Z<2^{99}\): for \(d=1\) this is the last-prime bound, and in the other residual case \(Z<2^{84}\). Retain the exact \(r\)-factor, and freeze just \(p,q\). If \(H_r=H(r^d), S_r=\sigma(r^d)\), the correction to this integer has coefficients
\[
 G P_qH_r-Jwzq S_r,\qquad
 G P_pH_r-Jwzp S_r,\qquad
 G H_r+Jwz S_r
\]
at \(X^{-1},Y^{-1},(XY)^{-1}\), respectively. All three are strictly positive by \(H_r\ge S_r\) and the same inequalities used for the last gap, even without the factor \(D\). Therefore the doubly frozen integer is strictly negative at a solution, hence nonzero. But \(H_r\le2D Z<2^{121}\), and telescoping bounds the two numerator contributions by \(2^{176}\) and \(2^{172}\), respectively, before division by \(X,Y\). The exact equation differs from the frozen integer by less than 1, contradiction.

This retained-factor positivity is why the proof also covers \((19,67)\), whose \(wz\) is not divisible by 8; there is no unverified retained \(d\)-class in the stated heavy range. \(\square\)
