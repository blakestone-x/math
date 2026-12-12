# Dyadic exponent nineteen: a two-integer high fringe at \(p=b=19\)

**Theorem.** No \(524288\cdot19^{19}q^cr^d\) with distinct odd primes \(q<r\), \(q\ge521{,}792\), \(c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212). In the complete analytic domain each ordered exponent factorization needs at most two consecutive integers, and hence at most one odd prime, tested for \(q\).

Put \(m=524288\cdot19^{19}\), \(H=H(m)\), \(S=\sigma(m)\), \(W=2U(m)\), \(\lambda=H/W,\ \nu=S/W\), \(C=c+1,\ D=d+1\), \(F=CD\). The exact local data are
\[
 H=829802986342182461916696785540550,\quad
 S=2189772578791458506255436015000,\quad
 W=829809347541467592811706161561600.
\]
In particular \(H<2^{110},S<2^{101}\), \(v_2(H)=1,v_2(S)=3,v_2(W)=24\), \(W\) has only prime factors \(2,5,19\), and \(\lambda>0.98\).

The [high-prime sign requirements](v2-eleven-high.md) give \(F\ge\lfloor S/(W-H)\rfloor+1=345\) and \((\lambda+\nu/F)L_q^2>1\), hence \(q\le118{,}270{,}563\). At \(q\ge q_0=521{,}792\) the latter gives \(F\le688\); \(q_0\) is the least integer with \(\lambda L_{q_0}^2\le(1+\lambda)/2\). All endpoints are located by exact rational binary search in the checker.

## A two-integer fringe

Fix \(C,D\). The zero-tail gap is \(g=1-\lambda-\nu/F>0\). In the finite \(q^{-1}\) expansion of \(\lambda h_q(c)+\nu S_q(c)/D\), the constant term is \(\lambda+\nu/F\); the first nonconstant coefficient is \(n=\lambda c/C+\nu/F>0.49\). All subsequent coefficients lie between 0 and \(n\). Thus the positive \(q\)-tail lies between \(n/q\) and \(n/(q-1)\), which forces \(q\ge q_*=n/g\). The remaining gap is at least \(g(q-1-q_*)/(q-1)\). At a solution the \(r^{-1}\) tail has every coefficient below 1, since its constant term is the \(q\)-expression strictly below 1 and the coefficients decrease. The \(r\)-tail is therefore below \(1/(r-1)\). If \(q\ge q_*+2\), then \(q-1-q_*\ge1\), so
\[
 r-1< g^{-1}(q-1)\le q(q-1)/n,\qquad r\le3q^2 .
\]
The second inequality uses \(q\ge q_*=n/g\), and the final comparison uses \(n>0.49\). We now exclude every such solution without scanning \(r\).

Use the [local tail normalization](v2-eleven-high.md): after scaling by \((u-1)^2/u^e\), the \(H\)-factor has correction \(u^{-e}\) and absolute bound \(u^2(e+1)\); the sigma factor has correction \(-(u-1)u^{-e}\) and absolute bound \(u^2\). The exact or frozen bounds can be used during telescoping.

* If \(c,d\ge11\), then \(C,D\le688/12<64\). Freeze both tails. The frozen integer is nonzero because its \(H\)-term has valuation 1 and the other two terms have valuation at least 5 and 28. The \(q\)-error is bounded by
\[
 (2^{116}r^2+2^{101}qr^2)/q^c<9\cdot 2^{-10}+9\cdot 2^{-7},
\]
using \(q>2^{18}\) and \(r\le3q^2\). The \(r\)-error is bounded by \((2^{116}q^2+2^{101}q^2r)/r^d<2^{-46}+2^{-43}\), since \(r>q>2^{18}\). Their sum is below 1.
* If \(c\le10\), then \(D\ge\lceil345/11\rceil=32\) and \(d\ge31\). Freeze only \(r\); the omitted term is bounded by \((2^{115}+2^{102}r)q^c/r^d<2^{-263}+2^{-258}\). A zero frozen integer forces \(r\mid WCD\) by reduction modulo \(r\), impossible since \(r>q>688\), \(CD\le688\), and \(W\) has only the indicated prime factors.
* If \(d\le10\), then \(c\ge31\), and \(r^d\le3^{10}q^{20}<2^{16}q^{20}\). Freeze only \(q\). The error is at most \((2^{115}+2^{102}q)r^d/q^c<2^{-67}+2^{-62}\); modulo \(q\), a zero frozen integer would force \(q\mid WCD\), again impossible.

Thus only \(\lceil q_*\rceil\le q\le\lceil q_*+2\rceil-1\) needs exact testing, intersected with the high domain and the strict product bound. This contains at most two consecutive integers. The [checker](verify_v2_nineteen_high.js) sieves each interval with primes through 11,000 and recovers \(r\) from the [exact last-base ceiling](v2-eleven-high.md). It asserts 1,850 ordered exponent patterns, 500 nonempty fringes and 1,000 fringe integers, of which 67 pass primality and the penultimate sign. There are 40 positive last gaps and 17 ordered odd last-base ceilings; none passes even the necessary congruence \(r\mid H(mq^c)+\sigma(mq^c)\).
