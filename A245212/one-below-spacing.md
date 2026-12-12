# Prefix spacing one below the dyadic exponent

Let \(p\ge29\) be an odd prime and \(a=p+1\). Put \(A=p+2,\ t=2^{p+2},\ w=p-1,\ G=(p+1)t+1,\ J=t-1\). At \(m=2^{p+1}p^b\), use \(H=H(m),S=\sigma(m),W=2U(m)\), and \(\Delta=W-H\). This is the first lower-prime row below \(p=a\), distinct from the resonance \(p=a+1\).

**Lemma.** The necessary \(\Delta>0\) implies \(b\le(p-1)/2\). At that last row set \(K=(p+2)(p-1)^2/2\). Then \(\Delta>0\) and
\[
 p-2+\frac{2}{p+1}<\frac S\Delta<p-2+\frac{3}{p+1},\qquad
 K<\frac W\Delta<K+\frac1{100}.
\]
Thus \(CD=(c+1)(d+1)\ge p-1\) in every solution of [A245212](https://oeis.org/A245212), and the mixed split for odd \(q\) is exactly at the even integer \(K\): positive for \(q\le K-1\), negative for \(q\ge K+1\). In particular, there is no zero mixed gap.

**Proof.** With \(B=b+1\), \(X=p^b\), exact prime-power multiplication gives
\[
 w^2\Delta=tX[p(p+1)-2Bw]-p(Bw-1)X-G.
\]
At \(B\ge(p+3)/2\) the bracket is at most \(3-p<0\). At \(B=(p+1)/2\), write
\[
 Z=\frac{p(p^2-3)/2+G/X}{p+1}.
\]
Since \(G/X<1\) (use \(X\ge16^{(p-1)/2}=2^{2p-2}\), \(p+1<2^{p-5}\)), one has \(2<Z<p^2/2<t\). Now \(w^2\Delta=(p+1)X(t-Z)\), giving positivity, and \(W/\Delta=Kt/(t-Z)\). Since \(K<p^3/2\),
\[
 0<W/\Delta-K<\frac{p^5}{4t-2p^2}<\frac1{100}.
\]
At \(p=29\) the last comparison is exact by multiplication; for larger integers the denominator more than doubles while the numerator less than doubles.

For \(L=pw/(p+1)=p-2+2/(p+1)\),
\[
 \frac{S}{\Delta}-L
 =\frac{L(Z-1)-Jw/((p+1)X)}{t-Z}.
\]
The numerator is positive since \(Jw<G<X\) and \(Z>2\). The right side is below \(p^3/(2t-p^2)<1/(p+1)\), again by comparison at 29 and monotonic decrease of \(p^3(p+1)/(2t-p^2)\). Finally the equality strictly exceeds its local constant terms \(H/W+S/(WCD)\), since \(h_q,h_r>1\) and \(S_q>1/C,S_r>1/D\); hence \(CD>S/\Delta\). The sign partition follows from parity of \(K\).

For example at \(a=30,p=29,b=14\), one has \(K=12152\) and \(CD\ge28\), both enforced by the exact support replay. In the positive branch the usual bound on \(C\) is less than \(K(p+2)/(p+1)\). In the bounded negative branch the ordinary twice-gap last-prime cap is below \(1+200K(K+1)/99\). These follow by substituting the nearest allowed odd endpoint into the positive or negative mixed denominator; neither asserts that the negative late branch is absent.
