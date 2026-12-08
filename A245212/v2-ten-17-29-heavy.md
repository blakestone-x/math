# Dyadic exponent ten: shortcut at the \((17,29)\) near resonance

**Theorem.** No \(1024\cdot17^b29^c r^d\) with prime \(r>29\) solves \(H+\sigma=2U\) when \(b\ge62,\ c\ge48,\ d\ge1\). Use the notation and same two-tail argument as in the [dyadic exponent nine proof](v2-nine-heavy.md); the constants and exact envelopes are given here.

Put \(p=17,q=29,A=11,\ G=20481,J=2047,t=2048\), and \(P=(G/t)L_pL_q=10097133/917504\). If \(B=b+1>280\) and \(C=c+1>160\), then \(P(1-1/(16\cdot280)-1/(28\cdot160))>11\) contradicts \(\alpha h_p h_q<11\). Orient the smaller factors \(u,v\) so the fixed factor has exponent plus one \(B_0\le280\). In the claimed region \(B_0\ge49\).

For \(\gamma_* =P(1-1/((u-1)B_0))\), the left and right distances around the increasing crossing of 11 are:

| \(u\) | Greatest \(B_0\) below target | \(11-\gamma_*\) there | \(\gamma_*-11\) at next integer |
|---:|---:|---:|---:|
| 17 | 137 | \(5435/287309824\) | \(11793/675282944\) |
| 29 | 78 | \(24919/667942912\) | \(53735/2029518848\) |

The exact \(\gamma=\alpha h_u L_v\) exceeds \(\gamma_*\) by less than \(2^{-40}\); hence its positive or negative distance from 11 exceeds \(2^{-16}\). We also have \(10<\gamma<12,\ \nu=\beta S_u<2/49,\ M=H(1024u^e)+\sigma(1024u^e)<2^{1426}\), because \(u^e<2^{1395}\), \(e+1\le280\).
* If \(\gamma>11\), the other fixed-base exponent plus one is \(<\gamma/((v-1)(\gamma-11))<2^{16}\), and the mutual divisibility gives \(D=d+1<2^{17}\).
* If \(\gamma<11\), \(\nu v<2\gamma\) yields \(r<2^{21}\). The [uniform last-two-prime bound](uniform-last-two.md) applies with \(k=400\), as \(v^{400}>2^{1600}\) and the comparison right side is less than \(2^{1491}\). If \(r\mid2U(1024u^e)\), then \(r\mid B_0\), but the cofactor ratio \(H/\sigma\ge (G/J)B_0/L_u>r\) makes both linear coefficients positive, also ensuring nonvanishing. The mutual divisibilities give both remaining exponent factors \(<2^{13}\).

Consequently \(B,C,D<2^{17}\) and \(BC<2^{26}\). Clear the first two denominators in the last gap as in the [near-resonance lemma](v2-nine-heavy.md). The two single-tail gap coefficients \(Jqwz-DG P_q,\ Jpwz-DG P_p\) are both negative because \(B\ge63,C\ge49,D\ge2,w=16,z=28\); the mixed coefficient is negative too. As \(X=p^b>2^{248}\) and \(Y=q^c>2^{224}\) (use \(29^3>2^{14}\)), the gap correction is below \(1/2\). So \(g>1/2\) and \(N<2^{78}\) using \(H_*<2^{60},S_*<2^{30}\). Hence \(r<2^{81}\).

If \(d\ge2\) and \(Z=r^d\ge2^{65}\), freeze all three tails. The \(p\)-tail numerator is below \(2^{221}+2^{188}\), the \(q\)-tail below \(2^{220}+2^{187}\), and the \(r\)-tail below \(2^{60}+2^{30}r\); these follow directly from \(G<2^{15},p^2<2^9,q^2<2^{10},B,C,D<2^{17},BC<2^{26},r<2^{81}\). The total error is less than 1, since the last term is below \(2^{-5}+2^{-5/2}\). The frozen integer is odd, a contradiction. In particular this covers \(d\ge14\) since \(r\ge31\) and \(31^{14}>2^{65}\).

Otherwise \(d\le13\) and \(Z<2^{81}\), so retain the exact \(r\)-factor and freeze only \(p,q\). The two error log bounds are below 160 before division by the omitted powers (for example \(Gq^2C H(r^d)<2^{15+10+17+1+4+81}=2^{128}\)); thus the exact frozen integer is zero. Its \(H_*\) is odd and \(8\mid S_*,W\), making \(8\mid H(r^d)\), impossible from the four-residue table in the dyadic exponent nine proof. This closes the heavy region.
