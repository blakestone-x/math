# Dyadic exponent seventeen: high-\(q\) fringe at \(p=b=17\)

**Theorem.** No \(131072\cdot17^{17}q^cr^d\) with distinct odd primes \(q<r,\ q\ge338{,}066,\ c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). The last-prime search is reduced to a fringe of at most 129 integers per ordered exponent factorization; the cap of 55,768,953 is not scanned wholesale.

For \(m=131072\cdot17^{17}\) write \(H_0=H(m), S_0=\sigma(m), U_0=U(m)\), \(\lambda=H_0/(2U_0),\nu=S_0/(2U_0)\). With \(C=c+1,\ D=d+1,\ F=CD\), the exact penultimate-prime requirements of the [high-\(q\) method](v2-eleven-high.md) give \(q\le55{,}768{,}953,\ F\ge278\). The first integer \(q_0\) for which \(\lambda L_{q_0}^2\le1-(1-\lambda)/2\) is \(338{,}066\); at \(q\ge q_0\), the required \((\lambda+\nu/F)L_{q_0}^2>1\) gives \(F\le554\).

At fixed \(C,D\) let \(g=1-\lambda-\nu/F>0,\ n=\lambda c/C+\nu/F,\ q_*=n/g\). The \(q\)-tail lies between \(n/q\) and \(n/(q-1)\), as its first coefficient is \(n\) and every later coefficient is nonnegative and at most \(n\). Consequently \(q\ge q_*\). The remaining gap is at least \(g(q-1-q_*)/(q-1)\), whereas the \(r\)-tail is below \(1/(r-1)\). Since \(\lambda>0.98\), \(n>0.49\), so \(q-1-q_*\ge128\) gives
\[
 r-1<q(q-1)/(128n)<q(q-1)/60,\qquad r\le q^2/32 .
\]
We exclude this region without scanning \(r\).

The exact \(H_0<2^{96}\) is odd, \(S_0<2^{88}\) is even, and \(2U_0\) has only prime factors \(2,3,17\). Use the [usual local tail-normalization](v2-eleven-high.md).

* If \(c,d\ge10\), then \(C,D\le554/11<2^6\). Freeze the two odd \(q,r\) tails while retaining \(17^{17}\); the frozen integer is odd. Its \(q\)-tail error is at most
\[
 (2^{102}r^2+2^{88}qr^2)/q^c <2^{-16}+2^{-12}
\]
using \(r\le q^2/32,\ q>2^{18}\). Its \(r\)-error is at most \((2^{102}q^2+2^{88}q^2r)/r^d<2^{-42}+2^{-38}\). This contradicts nonzero integrality.
* If \(c\le9\), then \(d\ge27\). Freeze only \(r\). The sole error is at most \((2^{101}q^c+2^{89}r q^c)/r^d<1\), using \(H(q^c)\le2Cq^c\), \(\sigma(q^c)<2q^c\). A zero frozen integer would force \(r\mid2U_0CD\) modulo \(r\), impossible as \(r>554\) and \(r\nmid2U_0\).
* If \(d\le9\), then \(c\ge27\). Freeze only \(q\). Using the full \(r^d\le r^9\le q^{18}/2^{45}\) gives error \((2^{101}+2^{89}q)r^d/q^c<2^{-106}+2^{-100}<1\). Modulo \(q\), a zero frozen integer similarly forces \(q\mid2U_0CD\), impossible.

Thus only the integer fringe \(\lceil q_*\rceil\le q\le\lceil q_*+129\rceil-1\) needs exact testing, intersected with the high region and upper sign. The [checker](verify_v2_seventeen_high.js) sieves each interval using primes through 9000 and recovers a unique last base by the [exact ceiling](v2-eleven-high.md). The asserted counters are 1,431 ordered factorizations, 384 nonempty fringes, 49,536 fringe integers, 3,663 prime tuples, 3,642 positive last gaps, and 1,843 ordered odd last-base candidates. None passes the necessary divisibility \(r\mid H(mq^c)+\sigma(mq^c)\), so there is no equality.
