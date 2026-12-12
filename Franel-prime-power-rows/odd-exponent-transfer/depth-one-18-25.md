# Full rational Franel roots at multipliers 18 through 25

For \(18\le a\le25\), every prime \(p>a\), branch \(0\le e<p-1\), and **every depth** \(q\ge1\), the [Franel full-row transfer](all-full-row-prime-isolation-775.md) has exactly the following rational zeros in \(\mathbb Z_p\):
* \(0\) exactly when \(e\) is odd, or when \(e\) is even and \(\sum_{k=0}^{a-1}\omega(\binom{a-1}{k})^e=0\) as a cyclotomic integer. The latter cannot occur for odd \(a\) and is an exact cyclotomic divisibility test, not just a vanishing sum modulo \(p\).
* \(1\) exactly when \(h_j^{e-1}\equiv(-1)^{(j-1)(e-1)}\bmod p\) for every \(j=1,\ldots,a\), where \(h_j=\binom{a-1}{j-1}\).

Depths \(q\ge2\) are covered by [the second-depth theorem and its dependencies](second-depth-301.md), the zero test at 0 is [798](general-eventual-rational-798.md), nonintegral rationals are excluded by [802](odd-prime-windows-802.md) and negative integers by [783](three-integer-roots-783.md). The new work is at depth one. No irrational-zero conclusion is intended.

Set \(Q=2^{a-1}\). By [808](linear-integer-ceiling.md), the positive integers requiring a depth-one check are \(1\le m<a/2\). Put \(r=(e-m)\bmod(p-1)\), \(s=r\bmod2\). For \(1\le j\le b=\lceil a/2\rceil\) use the reflected half-row weights \(w_j=\omega(h_j)^r\) and multiplicities \(\alpha_j=1\) if \(2j-1=a\), otherwise 2. Every prime is covered in one of the following disjoint regimes.

### \(a<p<8a^2\): direct cyclotomic projection, no real-phase assumption

Choose a primitive \(g\bmod p\), compute \(h_j=g^{k_j}\bmod p\), and identify \(\omega(g)\) with a formal primitive \((p-1)\)-th root of unity. For each divisor \(d\mid p-1\), choose \(r=(p-1)/d\bmod(p-1)\). Every other exponent of the same order on \(\omega(g)\) is \(r u\bmod(p-1)\) for a unit \(u\bmod d\) and gives a Galois conjugate value with the same local parity. Indeed the unit on \(\mu_d\) extends to an automorphism of the ambient cyclotomic field; if \(r\) is odd, \(d\) is even and all such \(u\) are odd. Thus one order class at a time exhausts every branch. Standard phases at \(m=1\), identified in \(\mathbb F_p^\times\), give exactly the ordinary unsigned constant or global alternating zero binomial identity, so are retained.

For the other classes the cleared moment discrepancy is the value of a polynomial with ordinary **integer** coefficients at a primitive root of unity. To exclude zero, take a prime \(\ell\equiv1\bmod(p-1)\), \(\ell\ne p\), and choose a primitive \((p-1)\)-th root \(Z\in\mathbb F_\ell\). A nonzero reduction with weights \(Z^{k_j r u}\), even in just one conjugate embedding, excludes the whole class. The coefficient on each weight is \(\alpha_j\) times the unnormalized signed or unsigned child block sum minus \(2^{a(p-1)m}h_j^m\) inside the same multiplicity. The checker generates the row modulo \(\ell\) by tracking unit and \(\ell\)-adic valuation in the consecutive-binomial recurrence; **every generated coefficient** is also checked independently against factorial Lucas digits. It uses an additional auxiliary field whenever all embeddings tested in one field give zero. This is an exclusion computation for the actual complex phases, not a search over real signs or just modulo \(p\).

### \(p\ge8a^2\): all primes, finitely many sign and size tests

The [large-prime first-depth theorem](large-prime-first-depth.md) forces real phases. Normalize the central phase to \(+1\), overtesting all possible remaining left signs. All ordinary root-1 cases are covered by that theorem except possibly even \(a\), signed local parity. For each vector let \(L=\sum_{j=1}^b\alpha_j w_j h_j^m,\ M=L/Q^m\). The exact sieve below covers arbitrary primes; its stopping bounds are mathematical inequalities, not an imposed finite prime cutoff.

1. At even \(a\), signed \(m=1\), the normalized child is positive (the center-alternating half moment dominates the exterior). Its full modulus is \(\le3/\sqrt{ap}\), and Lucas gives \(p\mid L\) as in the large-prime theorem. Thus only positive \(L\), prime divisors \(8a^2\le p\le L\), and \(ap L^2\le9Q^2\) need testing.
2. At odd \(a,\ m\ge2\), signed parity can work only if the parent integer \(L\) vanishes exactly by that same theorem. The code certifies that no such sign vector has \(L=0\) for these multipliers/exponents.
3. At unsigned \(m=2\), the normalized child (central sign \(+1\)) is between \(S-Q^{-10}\) and \(S\), with \(S=4^{-N}\binom{2N}{N}\), \(N=ap-1\). In fact the exterior correction is at most \(2ap\,x_p^2 e^{-p/a}\le2e^{-p/a}<Q^{-10}\) by the large-prime tip bounds. The central mass dominates so \(M>0\). As \(e\) is even, \(p\mid L\): each of the \(p\) terms of an unnormalized child block reduces to the same \(w_j h_j^m\bmod p\) by Lucas; the normalizer is a unit. The Wallis inequalities \(\sqrt{2/[\pi(2N+1)]}\le S\le1/\sqrt{\pi N}\) imply
\[
 2ap-1\ \ge\frac{2}{\pi(M+Q^{-10})^2},\qquad
 ap-1\ \le\frac{1}{\pi M^2}.
\]
The checker encloses \(\pi\) by outward-rounded Machin alternating sums and checks all integral primes in these narrow rational intervals which divide \(L\). For fixed \(a\) these upper and lower bounds include all possible matching primes.
4. At even \(a,\ m=2\), signed parity, the child is positive and at most \(3x_p^2\le3/(ap)\): each increasing alternating outside block is bounded by its tip squared, and the central block by \(x_p^2\). Hence test \(p\le3Q^2/(aL)\) for \(L>0\).
5. In the remaining cases \(m\ge3\) (unsigned, or even multiplier signed), the normalized child is positive by central dominance as in the large-prime theorem. Its modulus is at most \(x_p^{m-1}\le(ap)^{-(m-1)/2}\). Thus test primes \(p\ge8a^2\) until \(L^2(ap)^{m-1}>Q^{2m}\) for each positive parent numerator. The earlier exact signed-odd test was performed before discarding nonpositive \(L\).

### Certificate

[Standalone verifier](verify-depth-one-18-25.cjs) and [recorded output](depth-one-18-25.out). Across 4,081 small primes counted separately by multiplier, 569,777 exponent/order classes were processed, including 4,083 standard first-moment classes. Only 33 nonstandard classes survived the first auxiliary field and none survived the second. In the large-prime regime 118,272 normalized parent sign profiles were checked; no odd signed higher-moment parent vanished. The size/divisibility bounds left 543,560 profiles, all from case 5, with largest prime 55,871. Their two independent Lucas reductions left 5,270 after 101, 71 after 103, 2 after 107 and none after 109. The analytic split and prime cutoffs are essential to the all-prime conclusion.
