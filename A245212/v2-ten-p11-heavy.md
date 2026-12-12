# Dyadic exponent ten: the resonant smallest prime 11 has \(b<385\)

**Theorem.** If \(1024\cdot 11^b q^c r^d\) satisfies \(H+\sigma=2U\) with \(11<q<r\) distinct odd primes, then \(b\le384\). This excludes all \(1,663\) exponent rows \(385\le b\le2047\) without enumerating either larger prime or their exponents. It is not a full \(v_2(n)=10\) certificate.

Use all notation and the two nonvanishing lemmas in the [general resonant exponent bound](resonant-linear-bound.md), now with \(p=A=11,\ G=20481,\ J=2047,\ t=2048,\ w=10\). Suppose \(b\ge385\), so \(X=11^b>2^{1283}\): \(11^3>2^{10}\) and \(11>2^3\). From the [resonance lemma](resonant-p-a.md), \(B\le2048\), \(D_0\le20471\), and
\[
 q<1+5\cdot 2048\cdot100\cdot2048\cdot20471<2^{46}.
\]
The same \(q\) bound covers the small-\(B\) regime. Put \(K=2048\cdot100 B\le419430400<2^{29}\), and \(\gamma=(G/t)h_{11}(b)L_q<12\). The integer in the numerator of \(\gamma-11\) before the tiny positive \(Gq/X\) correction is a nonzero multiple of 11. Since \(Gq/X<1\), the negative gap \(\delta=11-\gamma\) is greater than \(5/[K(q-1)]\), and the positive gap \(\gamma-11\) is greater than \(11/[K(q-1)]\). Also \(M=H(1024\cdot11^b)+\sigma(1024\cdot11^b)<2^{8230}\) by \(b\le2047\), \(11<16\).

* If \(\gamma>11\), \(C<12K/11<2^{29}\). From \(q^{d-1}\le2M(c+2)q^c\) obtain \(D<2^{30}\).
* If \(\gamma<11\), take \(R=1+\lfloor2\gamma/\delta\rfloor<2^{78}\). With \(r\le R\), apply the [uniform bound](uniform-last-two.md) with \(k=3000\). Its auxiliary \(K_0<2^{14}\), and its comparison right side is \(<2^{8466}\), while \(q^{3000}>2^{9000}\). The exceptional \(r\mid2U\) also has nonzero top coefficient by the \(H/\sigma>r\) argument in the general note. Mutual divisibility then gives \(C,D<2^{17}\).
* If \(\gamma<11,\ r>R\), the \(h\)-term is less than \(\gamma+\delta/2\). Hence \(CD<2\nu L_q(1+1/R)/\delta<2Kq/B<2^{19}q<2^{65}\), since \(\nu<2/B\), \(L_q\le13/12\), \(1+1/R\le2\).

Thus \(CD<2^{65}\) in all branches.

## Last-prime bounds

If \(Y\le2^{100}\), clear the \(p\)-denominator only. The absolute gap correction is below \((2^{181}+2^{116})/X\) because \(D H(q^c)\le2CDY\) and \(\sigma(q^c)<2Y\). Its sign is negative, so \(g>1/2\). With \(P_p<2^{18}\) the numerator is \(N<2^{200}\), giving \(r<2^{202}\).

If \(Y>2^{100}\), clear both \(p,q\) denominators. The absolute gap-error coefficient bounds at \(X^{-1},Y^{-1},(XY)^{-1}\) are respectively \(2^{172}+2^{107},2^{98}+2^{65},2^{80}+2^{61}\). Thus the gap correction is below \(1/2\); the frozen gap cannot vanish by the general lemma, so \(g>1/2\). Here \(N<2^{191}\) using \(P_q<q^2 C\), \(dC<CD<2^{65}\), and \(q<2^{46}\). Hence \(r<2^{193}\) in this case. In particular \(r<2^{202}\) globally.

## Uniform tail contradiction

The next table bounds each contribution to the freeze error by the indicated numerator pair divided by its own power. Entries are upper bounds on logarithms to base two of the \(H\) and sigma numerators separately; intermediate factors are bounded as in the general note. In the last cell only, the sigma bound is \(2^{111}r\) before division by \(Z\).

| Conditions | Freeze | Numerator over \(X\) | Numerator over \(Y\) | Numerator over \(Z\) |
|---|---|---:|---:|---:|
| \(Y\le2^{487}, Z\le2^{712}\) | \(p\) | \(1281,\ 1216\) | • | • |
| \(Y\le2^{487}, Z>2^{712}\) | \(p,r\) | \(972,\ 907\) | • | \(586,\ 709\) |
| \(Y>2^{487}, Z\le2^{226}\) | \(p,q\) | \(399,\ 334\) | \(325,\ 292\) | • |
| \(Y>2^{487}, Z>2^{226}\) | \(p,q,r\) | \(558,\ 493\) | \(484,\ 451\) | \(190,\ 111+\log_2 r\) |

For instance, the first row bounds \(G H(q^c)H(r^d)<2^{15+2+65+487+712}=2^{1281}\) and \(Jw\sigma(q^c)\sigma(r^d)<2^{11+4+2+487+712}=2^{1216}\). In the final row, since \(r<2^{193}\) and \(Z>2^{226}\), one has \(d\ge2\). Thus \(2^{111}r/Z\le2^{111}/\sqrt Z<2^{-2}\), while the \(q\)-tail contributes at most \(2^{-3}+2^{-36}\). All four rows have total discrepancy below 1 because \(X>2^{1283}\). The frozen integer is nonzero by the resonant nonvanishing lemma, a contradiction. \(\square\)
