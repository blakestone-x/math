# Eventual exclusion of the resonant smallest-prime family

**Theorem.** There is \(p_0\) such that, for every prime \(p\ge p_0\), no number \(2^{p-1}p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) satisfies \(H+\sigma=2U\). Thus only finitely many resonant \(p=a+1\) can arise in the exactly-three-odd-prime class. This proof does not evaluate a numerical value of \(p_0\), and does not address nonresonant smallest primes.

Use \(t=2^p,\ w=p-1,\ B=b+1,\ C=c+1,\ D=d+1,\ X=p^b,\ Y=q^c,\ Z=r^d\). For an odd base \(s\) with exponent \(e_s\), put \(T_s=s-1,\ E_s=e_s+1,\ P_s=s(T_s E_s-1),\ X_s=s^{e_s}\). By the [eventual absolute exponent bound](resonant-absolute-bound.md), \(B\le86\), so \(X\le p^{85}\), \(H_p=H(p^b)=O(p^{85})\) and \(S_p=\sigma(p^b)=O(p^{85})\). The [resonance lemma](resonant-p-a.md) now gives \(q=O(p)\). Also \(C,D=O(p^2)\) and \(CD=O(p^4)\) by the polynomial exponent bounds in the absolute bound proof. All \(O\)-constants are uniform over candidate solutions.

We divide the divisorial equation by \(t\), and, for any odd factors to be frozen, multiply by their squared local denominator divided by their prime power. On a frozen odd factor, the exact \(H,\sigma\) factors are then
\[
 P_s+X_s^{-1},\qquad T_s(s-X_s^{-1}),
\]
and freezing it omits its inverse-power terms. The odd prime \(p\) is **never frozen in this proof**. Let \(H^\#,S^\#\) be the odd products after clearing the chosen lower denominators but before any freezing. Normalize the dyadic cofactor by \(t\), so its \(H,\sigma,2U\) factors become \(w+t^{-1},1-t^{-1},p\). The exact equation is its dyadic-frozen version plus \(t^{-1}(H^\#-S^\#)\). On each retained odd factor \(H(s^e)\ge2\sigma(s^e)-1>\tfrac32\sigma(s^e)\) for \(e\ge1\), so the \(t^{-1}\) contribution is \(>H^\#/(3t)\).

## Nonzero frozen identities with \(p\) retained

After freezing the dyadic tail, freeze any subset of \(q,r\). At a solution the resulting integer is nonzero. If neither \(q\) nor \(r\) is frozen, this follows immediately from the strictly positive dyadic correction. Otherwise suppose that integer were zero. For each frozen odd base \(s\in\{q,r\}\), reduce modulo \(s\). The frozen \(H\) and sigma terms are divisible by \(s\), and the target leaves \(s\mid BCD\), since the retained primes and their powers and the squared frozen local denominators are units modulo \(s\). For large \(p\), \(s>B\), so \(s\mid E_s E_j\), where \(j\) denotes the other prime of \(q,r\).

If only \(s\) is frozen, its inverse-power coefficient in the dyadic-frozen equation is
\[
 wH_pH(j^{e_j})-T_s S_p \sigma(j^{e_j}).
\]
It is positive when \(s\mid E_j\), using \(H(j^{e_j})/\sigma(j^{e_j})\ge E_j/L_j>s/2\) and \(w\ge4\). If both \(s,j\) are frozen, the single \(s\)-tail coefficient becomes \(w H_p P_j-T_sT_j j S_p\), which is positive when \(s\mid E_j\) since \(P_j/(T_j j)=E_j-1/T_j>s-1\). The mixed coefficient \(w H_p+T_sT_j S_p\) is positive.

In both cases, a negative coefficient for the tail of \(s\) has absolute magnitude at most \(H^\#/s\): compare its sigma term with the exact \(H^\#\), using \(P_v\ge T_v v\) for every odd factor whose denominator was cleared. A negative coefficient is possible only if \(s\mid E_s\) and therefore \(X_s\ge s^{s-1}\ge p^{p-1}\). Thus the total negative contribution of odd tails is at most \(2H^\#/p^p\), dominated by the positive dyadic correction \(H^\#/(3t)\). The exact equation cannot then be zero, contradiction.

## Polynomial last-prime bound retaining \(p\)

Use the [last-gap identity](resonant-linear-bound.md): after dividing by \(t\) and clearing either no odd denominator or just that of \(q\), let \(\mathcal H,\mathcal S,W\) denote the exact scaled cofactor quantities for \(2^{p-1}p^bq^c\). Then
\[
 g=D(W-\mathcal H)-\mathcal S>0,\qquad (r-1)g<N=d\mathcal H+\mathcal S.
\]
The dyadic correction to \(g\) is negative: \(-t^{-1}(D H^\#-S^\#)\), now with the odd cofactor products over \(p,q\).

If \(Y\le p^{100}\), freeze only the dyadic tail in the gap. The frozen gap is a positive integer, since the exact gap is positive and its correction negative. The correction has magnitude \(O(p^{189}/t)=o(1)\), using \(D H_p H(q^c)=O(p^{85} C D Y)\). Thus \(g>1/2\) and \(r=O(N)=O(p^{190})\).

If \(Y>p^{100}\), freeze \(q\) as well in the gap. The frozen gap cannot vanish: modulo \(q\), such vanishing would imply \(q\mid BCD\) and hence \(q\mid C\) or \(q\mid D\). The inverse-\(Y\) coefficient prior to reinstating the dyadic term is \((q-1)S_p-D w H_p\), negative if \(q\mid D\). If \(q\mid C\), then \(Y\ge q^{q-1}\). The possible positive odd contribution is at most \(H^\#/(qY)\), while the negative dyadic correction has magnitude at least \(H^\#/t\) because \(D\ge2,\ H^\#>S^\#\). Therefore a zero frozen gap would imply \(g<0\), a contradiction. The inverse-\(Y\) coefficient has size \(O(p^{88})\), the dyadic coefficient is polynomial, and these corrections are \(o(1)\). We again get \(g>1/2\), and \(N=O(w H_p q^2 CD)=O(p^{92})\). In particular \(r=O(p^{190})\) in both branches.

## Contradiction in all power regimes

Set \(L=p^{500},\ M=p^{1000}\). Continue to retain \(p^b\). Always freeze \(t^{-1}\).

* If \(Y,Z>L\), freeze \(q,r\) too. With the just-proved \(r=O(p^{190})\), all three inverse-tail numerator coefficients in the dyadic-frozen equation are \(O(p^{468})\): the largest is \(wH_p P_r=O(p^{1+85+380+2})\). Thus the odd-tail correction is \(o(1)\).
* If at least one of \(Y,Z\) is \(\le L\) and the other is \(>M\), freeze only the large odd factor. Its inverse-tail coefficient is at most \(O(p^{775})\), because the retained odd factor has power at most \(p^{500}\), exponent plus one \(O(p^2)\), and the frozen base is \(O(p^{190})\). Dividing by the large power gives \(o(1)\).
* In the remaining regime both \(Y,Z\le M\). Retain both odd factors, so there is no odd-tail error.

In every regime the reinstated dyadic numerator \(H^\#-S^\#\) is polynomial in \(p\): retained powers are at most \(M\), while frozen local factors are bounded by \(s^2E_s\) and all bases and exponent factors are now polynomially bounded. Therefore the dyadic discrepancy is also \(o(1)\). The exact equation is zero and the integer obtained by freezing is nonzero, impossible for large enough \(p\). \(\square\)
