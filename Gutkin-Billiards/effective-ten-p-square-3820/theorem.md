# Effective irreducibility at the odd indices 10p²−1

December 18, 2026. Independently cold audited. All threshold inequalities are explicit; no external review or priority claim.

**Theorem.** For every prime \(p\ge10^{40}\), the primitive reduced odd Gutkin polynomial at index \(n=10p^2-1\) is irreducible over the rationals. In particular this covers the formerly untreated progression \(p\equiv1\pmod8\) with exponent two for all sufficiently large primes, by an explicit bound rather than a sweep. It does not claim the smaller primes in this progression, higher powers, or general Gutkin irreducibility.

Put \(m=5p^2\) and \(N=n-1=2(m-1)\). Suppose the polynomial has grouped nontrivial factors, and let \(1<L\le M\) denote their coprime positive integer leads, with \(LM=m-1\). We use the [odd evaluator 3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md), the [two-sided height window 3637](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md), the [half-successor Newton degrees 3795](https://github.com/blakestone-x/math/blob/dd2d889a30201e09409c2e39b623ae02cf6040cc/Gutkin-Billiards/odd-half-successor-newton-packets-3795/theorem.md), and the [refined lead congruence 3799](https://github.com/blakestone-x/math/blob/805acae49d8f5dba211c799159421825dab765f9/Gutkin-Billiards/odd-refined-evaluator-and-two-adic-packets-3799/theorem.md).

## Packet-height and arithmetic constraints

The order of \(L\bmod p\) divides \(8\). Indeed \(L^N\equiv1\bmod m\) and \(N\equiv8\bmod(p-1)\). For orders 1 or 2, LTE and \(p\nmid N\) give \(p^2\mid L-1\) or \(L+1\), impossible since \(1<L\le\sqrt{5p^2-1}\). In order 4, the same argument gives \(p^2\mid L^2+1\). Put \(v=(L^2+1)/p^2\in\{1,\dots,5\}\). Then \(v(5p^2-1)=5L^2+5-v\), so \(L\mid 5-v\). For \(v<5\), this gives \(L\le4\), impossible; for \(v=5\), it gives \(L=M\), contrary to coprimality. Thus \(L\) must have order 8 and \(p^2\mid L^4+1\).

Define the integer \(J=(L^3-M)/p^2\), which is integral because
\[
 L^4+1=L(L^3-M)+5p^2
\]
and \(p\nmid L\). We have \(\gcd(L,J)=1\) by \(\gcd(L,M)=1\). Write \(L^4=-1+w\), with \(p^2\mid w\). The order implies \(N/4\) even, and \(N/4\equiv-1/2\bmod p\); expanding \((-1+w)^{N/4}\) modulo \(p^3\) gives \(L^N\equiv1+w/2\). The refined evaluator \(L^N\equiv1+2m\eta\bmod p^3\), \(\eta\in\{0,1\}\), therefore gives
\[
 L^4+1-20\eta p^2\equiv0\bmod p^3,\qquad
 LJ\equiv20\eta-5\bmod p. \tag{1}
\]

Let \(d\) be the degree of the factor with lead \(L\). The odd-prime Newton theorem, at the ten residual \(10\)-th roots (over an unramified splitting extension), gives one width \(p(p-1)\) at every center; the other widths are \(p\) away from \(\pm1\), and \(p-3,p-1\) at these two centers. Frobenius grouping only sums these degrees. Thus
\[
 d=Bp^2+E,\qquad 0\le B\le10,\qquad |E|\le10p+4.
\]
The height window gives \(H-d\in[0,5]\), where \(H=n\log L/\log(n/2)\). Indeed \(H-d=(\log F(1)-\log\rho(F))/\log(n/2)\), \(1\le F(1)\le n(n^2-1)/24<n^3\), and \(1/2<R_n\le\rho(F)\le1\); for our primes even the coarse \(\log(2n^3)/\log(n/2)<5\) suffices. Also \(d\le H < n/2\) by \(L^2\le m-1<n/2\). These inequalities force \(B\le5\). More explicitly, setting \(\epsilon=3\log m/p\), they give
\[
 \big|\log L-(B/10)\log m\big|\le\epsilon: \tag{2}
\]
indeed \(|H/n-B/10|\le(10p+10)/(10p^2-1)\le2/p\), and the difference between \(\log(n/2)\) and \(\log m\) is less than \(1/m\).

## Excluding every packet sector

If \(B\le3\), (2) gives \(L^4\le m^{6/5}e^{4\epsilon}\). Hence \(|L^4+1-20\eta p^2|<p^3\) and (1) forces equality to zero. Reducing modulo \(L\), \(5p^2\equiv1\bmod L\) implies \(L\mid1-4\eta\), impossible since \(L>3\) (already \(p^2\mid L^4+1\)).

If \(B=4\), then (2) gives \(L\le4p^{4/5}\), \(L\ge p^{4/5}/2\), and \(M\le10p^{6/5}\). Furthermore
\[
 |L^5/(25p^4)-1|\le10\epsilon
\]
by \(5\epsilon\le1\) and \(|e^u-1|\le2|u|\) for \(|u|\le1\). Consequently
\[
 |J^2-25L|
 \le 25L\,(10\epsilon)+2L^3M/p^4+M^2/p^4
 \le 1000 p^{4/5}\epsilon +1280 p^{-2/5}+100p^{-8/5}<1.
\]
Both are integers, so \(J^2=25L\), contradicting \(\gcd(L,J)=1\) and \(L>1\).

If \(B=5\), put \(t=J-5L\). By (2), \(L\le5p\) and \(|L^2-m|\le4m\epsilon\). Thus
\[
 |t|\le L|L^2-m|/p^2+M/p^2\le 300\log m+5.
\]
Modulo \(p\) the integer \(L\) is a common root of \(X^4+1\) and \(5X^2+tX+5-20\eta\), by (1). Their integer resultant is nonzero, since \(X^4+1\) is irreducible over the rationals and the second polynomial has degree two. On each root of \(X^4+1\), the latter polynomial has magnitude at most \(20+|t|\), so the resultant has magnitude at most \((300\log m+25)^4<p\). This is incompatible with divisibility by \(p\).

For transparency, the numerical inequalities throughout follow uniformly for \(p\ge10^{40}\): at \(P=10^{40}\), \(\log(5P^2)<187\), \(P^{1/5}=10^8\), and \((300\cdot187+25)^4<10^{20}\). The ratios of all the indicated fixed powers of \(\log(5p^2)\) to their positive powers of \(p\) decrease on this range by differentiation. In the first sector use \(e^{4\epsilon}<2\) and \(2\cdot5^{6/5}p^{-3/5}+p^{-3}+20p^{-1}<1\). This makes the explicit threshold independent of any finite factorization or search. The argument uses the existing exact odd-prime local packet and archimedean machinery, not an unrestricted density or priority claim.
