# Effective exclusion above \(p=65536\) in the resonant three-prime family

**Theorem.** Suppose \(p=a+1\) is an odd prime and \(n=2^a p^b q^c r^d\), where \(p<q<r\) are odd primes and all three odd exponents are positive. If \(H(n)+\sigma(n)=2U(n)\), then
\[
 p<65536.
\]
This gives an explicit cutoff in the smallest prime for the entire resonant class, not a classification below the cutoff. No large-prime search is used. In conjunction with the [fixed-dyadic-exponent finite reduction](three-odd-prime.md), it makes the whole resonant class an explicitly finite family.

We make the polynomial bounds in the [absolute exponent proof](resonant-absolute-bound.md) and the [eventual resonance proof](resonant-eventual-exclusion.md) numerical. For a contradiction assume \(p\ge2^{16}\). Put \(t=2^p,\ w=p-1,\ B=b+1,\ C=c+1,\ D=d+1,\ X=p^b,\ Y=q^c,\ Z=r^d\), and \(P_s=s((s-1)(e_s+1)-1)\) for any odd local factor \(s^{e_s}\). Then \(t>p^{4000}\), since \(p/\log_2 p\) is increasing and equals 4096 at \(p=2^{16}\). We can also use \(\log_2 p<p/1000\).

## Explicit bounds before freezing

By the [linear-log bound](resonant-linear-bound.md), \(X<2^{175p}\), whence \(B<11p< p^2\) and \(B\le t/2\). Consequently the [resonance lemma](resonant-p-a.md) yields \(q-1<18w B\) and \(q<p^3\). The exact prefix \(m=2^{p-1}p^b\) has \(M=H(m)+\sigma(m)<2^{180p}\): \(M<4pB t X\) suffices.

Let \(\lambda=((wt+1)/t)h_p(b)\), \(\nu=((t-1)/t)S_p(b)\), \(\gamma=\lambda L_q\), \(K=t w^2 B\), \(J_B=w(t-B)+1\). Then
\[
 \gamma-p=\frac{p(K-J_Bq)+(wt+1)q/X}{K(q-1)},\qquad
 K-J_Bq=tw(wB-q)+(wB-1)q.
\]
The integer \(wB-q\) is odd and nonzero. The second term in \(K-J_Bq\) is \(<p^6<tw/4\). Also \(B/X\le2/p\) for \(b\ge1\), so \((wt+1)q/X<74tw<ptw/4\). Thus \(|\gamma-p|>p/(4wB(q-1))\), with \(\gamma<2p\), \(\nu<2/B\).

* If \(\gamma>p\), \(C<8wB<p^3\), and the usual prime-ray divisibility \(q^{d-1}\le2M(c+2)q^c\) gives \(D<p^4\).
* If \(\gamma<p\), set \(\delta=p-\gamma\) and \(R=1+\lfloor2\gamma/\delta\rfloor<p^6\). For \(r>R\), the late-ray estimate \(CD<4\nu L_q/\delta\) gives \(CD<64wq/p<p^4\). For \(r\le R\), use the [uniform last-two-exponent bound](uniform-last-two.md) with \(k=400p\). Its auxiliary \(K_0<181p\) from \(M<2^{180p}\) and \(q,r<p^6\), so \((K_0+1)(k+1)<p^4\). The comparison right side is below \(2^{180p}p^{12}\cdot4p^6<2^{181p}<q^k\). If \(r\mid2U(m)\), then \(r\mid B\) and \(H(m)/\sigma(m)>B\ge r\) as in the linear-log proof, making both linear residual terms positive, so the nonvanishing requirement still holds. Thus one of \(c,d\) is less than \(k\). When \(d<k\), the other divisibility gives \(q^c\le2M(q+k+1)R^{k-1}\), so \(c<2413p+10\). When \(c<k\), \(r^d\le2M(r+k+1)q^c\) gives \(d<413p+10\). Both bounds imply \(C,D<p^2\).

In every case we may use \(C,D<p^4,\ CD<p^8,\ q<p^3\).

## First force \(b\le199\)

Assume \(X\ge p^{200}\). Divide by \(t\), and always freeze the dyadic correction \(t^{-1}\) and the \(p\)-tail \(X^{-1}\). Use the [nonzero frozen identity and last-gap lemmas with \(p\) frozen](resonant-absolute-bound.md). These are symbolic sign proofs: their validity does not require an asymptotic threshold. In particular the dyadic gap correction is negative, the single \(p\)-gap correction is negative, and a doubly odd-frozen zero gap is incompatible with its exact sign. A nonzero gap with error \(<1/2\) is a positive integer approximation to the true \(g\), and \((r-1)g<N\).

* If \(Y\le p^{20}\), retain the \(q\)-factor in the gap. Its \(X^{-1}\) coefficient has magnitude \(<4p^{29}\), the \(t^{-1}\) coefficient \(<4p^{32}\), using \(D H(q^c)\le2CDY\) and \(P_p+X^{-1}<p^2B\). Thus \(g>1/2\), \(N<4p^{33}\), giving \(r<p^{36}\).
* If \(Y>p^{20}\), freeze \(q\) too in the gap. Magnitudes of the \(X^{-1},Y^{-1},(XY)^{-1},t^{-1}\) coefficients are respectively less than \(2p^{15},2p^9,2p^5,2p^{18}\), by \(P_q+Y^{-1}<q^2 C\), \(P_p+X^{-1}<p^2B\). Again \(g>1/2\), \(N<2p^{19}\), giving \(r<p^{21}\).

To check the identity itself, the following table uses the same denominators as the [abstract freeze argument](resonant-absolute-bound.md). Each entry \(e\) means the relevant *absolute numerator* is bounded by \(8p^e\); omitted tail columns are retained. The \(t^{-1}\) numerator uses the exact scaled odd factors; all odd discrepancies are evaluated first with \(t^{-1}\) removed, telescoping the local products.

| Conditions | Frozen odd factors | \(X^{-1}\) degree | \(Y^{-1}\) degree | \(Z^{-1}\) degree | \(t^{-1}\) degree |
|---|---|---:|---:|---:|---:|
| \(Y\le p^{60},\,Z\le p^{100}\) | \(p\) | 169 | • | • | 172 |
| \(Y\le p^{60},\,Z>p^{100}\) | \(p,r\) | 141 | • | 98 | 144 |
| \(Y>p^{60},\,Z\le p^{40}\) | \(p,q\) | 55 | 49 | • | 58 |
| \(Y>p^{60},\,Z>p^{40}\) | \(p,q,r\) | 57 | 51 | 29 | 60 |

For example the first odd numerator is bounded by \(w H(q^c)H(r^d)+w \sigma(q^c)\sigma(r^d)\le8p\cdot CD\cdot YZ\). In the second row the \(r\)-tail numerator is bounded by \(w p^2 B H(q^c)+w p(r-1)\sigma(q^c)\), with \(r<p^{36}\). In the last row the \(q\)-tail coefficient is bounded by \(w p^2 B r^2D+w(q-1)pr^2\), using \(r<p^{21}\). For every exact or frozen normalized odd factor we use \(H\le s^2 E_s\) and scaled sigma \(\le s^2\); if it is retained, \(H\le2E_sX_s\) and sigma \(\le2X_s\). These give the other entries directly. The smallest spare degree after division by the appropriate power is 2, so every error sum is less than \(32p^{-2}<1\). This contradicts the nonzero frozen integer. Thus \(b\le199\).

## Retain \(p\) and exclude the remaining rows simultaneously

Now \(H_p,\sigma_p<p^{200}\), \(B\le200\), \(q<18w B+1<p^2\). The polynomial bounds on \(C,D,CD\) remain valid. Always retain \(p\) exactly. The [nonzero symbolic freeze and last-gap arguments retaining \(p\)](resonant-eventual-exclusion.md) apply with \(B\le200\): they use only that \(q,r>B\) in the reduction modulo the frozen base, and \(p^p>6t\) to dominate any negative odd-tail term by the positive dyadic correction. The last-gap variant with \(q\) frozen requires just \(q>B,\ q^{q-1}>t\) and \(D\ge2\), all satisfied.

If \(Y\le p^{220}\), freeze the dyadic tail only in the gap. Its coefficient is \(<4p^{428}\), and \(N<4p^{429}\) by \(dH_pH(q^c)\le2p^{200}CDY\) and the divided dyadic multiplier below \(p\). Thus \(g>1/2\) and \(r<p^{431}\). If \(Y>p^{220}\), freeze both the dyadic and \(q\) tails in the gap. The \(Y^{-1}\) coefficient \((q-1)\sigma_p-D w H_p\) has magnitude \(<2p^{205}\), and the dyadic coefficient is \(<2p^{212}\); \(N<2p^{213}\). Again \(g>1/2\) and \(r<p^{215}\), so \(r<p^{431}\) overall.

In the normalized identity, separate three cases:
* If \(Y,Z>p^{1100}\), freeze \(q,r\) as well as the dyadic tail. Every odd-tail numerator is bounded by \(2p^{1067}\): the largest \(H\) contribution is \(w H_p P_r< p^{1+200+862+4}\), and the sigma contribution is \(<p^{200+2+862}\).
* If one of \(Y,Z\) is at most \(p^{1100}\) and the other exceeds \(p^{1800}\), freeze just the larger odd power as well as the dyadic tail. Its odd-tail numerator is \(<4p^{1731}\), since the retained odd power is at most \(p^{1100}\), its exponent factor at most \(p^4\), and a frozen base at most \(p^{431}\).
* Otherwise retain \(q,r\) both, so there is no odd-tail error and \(Y,Z\le p^{1800}\).

For all three cases the exact \(t^{-1}\) numerator has magnitude \(<8p^{3808}\). Indeed, retaining both would give \(H_p H(q^c)H(r^d)<4p^{200+8+3600}\); in either other case the normalized frozen factors have strictly smaller polynomial degrees than this upper bound. Since \(t>p^{4000}\), this dyadic error and all the odd errors have sum below 1. Yet the selected frozen integer is nonzero. The contradiction completes the proof. \(\square\)
