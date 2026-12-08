# Prime-top prefix spacing at \(a=p\)

For an odd prime \(p\ge29\) put \(a=p,\ A=p+1,\ t=2^{p+1},\ G=pt+1,\ J=t-1,\ w=p-1\). Let \(H=H(2^p p^b)\), \(S=\sigma(2^p p^b)\) and \(W=2U(2^p p^b)\). Write \(B=b+1,\ X=p^b,\ \Delta=W-H\).

**Lemma.** The necessary prefix inequality \(\Delta>0\) limits \(b\le p\), and \(b=p\) does satisfy \(\Delta>0\). At the top row \(b=p\),
\[
 p(p-1)<\frac S\Delta<p(p-1)+\frac1{50}.
\]
In particular \(CD\ge p(p-1)+1\) for every solution in this row. Moreover, for every prime \(p\ge37\),
\[
 (p^2-1)^2<\frac W\Delta<(p^2-1)^2+\frac12 .
\]
This latter estimate gives an exact parity-separated crossing for the two mixed branches at large top primes, distinct from the \(a+1=p\) resonance.

**Proof.** Direct multiplication of \(S(p^b)=(pX-1)/w\) and \(H(p^b)=(pBX-S(p^b))/w\) gives
\[
 w^2\Delta=tX(p^2-Bw)-p(Bw-1)X-G.
\]
If \(B\ge p+2\), the first term is negative and the others are negative. At \(B=p+1\), put \(Z=p(p^2-2)+G/X\). Then \(w^2\Delta=X(t-Z)\). Since \(G/X<1\) at \(p\ge29\), one has \(0<Z<p^3<t\), proving positivity. (For example \(p^{p-1}\ge4^{p-1}>2^{p+1}+1\).) The sigma ratio satisfies
\[
 \frac S\Delta-pw=\frac{pw(Z-1)-Jw/X}{t-Z}.
\]
The numerator is positive since \(Jw<G<X\) and \(Z>2\). The fraction is strictly below \(p^5/(2^{p+1}-p^3)<1/50\): check \(p=29\) by multiplication, and the denominator more than doubles while the numerator less than doubles as the integer \(p\) increases. The product lower bound follows from the necessary \(CD>S/\Delta\), which itself follows from the positive penultimate tails of the [strict vertex inequality](v2-eleven-high.md). Finally
\[
 \frac W\Delta-(p^2-1)^2
 =\frac{(p^2-1)^2 Z}{t-Z}
 <\frac{p^7}{2^{p+1}-p^3}<\frac12
\]
at \(p\ge37\), again by exact multiplication at 37 and the same monotonicity. The ratios \( ((p+1)/p)^5\) for \(p\ge29\) and \( ((p+1)/p)^7\) for \(p\ge37\) are both less than 2, as needed.
