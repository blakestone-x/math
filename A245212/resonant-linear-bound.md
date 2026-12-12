# A linear-logarithmic exponent bound at the resonant smallest prime

**Theorem.** Let \(p=a+1\ge5\) be prime. If \(2^ap^bq^cr^d\) satisfies \(H+\sigma=2U\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\), then
\[
 p^b<2^{175p},\qquad b<\frac{175p}{\log_2 p}.
\]
In particular the bound for this entire resonant family grows linearly in \(p/\log p\), not exponentially in \(p\). This theorem is a reduction, not an exclusion of the entire resonant family.

Write \(t=2^p,\ w=p-1,\ A=p,\ G=wt+1,\ J=t-1,\ B=b+1,\ C=c+1,\ D=d+1,\ X=p^b,\ Y=q^c,\ Z=r^d\). For any odd base \(s\) and exponent \(e\), write \(T_s=s-1,\ E_s=e+1,\ P_s=s(T_s E_s-1),\ X_s=s^e\). Then
\[
 T_s^2 H(s^e)/X_s=P_s+X_s^{-1},\qquad
 T_s\sigma(s^e)/X_s=s-X_s^{-1},\qquad U(s^e)=E_s X_s.
\]
The even cofactor has \(H(2^a)=G,\ \sigma(2^a)=J,\ 2U(2^a)=pt\). To *freeze* a prime means to multiply the divisorial identity by its squared local denominator divided by its power, then omit its inverse-power terms. Other local factors remain exact. For bounding truncation errors we use
\[
P_s+X_s^{-1}<s^2 E_s,\quad s-X_s^{-1}<s,\quad
H(s^e),\sigma(s^e)\le 2E_s X_s,\quad \sigma(s^e)<2X_s.
\]

## Two nonvanishing facts specific to resonance

1. **Frozen identity.** At a solution, any freeze including \(p\) gives a nonzero integer. If only \(p\) is frozen, the omitted numerator is \(G H(q^c)H(r^d)-Jw\sigma(q^c)\sigma(r^d)>0\) because \(H\ge\sigma\) and \(G-Jw=p\). If all three are frozen, the integer is odd: the \(G\prod P_s\) term is odd while the other terms are even.

   If \(p\) and one other prime \(s\) are frozen, let \(j\) be the remaining prime, \(H_j=H(j^{e_j}),\,S_j=\sigma(j^{e_j})\). The omitted terms have form \(E_X/X+E_s'/X_s+E_{Xs}/(X X_s)\), with
\[
\begin{aligned}
E_X&=G P_s H_j-JwT_s s S_j>p s T_s S_j,\\
E_s'&=G P_p H_j-JwT_s p S_j,\\
E_{Xs}&=G H_j+JwT_s S_j>0.
\end{aligned}
\]
If the frozen integer were zero, reduction modulo \(s\) would give \(s\mid B E_s E_j\), since its first two terms contain \(s\), but in the target \(pt B E_s E_j w^2T_s^2 U(j^{e_j})\) all other factors are units. If \(s\le2B\), then \(E_s'>0\) by \(G>Jw\) and \(wB-1\ge s-1\). Otherwise \(s>B\). If \(s\mid E_j\) then \(H_j/S_j\ge E_j/L_j>s/2\), where \(L_j=j/(j-1)\), again making \(E_s'>0\). If \(s\mid E_s\), then
\[
 X_s/X>s^{s-B}>s^{s/2}>2^s>Jw/s;
\]
the first inequality uses \(s>p\), and \(s\ge7\). This makes the positive \(E_X/X\) dominate the possible negative \(E_s'/X_s\), since \(|E_s'|<JwT_s p S_j\) when \(E_s'<0\). Thus the total correction is positive in every case and the frozen integer cannot be zero.

2. **Frozen last gap.** Freeze both lower powers \(X,Y\) only. Put \(z=q-1\), and use the normalized exact cofactor values
\[
\mathcal H=G(P_p+X^{-1})(P_q+Y^{-1}),\quad
\mathcal S=Jwz(p-X^{-1})(q-Y^{-1}),\quad
W=pt BCw^2z^2 .
\]
Let starred quantities omit both inverse powers, and define \(g=D(W-\mathcal H)-\mathcal S,\ N=d\mathcal H+\mathcal S\). At a solution, \(g>0\) and \((r-1)g<N\). Indeed \(W=\mathcal H h_r(d)+\mathcal S S_r(d)\). Since \(h_r>1\) and \(D S_r>1\) this implies \(g>0\); direct substitution gives
\[
 g=\frac N{r-1}-\frac{\mathcal H+Z^{-1}((r-1)\mathcal S-\mathcal H)}{(r-1)^2}.
\]
This also applies with just the \(p\)-denominator cleared, retaining the exact \(q\)-factor. In the two-tail form the frozen integer \(g_*=D(W-\mathcal H_*)-\mathcal S_*\) cannot vanish. If it did, modulo \(q\) one would have \(q\mid BCD\). The \(X^{-1},Y^{-1},(XY)^{-1}\) coefficients of \(g-g_*\) are
\[
 Jqwz-DG P_q<-p q z,\quad Jpwz-DG P_p,\quad -DG-Jwz.
\]
The middle coefficient is negative if \(q\le2B\) or \(q\mid D\), using \(D\ge2,\ G>Jw\). Otherwise \(q>B\), \(q\nmid D\), and thus \(q\mid C\); then \(Y/X>q^{q-B}>Jw/q\) as above. The first negative coefficient dominates the possibly positive middle one (\(\le Jpwz\)). This would imply \(g<0\), contradiction. If just \(p\) is frozen, the gap correction is always negative because \(DG H(q^c)>Jw\sigma(q^c)\). These facts let us infer \(g>1/2\) as soon as a frozen gap error is below \(1/2\).

## Coarse exponent envelopes

The [resonance lemma](resonant-p-a.md) gives \(B\le t\) and \(q<2^{5p}\): its two \(q\) bounds are at most \(1+5p^3t^3\), and \(1+5p^3<2^{2p}\) for \(p\ge5\). Suppose \(X\ge2^{175p}\); in fact the intermediate bounds below only require \(X>2^{30p}\). Put \(K=t w^2B<2^{3p}\), let \(\lambda=(G/t)h_p(b)\), \(\nu=(J/t) S_p(b)\), \(\gamma=\lambda L_q\). We have \(\nu<2/B,\ p-1<\gamma<2p\). The numerator of
\[
 \gamma-p=\frac{G p(wB-1)q-pK(q-1)+Gq/X}{K(q-1)}
\]
before the correction is a nonzero multiple of \(p\) (odd minus even). As \(Gq/X<p/2\), this gives \(|\gamma-p|>p/(2K(q-1))\). Let \(M=H(2^ap^b)+\sigma(2^ap^b)\); from \(B\le2^p,\ G<2^{2p}\) and \(p^2<2^p\) we get \(\ell(M)<2^{2p}\), where \(\ell\) is binary bit length.

* If \(\gamma>p\), the lower bound \(p>\gamma(1-S_q(c)/q)\) gives \(C<4K<2^{4p}\). Prime-ray divisibility as in the [uniform logarithmic bound](uniform-last-two.md) yields \(q^{d-1}\le2M(c+2)q^c\), whence \(D<2^{4p+1}\).
* If \(\gamma<p\), put \(\delta=p-\gamma\), \(R=1+\lfloor2\gamma/\delta\rfloor<2^{9p}\). For \(r\le R\), the [uniform logarithmic bound](uniform-last-two.md) applies with \(k=2^{2p+1}\): its auxiliary \(K_0=3+\ell(2M(q+r+1))+\ell(r)<2^{2p}+18p+6<k\), and the bit length of its comparison right side is below \(2^{2p}+27p+10<k\), while \(q^k>2^k\). If \(r\mid2U(2^ap^b)\), then \(r\mid B\) and \(H(2^ap^b)/\sigma(2^ap^b)\ge (G/J)B/L_p>B\ge r\), making both residual linear coefficients positive, so nonvanishing still holds. Mutual divisibility bounds then give \(C,D<2^{4p}\); for example the bit length of their larger right side is at most \(2^{2p}+9p(k+1)+O(1)\), which is \(<2^{4p}-2\) for \(p\ge5\) (one may replace \(O(1)\) here by \(10\)).
* If \(r>R\), the normalized identity gives \(CD<2\nu L_q(1+1/R)/\delta<32tpq<2^{8p}\). Indeed \(r-1\ge R>2\gamma/\delta\) so the \(h\)-product is less than \(\gamma+\delta/2\), while \(S_q(c)S_r(d)<L_q(1+1/R)/(CD)\).

Consequently \(CD<2^{9p}\) in all cases.

## Two bounds for the last prime and four freeze regions

If \(Y\le2^{16p}\), clear the denominator for \(p\) only. The absolute \(p\)-gap correction is below \((2^{27p+1}+2^{18p+1})/X\), using \(D H(q^c)\le2 CD Y\), so \(g>1/2\). The cofactor \(P_p<p^2B<2^{2p}\) and \(N=d\mathcal H+\mathcal S<2^{29p+2}\) give \(r<2^{31p}\). If \(Y>2^{16p}\), use the double-frozen gap: its three coefficients are bounded respectively by \(2^{21p}+2^{11p+p}\), \(2^{13p}+2^{7p}\), and \(2^{11p}+2^{7p}\). Thus the error is below \(1/2\), and \(N<2^{23p+1}\) gives \(r<2^{25p}\). In particular \(r<2^{31p}\) always.

The following table bounds each contribution to the freeze error after clearing exactly the frozen denominators. Each entry in a numerator column is an upper bound on the base-two logarithm of the \(H\) term and the sigma term separately. Telescope the products, bounding each intermediate exact or frozen local factor by the inequalities at the top. A dash means that factor is retained.

| Conditions | Freeze | Numerator over \(X\) | Numerator over \(Y\) | Numerator over \(Z\) |
|---|---|---:|---:|---:|
| \(Y\le2^{64p}, Z\le2^{99p}\) | \(p\) | \(174p+2,\ 165p+2\) | • | • |
| \(Y\le2^{64p}, Z>2^{99p}\) | \(p,r\) | \(137p+1,\ 128p+1\) | • | \(77p+1,\ 97p+1\) |
| \(Y>2^{64p}, Z\le2^{38p}\) | \(p,q\) | \(59p+1,\ 50p+1\) | \(51p+1,\ 45p+1\) | • |
| \(Y>2^{64p}, Z>2^{38p}\) | \(p,q,r\) | \(71p,\ 62p\) | \(63p,\ 57p\) | \(23p,\ 37p\) |

For example, in the second row the \(p\)-contributions are at most \(G r^2 D H(q^c)\) and \(Jw(r-1)r\,\sigma(q^c)\) before division by \(X\), and the \(r\)-contributions at most \(G p^2B H(q^c)\) and \(Jw(r-1)p\,\sigma(q^c)\) before division by \(Z\). In the last two rows use the sharper \(r<2^{25p}\) if the \(r\)-factor was frozen. In every row the error sum is below 1 since \(X\ge2^{175p}\) and \(p\ge5\). This contradicts the nonvanishing frozen integer, proving the theorem.
