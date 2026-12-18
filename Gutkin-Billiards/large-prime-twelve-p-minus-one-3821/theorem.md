# A stricter lead-power gate closes the odd family 12p−1 for large primes

December 18, 2026. Independently cold audited.

**Theorem.** For every sufficiently large prime \(p\), the primitive reduced odd Gutkin polynomial at \(n=12p-1\) is irreducible over \(\mathbb Q\). A threshold is computable from the explicit packet and height estimates below. This goes beyond the earlier degree-sector reduction, which still allowed degree \(5p-1\). It does not assert a result for every smaller prime or for prime powers.

More generally, fix \(c\ge2\), let \(m=cp\), \(n=2m-1\), and consider a grouped factorization at primes \(p\nmid 2c\). Write \(1<L\le M\) for its relatively prime leads, \(LM=m-1\), and \(d\) for the degree of the \(L\)-factor. Let \(r\) be the order of \(L\) modulo \(p\), and let \(u=r,\sigma=1\) for odd \(r\), \(u=r/2,\sigma=-1\) for even \(r\). For all sufficiently large \(p\), necessarily \(d=bp-s\) with \(1\le b<c,\ s\in\{0,1,3,4\}\), and
\[
                           b(u-1)\ge4c. \tag{1}
\]
The order restriction is \(r\mid\gcd(2(c-1),p-1)\).

## Packet and height consequences

The [odd half-successor Newton packet result](https://github.com/blakestone-x/math/blob/dd2d889a30201e09409c2e39b623ae02cf6040cc/Gutkin-Billiards/odd-half-successor-newton-packets-3795/theorem.md) gives degrees \(d=bp-s\) with \(s=3\epsilon+\eta\in\{0,1,3,4\}\), according to selection of the initial \(+1,-1\) packets, with all other widths multiples of \(p\). The [two-sided height window](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md) gives \(d\le n\log L/\log(n/2)\le d+O(1)\); the constant is explicit since \(F(1)\le n(n^2-1)/24\) and \(R_n>1/2\). By \(L^2\le m-1\) this gives \(1\le b\le c\) and
\[
 \log L=\frac{b}{2c}\log m+O_c(\log p/p). \tag{2}
\]
The [odd evaluator](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md) gives \(L^{n-1}\equiv1\bmod m\), hence \(r\mid\gcd(2(c-1),p-1)\).

If \(b=c\), write \(T=m-L^2=O_c(\log p)\) by (2). Since \(L^2\equiv -T\bmod p\), the cyclotomic polynomial of the order of \(L^2\) modulo \(p\) has value at \(-T\) divisible by \(p\). Its degree is bounded in terms of \(c\), so its absolute value is \(<p\) for large \(p\). It follows that \(-T=\pm1\). But \(T\equiv1\bmod L\) and \(L\to\infty\), so \(T=1\), which forces \(M=L\), impossible. Thus \(b<c\).

## Refined congruence and the extra power in (1)

By the [refined lead evaluator](https://github.com/blakestone-x/math/blob/805acae49d8f5dba211c799159421825dab765f9/Gutkin-Billiards/odd-refined-evaluator-and-two-adic-packets-3799/theorem.md), \(L^{n-1}\equiv1+2m\eta\bmod p^2\). Write \(L^u=\sigma+w_0\), with \(p\mid w_0\). Since \(\sigma^{(n-1)/u}=1\) and \((n-1)/u\equiv-2/u\bmod p\), binomial expansion modulo \(p^2\) yields
\[
                    L^u-\sigma+\sigma\eta u m=p^2 w
                    \qquad (w\in\mathbb Z). \tag{3}
\]
All orders and coefficients here belong to finite sets depending only on \(c\).

First \(bu>4c\). If \(bu<4c\), (2) gives \(L^u=o(p^2)\), so \(w=0\) for large \(p\); reduction of (3) modulo \(L\) and \(m\equiv1\bmod L\) gives \(\eta u=1\), hence \(u=1\) and \(L=1-m\) or \(L=m-1\), both impossible. If \(bu=4c\), (2) gives \(w\to c^2\) and hence \(w=c^2\). Modulo \(L\), (3) then gives \(\sigma(\eta u-1)=1\), using \(L\to\infty\). For \(\sigma=1\) this requires \(u=2\), whereas \(b\le c\) and \(bu=4c\) imply \(u\ge4\). For \(\sigma=-1\) it requires \(\eta=0\); then \(L^u=m^2-1=L M(m+1)\), contradicting \(\gcd(L,M)=1\). This proves the strict first gate.

Now multiply (3) by \(c^2\) and reduce modulo \(L\), where \(c^2p^2\equiv1\) and \(m\equiv1\):
\[
                  w\equiv\sigma c^2(\eta u-1)\pmod L. \tag{4}
\]
By the strict gate, \(w\to+\infty\) via (2) and (3). If \(b(u-1)<4c\), the same asymptotic gives \(w=o(L)\). This contradicts (4), since its right side is bounded across all options. Thus (1) holds. The finitely many options and explicit height error in (2) make all the large-\(p\) conditions effective.

For \(c=6\), \(r\mid10\) implies \(u\le5\), while \(b<c\) gives \(b\le5\). Hence \(b(u-1)\le20<24=4c\), excluding every factor. No extra order hypothesis is required. No external review or priority claim.
