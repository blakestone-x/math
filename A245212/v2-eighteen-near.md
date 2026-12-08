# Five thin nonresonant pairs at dyadic exponent 18

**Theorem.** For each row below, \(262144p^bq^cr^d\) cannot belong to [OEIS A245212](https://oeis.org/A245212) if \(b\ge b_0,\ c\ge c_0,\ r>q\) is prime, and \(d\ge1\).

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(X\)- and \(Y\)-thresholds |
|---|---:|---:|---:|---:|
| 23,97 | 50,40 | 128 | 92,5208,5257 | 220,210 |
| 23,101 | 60,45 | 256 | 386,14333,14433 | 233,224 |
| 23,103 | 60,45 | 512 | 60094,113787,114014 | 266,261 |
| 29,53 | 60,48 | 1024 | 354529,190900,354853 | 274,273 |
| 31,47 | 60,50 | 256 | 621898,37730,622015 | 270,273 |

The analytically excluded quadrants leave 508 thin prefixes. The complementary exact checker replays these prefixes; this note proves the excluded quadrant without inspecting any triples \((c,d,r)\).

## Exact exponent envelopes

Set \(B=b+1,C=c+1,D=d+1,\ G=9437185,J=524287,t=524288\), and use the [usual normalization](three-odd-prime.md). For each pair the checker doubles \(E_0\) until
\[
 (G/t)h_p(E_0)h_q(E_0)>19 .
\]
Hence one of \(b,c\) is below \(E_0\), because \(h_u(e)\) increases with \(e\), \(h_r(d)>1\), and the omitted sigma contribution is positive. Orient the two known bases \(u,v\) so that the exponent \(e\) of \(u\) is below \(E_0\), but within the listed lower bounds. Enumerate only these possible fixed prefixes. Their exact cofactor values are \(H_0,S_0,U_0\) at \(2^{18}u^e\). Write \(P=H_0v,\ \Delta=P-2U_0(v-1),\ M_0=H_0+S_0\); the sign of the mixed gap is the sign of \(\Delta\), and all these gaps are checked nonzero.

If \(\Delta>0\), the known-base free exponent factor is bounded by \(F=\lfloor P/((v-1)\Delta)\rfloor\), and the last factor by \(D_+= F+1+\lceil\log_v(2M_0(F+2))\rceil\), from the mixed positivity and mutual prime-ray identities. If \(\Delta<0\), the verifier checks \(S_0(v-1)\le2H_0\), so the normalized expression is no greater than the mixed limit times \(L_r\) and \(r\le R=1+\lfloor P/(-\Delta)\rfloor\), as in the [resonant branch-envelope proof](v2-eighteen-p19-adaptive.md). If \(R\le q\) there is no candidate. Otherwise the [uniform two-exponent bound](uniform-last-two.md) with base \(v\), ceiling \(R\), and prefix \(M_0\) first supplies \(k\) with \(\min(f,d)<k\), then mutual divisibility yields
\[
 F=1+\lceil\log_v(2M_0(v+k+1)R^{k-1})\rceil,\qquad
 D_+=k+\lceil\log_v(2M_0(R+k+1))\rceil.
\]
This holds even for \(r\mid2U_0\): an exceptional prime then divides \(e+1\), while \(H_0/S_0>e+1\ge r\), making both linear residual terms of that lemma strictly positive. For either sign, omit the prefix if \(F\) is smaller than the other base's required exponent factor. Maximizing the resulting oriented envelopes gives the three finite bounds in the table.

## Uniform doubly frozen lower tail

Write \(w=p-1,z=q-1,\ X=p^b,Y=q^c,Z=r^d\), and set
\[
 h=p^2B_+,\quad k=q^2C_+,\quad s=wp,\quad l=zq,\quad
 E_X=GkD_++Jwl,\quad E_Y=GhD_++Jzs .
\]
The exact and frozen local \(H\)-factors, after clearing the squared local denominator and dividing by the prime power, are bounded by \(h,k\) at the two lower bases; the corresponding sigma bounds are \(s,l\). Let \(P_p=p(wB-1),\,P_q=q(zC-1)\) be the frozen \(H\)-factors. The lower-bound choices verify
\[
 G(z(c_0+1)-1)>Jwz,\qquad G(w(b_0+1)-1)>Jwz .
\]
Consequently, in the [scaled last gap](v2-fourteen-near.md), each of the two pure and the one mixed inverse-power corrections to the doubly frozen \(g_*\) is negative: the pure coefficient for the \(p\)-change is \(Jwzq-DGP_q<0\), and the \(q\)-change is symmetric. Thus at a candidate \(g_*>g>0\), so \(g_*\ge1\). Its discrepancy from \(g\) is bounded by \(E_X/X+E_Y/Y\) via telescoping the exact products. If this is less than \(1/2\), the inequality \((r-1)g<N\) with \(N\le G h k(D_+-1)+Jsl\) gives
\[
 r\le R_*:=1+2(G h k(D_+-1)+Jsl).
\]
Choose
\[
 Z_*=\max\{R_*,1+8Ghk,1+(8Jsl)^2\},\qquad
 K_*=\max\{R_*^2,2Z_*\}.
\]
The table's computed thresholds are \(8E_XK_*\) and \(8E_YK_*\). The indicated \(b_0,c_0\) ensure \(X,Y\) exceed them, in particular making the positive-gap inference valid.

If \(Z\le Z_*\), freeze the lower two bases and retain \(r\) exactly. The two pure inverse-power coefficients in the identity are positive because \(GP_qH(r^d)>Jwzq\,\sigma(r^d)\) and \(GP_pH(r^d)>Jwzp\,\sigma(r^d)\) by the same two inequalities and \(H(r^d)\ge\sigma(r^d)\). The mixed coefficient is positive, so at a solution the frozen integer cannot vanish. But the two errors are bounded by \(2E_X Z/X\), \(2E_Y Z/Y\), each less than \(1/8\). This contradicts integrality.

If \(Z>Z_*\), freeze all three. The frozen integer is odd: \(G\) and each frozen \(H\)-factor are odd while both other terms are even. The \(X,Y\) errors are bounded by \(E_XR_*^2/X,E_YR_*^2/Y<1/8\). The \(Z\)-error is at most \(Ghk/Z+Jslr/Z\). Since \(Z>R_*\ge r\), \(d\ge2\) and \(r/Z\le1/\sqrt Z\); the two terms are each less than \(1/8\). Again the total discrepancy is below 1 against a nonzero integer. This proves all five exclusions.
