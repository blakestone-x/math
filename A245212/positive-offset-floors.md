# Exact floors in the positive-offset top prefix

This separates the mixed crossing and the product floor for a family of first-prime prefixes. It extends the elementary part of the [one-below spacing lemma](one-below-spacing.md) and does not require \(a+1=p\) resonance or a finite prime search.

**Theorem.** Let \(p\ge29\) be an odd prime, \(a=p+j\) with \(j\ge1\), \(K=j+1\), and \(b_*=\lfloor p/K\rfloor\ge4\). At a proposed A245212 integer \(2^a p^b q^c r^d\), the first-prefix test \(H<W\) implies \(b\le b_*\), where \(H=H(2^a p^b)\) and \(W=2U(2^a p^b)\). At \(b=b_*\), put
\[
 w=p-1,\qquad B=b_*+1,\qquad \ell=p\bmod K,\qquad d=w\ell+K,\qquad N=(a+1)B w^2 .
\]
Writing \(S=\sigma(2^a p^{b_*})\) and \(\Delta=W-H\), one has \(\Delta>0\) and the strict intervals
\[
 \frac N d<\frac W\Delta<\frac{N+1}d,\qquad
 \frac{pw}d<\frac S\Delta<\frac{pw+1}d.
\]
In particular the exact mixed crossing has integer floor \(\lfloor N/d\rfloor\), never equals an integer, and fixes the sign of \(W-q\Delta\) for every integer \(q\). The necessary product bound is \(CD\ge1+\lfloor pw/d\rfloor\). These formulas hold without testing that a prime occurs next to the crossing.

**Proof.** Set \(t=2^{a+1},G=at+1,J=t-1,X=p^b\). The local divisor expressions give exactly
\[
 w^2\Delta=tX[ap-(j+1)(b+1)w]-p((b+1)w-1)X-G .
\]
Since \(2\le K\le p/4\), \(K\nmid p\) and \(1\le\ell<K<w\). At \(b=b_*\) the bracket is \(d=w\ell+K\); increasing \(b\) by one makes it at most \(K-w<0\). This proves the necessary exponent cut. At the last row set \(P=p(Bw-1)\), \(Z=P+G/X\); then
\[
 w^2\Delta=X(dt-Z),\qquad W/\Delta=Nt/(dt-Z).
\]

Here \(B\le(p+1)/2\), \(a+1<2p\), \(N<2p^3B\), \(P<p^2B\), and \(t\ge2^{p+2}\). Consequently
\[
 (N+1)\frac Pt
 <\frac{p^5(p+1)^2+p^2(p+1)}{2^{p+3}}<5.
\]
The last strict bound is an integer check at 29, and both fractions decrease for larger integers since the numerator grows by a factor at most \((30/29)^7<2\) at one step. Further,
\[
 (N+1)\frac{G}{tX}
 <\frac{(2p^3 B+1)2p}{p^{B-1}}
 \le 20+\frac2{p^3}<21
\]
because \(B\ge5\) and \((B+1)/B<p\). Thus \((N+1)Z<26t<dt\), since \(d\ge p+1\ge30\). This proves positivity and \(0<W/\Delta-N/d=N Z/[d(dt-Z)]<1/d\).

For the other ratio, exact subtraction gives
\[
 \frac S\Delta-\frac{pw}{d}
 =\frac{w[p(P-d)+(pG-dJ)/X]}{d(dt-Z)}.
\]
It is positive: \(P>p^2>d\) and \(pG-dJ=t(pa-d)+p+d>0\), with \(pa-d=K B w\). Its numerator before division is \(pw(Z-d)-dJw/X<pw Z\le NZ\), so it is less than \(1/d\). The strict errors cannot reach the next integer beyond a rational with denominator \(d\), proving the exact floors. Finally the normalized local terms strictly exceed their constant terms, so any solution has \(1>H/W+S/(WCD)\), or \(CD>S/\Delta\).

At \(a=32,p=29,b_*=7\), the integer crossing floor is 6,468 and the product floor is 26; at \(p=31,b_*=15\), the corresponding floors are 14,850 and 30. Both pairs of strict intervals are asserted in the [exact a=32 checker](verify_v2_thirtytwo_three_odd_primes.js). Independent parity conditions may strengthen the product floors.
