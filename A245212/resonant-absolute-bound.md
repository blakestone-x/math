# An eventual absolute bound in the resonant smallest-prime family

**Theorem.** There exists \(p_0\) such that for every prime \(p\ge p_0\), if \(2^{p-1}p^bq^cr^d\) satisfies \(H+\sigma=2U\) with \(p<q<r\) odd primes and \(b,c,d\ge1\), then \(b\le85\). The argument proves an eventual bound, not an explicit numerical threshold \(p_0\) and not a classification of the resonant family.

Use notation \(t=2^p,\ w=p-1,\ B=b+1,\ C=c+1,\ D=d+1,\ X=p^b,\ Y=q^c,\ Z=r^d\). For a base \(s\) with exponent \(e_s\), write \(T_s=s-1,\ E_s=e_s+1,\ X_s=s^{e_s},\ P_s=s(T_s E_s-1)\). All asymptotic bounds below are uniform over candidate solutions as \(p\to\infty\).

## Polynomial bounds on the other exponents

The [linear-log bound](resonant-linear-bound.md) gives \(b<175p/\log_2 p\), hence \(B=O(p/\log p)\). For \(p\ge11\) this implies \(B\le 2^{p-1}\): use \(175p/\log_2 p+1\le175p/3+1<2^{p-1}\). The [resonance lemma](resonant-p-a.md) then gives \(q-1<18wB\), so \(q=O(p^2)\). For \(M=H(2^{p-1}p^b)+\sigma(2^{p-1}p^b)\) one has \(\log M=O(p)\).

Put \(K=t w^2B,\ J_B=w(t-B)+1,\ G=wt+1,\ \gamma=(G/t)h_p(b)L_q,\ \nu=((t-1)/t)S_p(b)\). Direct substitution gives
\[
 \gamma-p=\frac{p(K-J_Bq)+Gq/X}{K(q-1)},\qquad
 K-J_Bq=tw(wB-q)+(wB-1)q .
\]
Since \(wB\) is even and \(q\) is odd, the first difference is nonzero. Its coefficient \(tw\) dominates the polynomial second term; \(Gq/X=o(ptw)\), since \(q=O(p^2/\log p)\) and \(X\ge p\). Therefore
\[
 |\gamma-p|\ \ge\ \frac{p}{4wB(q-1)}
\]
for all sufficiently large \(p\). Also \(p-1<\gamma<2p,\ \nu<2/B\).

* If \(\gamma>p\), then \(C<\gamma/((q-1)(\gamma-p))=O(p^2)\). Mutual divisibility gives \(q^{d-1}\le2M(c+2)q^c\), so \(D=O(p^2)\).
* If \(\gamma<p\), write \(\delta=p-\gamma\) and \(R=1+\lfloor2\gamma/\delta\rfloor=O(p^4)\). For \(r>R\), the \(h\)-product is below \(\gamma+\delta/2\), giving \(CD<4\nu L_q/\delta=O(q)=O(p^2)\). For \(r\le R\), the [logarithmic last-two bound](uniform-last-two.md) gives \(\min(c,d)<k=O(p)\): its auxiliary parameter \(K_0\) and the logarithm of its comparison right side are \(O(p)\) for \(k\) proportional to \(p\), whereas \(q^k\) grows faster. If \(r\mid2U(2^{p-1}p^b)\), then \(r\mid B\); the cofactor ratio \(H/\sigma\ge (wt+1)B/((t-1)L_p)>r\) ensures its top coefficient is nonzero, as in the linear-log bound. By mutual divisibility and \(\log_q R=O(1)\), both \(C,D=O(p)\) in the bounded case.

Thus uniformly \(C,D=O(p^2)\) and \(CD=O(p^4)\).

## Freeze the dyadic tail too

The dyadic cofactor is \(H/t=w+t^{-1}\), \(\sigma/t=1-t^{-1}\), \(2U/t=p\). Divide the equation by \(t\). A *dyadic freeze* means omitting \(t^{-1}\), in addition to any indicated odd freezes. After clearing the selected odd local denominators, let \(H^\#\) and \(S^\#\) be the resulting \(H\) and sigma products from the odd factors, without their dyadic multipliers. We always have \(H^\#>S^\#\): this holds for any retained factor since \(H(s^e)>\sigma(s^e)\), and for a frozen factor since \(P_s>T_s s\). The omitted dyadic contribution is therefore \(t^{-1}(H^\#-S^\#)>0\).

At a solution, the fully dyadic-frozen integer after any freeze including \(p\) is nonzero. For just the odd \(p\) freeze, its \(X^{-1}\) correction in the dyadic-frozen identity is \(w[H(q^c)H(r^d)-\sigma(q^c)\sigma(r^d)]>0\). If \(p\) and one other odd prime \(s\) are frozen, and \(j\) is retained, the \(X^{-1},X_s^{-1},(XX_s)^{-1}\) corrections before reintroducing the dyadic term have coefficients
\[
\begin{aligned}
 &w(P_sH_j-T_ssS_j)>\tfrac12 wT_ssS_j,\\
 &w(P_pH_j-T_spS_j),\\
 &w(H_j+T_s S_j)>0,
\end{aligned}
\]
where \(H_j=H(j^{e_j}), S_j=\sigma(j^{e_j})\). If the frozen integer were zero, reduction modulo \(s\) would force \(s\mid B E_s E_j\). For \(s\le2B\) the second coefficient is positive by \(wB-1\ge s-1\). If \(s>2B\) and \(s\mid E_j\), then \(H_j/S_j\ge E_j/L_j>s/2\), also making it positive. In the remaining case \(s\mid E_s\), so \(X_s/X>s^{s-B}>2p/s\), and the strictly positive first term dominates the possible negative second term. Thus the odd correction is positive in every case that could have given zero, and the dyadic correction is positive too. A zero frozen integer therefore contradicts the exact equation. Finally if all three odd tails are frozen, the integer divided by \(w\) is
\[
 P_pP_qP_r+pqr(q-1)(r-1)-p B C D\, w(q-1)^2(r-1)^2,
\]
which is odd.

## Polynomial recovery of the last prime

Suppose for contradiction \(b\ge86\), so \(X\ge p^{86}\). As in the [last-gap identity](resonant-linear-bound.md), write \(g=D(W-\mathcal H)-\mathcal S>0\), \(N=d\mathcal H+\mathcal S\) after clearing the chosen lower odd denominators and dividing by \(t\). Here \(\mathcal H,\mathcal S,W\) are the resulting exact cofactor values for \(H,\sigma,2U\), and \((r-1)g<N\). Removing \(t^{-1}\) from the gap has negative error in the sense \(g_{\rm exact}-g_{\rm dyadic\ frozen}=-t^{-1}(D H^\#-S^\#)<0\).

If just \(p\) is frozen as well as the dyadic tail, the additional \(X^{-1}\) contribution to the dyadic-frozen gap is \(w[-D H(q^c)+\sigma(q^c)]/X<0\); the frozen gap must be a positive integer. If \(p,q\) are both frozen as well, the gap is still nonzero. A zero would give \(q\mid BCD\) modulo \(q\). The \(X^{-1},Y^{-1},(XY)^{-1}\) coefficients of the correction to this doubly odd-frozen, but already dyadic-frozen, gap are
\[
 w(q(q-1)-D P_q)<-w q(q-1),\qquad
 w(p(q-1)-D P_p),\qquad -w(D+q-1).
\]
The middle term is negative if \(q\le2B\) or \(q\mid D\). Otherwise \(q\mid C\), so \(Y/X>q^{q-B}>p/q\), making the first term dominate a positive middle term. Since the dyadic correction is negative, a solution has no zero frozen gap.

If \(Y\le p^7\), freeze \(t,p\) in the gap and retain the \(q\)-factor. The \(X^{-1}\) error numerator is \(O(p^{12})\), since it is bounded by \(w(D H(q^c)+\sigma(q^c))=O(p\cdot CD\cdot Y)\), and the \(t^{-1}\) numerator is polynomial. Thus \(g>1/2\), and \(N=O(p^{15})\) by \(wP_p=O(p^4)\), \(d H(q^c)=O(CDY)\). We get \(r=O(p^{15})\).

If \(Y>p^7\), freeze \(t,p,q\) in the gap. The \(X^{-1}\) numerator is \(O(p^9)\), as \(D P_q=O(q^2CD)\). The \(Y^{-1}\) numerator is \(O(p^6)\) since \(D=O(p^2), P_p=O(p^3)\). The mixed and dyadic terms are negligible as well (their numerators are polynomial, with the mixed numerator \(O(p^3)\)). Again \(g>1/2\), and \(N=O(p^{12})\) as the largest term is of size \(wP_p q^2 CD\). Hence \(r=O(p^{12})\) in this branch and \(r=O(p^{15})\) globally.

## Finish by comparing the frozen equation to zero

In every row of the next table, also freeze the dyadic tail. Each exponent is an upper bound on the degree of \(p\) in the polynomial numerator of the indicated error; a dash means that odd factor is retained. Use the same telescoping estimates as in the [linear-log proof](resonant-linear-bound.md), now with \(G_0=w=O(p), J_0=1\), \(B=O(p), q=O(p^2), C,D=O(p^2), CD=O(p^4)\). In the last two rows \(r=O(p^{12})\); otherwise \(r=O(p^{15})\). The dyadic numerator is polynomial in every row because any retained powers are bounded by the stated polynomials.

| Conditions | Odd tails also frozen | Numerator of \(X^{-1}\) | Numerator of \(Y^{-1}\) | Numerator of \(Z^{-1}\) |
|---|---|---:|---:|---:|
| \(Y\le p^{31},\ Z\le p^{49}\) | \(p\) | 85 | • | • |
| \(Y\le p^{31},\ Z>p^{49}\) | \(p,r\) | 66 | • | 48 |
| \(Y>p^{31},\ Z\le p^{19}\) | \(p,q\) | 28 | 27 | • |
| \(Y>p^{31},\ Z>p^{19}\) | \(p,q,r\) | 33 | 30 | 18 |

For example the first coarse bound is \(w H(q^c)H(r^d)+w\sigma(q^c)\sigma(r^d)=O(p\cdot CD\cdot YZ)=O(p^{85})\). In the second row the \(p\)-error is \(O(wr^2CDY)=O(p^{66})\), the \(r\)-error at most \(O(wP_pCY+w(r-1)pY)=O(p^{48})\). In the last row the \(q\)-error uses \(D=O(p^2)\) separately: \(O(wp^2B r^2D+w(q-1)p r^2)=O(p^{30})\). These computations also bound cross terms by telescoping through the exact or frozen local factors before dividing by the respective powers.

Because \(X\ge p^{86}\) and the frozen-region thresholds strictly exceed each remaining numerator degree, the total discrepancy is \(o(1)\). The dyadic portion is likewise \(o(1)\) since its denominator is \(2^p\). This contradicts the nonzero frozen integer for large enough \(p\). \(\square\)
