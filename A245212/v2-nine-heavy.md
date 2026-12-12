# Dyadic exponent nine: a two-tail shortcut at the \(11,97\) and \(11,101\) near resonances

**Theorem.** For \(q\in\{97,101\}\) and an odd prime \(r>q\), the number \(512\cdot11^b q^c r^d\) cannot satisfy \(H+\sigma=2U\) if \(b\ge100,\ c\ge55,\ d\ge1\). Thus each of these two supports needs only \(99+54=153\) fixed lower-prefix rows, with no assumed cutoff on the other exponent or the last prime.

Use \(p=11,\ w=p-1,\ z=q-1,\ B=b+1,\ C=c+1,\ D=d+1\), \(G=9217,\ J=1023,\ t=1024,\ A=10\), and
\[
P=\tfrac Gt L_pL_q,\quad L_v=\tfrac v{v-1},\quad
S_v(e)=\frac{L_v(1-v^{-e-1})}{e+1},\quad h_v(e)=L_v(1-S_v(e)/v).
\]
The normalized identity is \(A=(G/t)h_p(b)h_q(c)h_r(d)+(J/t)S_p(b)S_q(c)S_r(d)\). All \(h_v(e)>1\) for \(e\ge1\). For example this follows from \(S_v(e)<1\) and the formula \(h_v=L_v-S_v/(v-1)\). Thus \((G/t)h_p(b)h_q(c)<10\). If \(B>24000\) and \(C>2400\), the two relative losses are less than \(1/240000\) and \(1/230400\), respectively, using \(z\ge96\). The sum of these two losses is less than \(1/240000+1/(2400z)\); the exact comparison \(P(1-1/240000-1/(2400z))>10\) holds for each \(q\), so this is impossible. Orient the two known bases as \(u,v\) so that the fixed factor \(u^e\) has \(B_0=e+1\le24000\).

## Uniform preliminary bounds

Put \(\gamma=(G/t)h_u(e)L_v\), \(\nu=(J/t)S_u(e)\), and \(M=H(512u^e)+\sigma(512u^e)\). In the claimed range, \(B_0\ge56\) and \(u\ge11\), so
\[
0<\gamma-\gamma_*<2^{-40},\qquad
\gamma_*=P(1-1/((u-1)B_0)).
\]
The rational map \(\gamma_*(B_0)\) is strictly increasing. Only the neighboring integers to \(P/((u-1)(P-10))\) are needed for exact one-sided gap bounds:

| \(q\) | \(u\) | lower neighbor | \(10-\gamma_*(\mathrm{lower})\) | \(\gamma_*(\mathrm{lower}+1)-10\) |
|---:|---:|---:|---:|---:|
| 97 | 11 | 237 | \(25109/2329804800\) | \(5427/779878400\) |
| 97 | 97 | 24 | \(298283/2264924160\) | \(99061/2359296000\) |
| 101 | 11 | 11770 | \(17/10956800000\) | \(683/120535040000\) |
| 101 | 101 | 1177 | \(17/10956800000\) | \(8513/120627200000\) |

In particular \(\gamma\ne10\). For a negative gap \(10-\gamma>2^{-30}\); for a positive gap \(\gamma-10>2^{-28}\) if \(u=11\), or \(>2^{-24}\) otherwise. Also \(9<\gamma<11,\ \nu<1/50,\ M<2^{170000}\), the last from \(u^e<2^{168000}\) and \(H(u^e),\sigma(u^e)\le2B_0u^e\).

* If \(\gamma>10\), \(h_r>1\) implies \(10>\gamma(1-S_v(f)/v)\) where \(f\) is the exponent of \(v\). It yields
\[
f+1<\gamma/((v-1)(\gamma-10))<2^{25}.
\]
The prime-ray divisibility, as in the [uniform last-two-exponent bound](uniform-last-two.md), gives \(r^d\le2M(r+f+1)v^f\). Dividing by \(r\) and using \(r>v\) gives \(v^{d-1}\le2M(f+2)v^f\), so \(d+1<2^{26}\).

* If \(\gamma<10\), \(\nu v<2\gamma\). Divide the normalized identity by \(L_r\), use \(h_r\le L_r\) and \(S_r/L_r<1/2\), to obtain \(10<\gamma L_r\). Hence \(r<2^{35}\). The same logarithmic last-two bound applies with \(k=60000\): its parameter \(K\) is \(<2^{18}\), \(v^{60000}>2^{180000}\), and its comparison right side is \(<2^{170107}\) on \(r<2^{35}\). A possible \(r\mid 2U(512u^e)\) divides \(B_0\) and hence \(r\le B_0\). In this case \(H(512u^e)/\sigma(512u^e)\ge (G/J)B_0/L_u>8B_0\), so both unfrozen linear coefficients \(L,N\) in the same bound are positive. The equation with the top coefficient zero would then have three positive terms, impossible; the proof of the logarithmic bound uses only this nonvanishing. Thus no exceptional support is omitted. The same two mutual divisibilities now bound \(v^f\) by \(2M(v+k+1)(2^{35})^{k-1}\) when \(d<k\), and \(v^d\) by \(2M(2^{35}+k+1)v^{k-1}\) when \(f<k\). Thus \(f+1,d+1<2^{26}\).

In both cases, \(B,C,D<2^{26}\) and \(BC<2^{41}\), since at least one of \(B,C\) is \(<2^{15}\).

## Bound the last prime without retaining either large lower power

Set \(X=p^b,\ Y=q^c\) and
\[
P_p=p(wB-1),\quad P_q=q(zC-1),\quad
H_* =G P_pP_q,\quad S_* = Jpq w z,\quad W=At\,BCw^2z^2.
\]
For the cofactor \(m=512p^b q^c\), multiply \(H(m),\sigma(m),2U(m)\) by \(w^2z^2/(XY)\). Their exact values become
\[
\mathcal H=G(P_p+X^{-1})(P_q+Y^{-1}),\quad
\mathcal S=Jwz(p-X^{-1})(q-Y^{-1}),\quad W
\]
and the frozen values are \(H_*,S_*,W\). The positive last gap and numerator are \(g=D(W-\mathcal H)-\mathcal S>0\), \(N=d\mathcal H+\mathcal S\); we only need the inequality \((r-1)g<N\). Substituting \(h_r=L_r-S_r/(r-1)\) and \(D S_r=(r-1/Z)/(r-1)\), where \(Z=r^d\), into \(W=\mathcal H h_r+\mathcal S S_r\) gives the exact formula
\[
g=\frac{d\mathcal H+\mathcal S}{r-1}
  -\frac{\mathcal H+r^{-d}((r-1)\mathcal S-\mathcal H)}{(r-1)^2}.
\]
The subtracted quantity is positive. Thus once we show \(g>1/2\), we get \(r<1+2N\).

Expand the frozen gap \(g_*=D(W-H_*)-S_*\). The \(X^{-1}\) coefficient of \(g-g_*\) is \(Jq w z-DG P_q\), the \(Y^{-1}\) coefficient is \(Jp w z-DG P_p\), and the mixed coefficient is \(-DG-Jwz\). Each is negative because \(B\ge101,\ C\ge56,\ D\ge2\). Hence \(g<g_*\), so \(g_*\ge1\). To see \(g>0\) before invoking this, write
\[
g=D\mathcal H(h_r-1)+\mathcal S(DS_r-1),
\]
and \(DS_r=\sum_{j=0}^{d}r^{-j}>1,\ h_r>1\).
With \(P_p<2^{33},P_q<2^{40},X>2^{300},Y>2^{330}\), the absolute errors in \(g\) and \(N\) are \(<2^{-200}\), so \(g>1/2\). Also \(H_*<2^{76}, S_*<2^{31}, N<2^{103}\), whence \(r<2^{105}\).

## Parity kills the two possible tail regimes

Write \(T=r-1,\ Z=r^d,\ P_r=r(TD-1)\). Multiply the exact equation by \(w^2z^2 T^2/(XYZ)\). The integer obtained by dropping all three inverse powers is
\[
I=G P_pP_qP_r+JpqrwzT-At\,BCD\,w^2z^2T^2.
\]
It is odd. By telescoping the products, the absolute discrepancy between this integer and zero is at most
\[
\begin{split}
 &\frac{G q^2 C r^2 D+J w z q r^2}{X}
 +\frac{G p^2 B r^2 D+J w z p r^2}{Y}\\
 &+\frac{G p^2q^2 BC+Jwz p q r}{Z}.
\end{split}
\]
The first numerator is \(<2^{290}+2^{237}\), the second \(<2^{283}+2^{234}\). The last fraction is \(<(2^{76}+2^{31}r)/Z\). Thus if \(d\ge2\) and \(Z\ge2^{80}\), it is \(<2^{-4}+2^{-9}\), using \(r\le\sqrt Z\), and the total discrepancy is less than 1. All \(d\ge14\) satisfy this since \(r>97>2^6\).

Otherwise \(1\le d\le13\) and \(Z<2^{105}\): if \(d=1\) this was just proved, and if \(d\ge2\) then \(Z<2^{80}\). Retain the last local factors exactly and freeze the first two to form the integer
\[
F=H_* H(r^d)+S_*\sigma(r^d)-W U(r^d).
\]
The error bounds \(|\mathcal H-H_*|,|\mathcal S-S_*|<2^{-240}\) and \(H(r^d),\sigma(r^d)\le2D Z\) imply \(|F|<1\), so \(F=0\). Now \(H_*\) is odd, while \(8\mid S_*,W\) since \(q\equiv1\pmod4,\ p=11\). Necessarily \(H(r^d)\equiv0\pmod8\). But direct evaluation of \(\sum_{j=0}^d (j+1)r^j\) modulo 8 for \(r\equiv1,3,5,7\pmod8\) and \(1\le d\le13\) never gives zero; this finite four-residue table is also asserted by the checker. This contradiction completes the proof.
