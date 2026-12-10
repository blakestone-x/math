# Prime divisibility at many separated Lucas bands

Take an odd multiplier \(3\le a<p\), odd prime \(p\), \(P=p^q,\ U=P/p,\ q\ge1\). In signed local parity write the unnormalized child at integer \(m\ge2\) as
\[
 H_P=\sum_{i=0}^{a-1}w_i\sum_{k=0}^{P-1}(-1)^k {aP-1\choose iP+k}^{m}
\]
with roots of unity \(w_i\) in the cyclotomic integer ring. The following exact divisibility does not need the phases to be real, symmetric or of bounded conductor. For **every odd divisor \(v\mid a-1\)**, all primes in
\[
             \frac{(a-1)P}{v}<\ell<\frac{aP}{v}                  \tag{1}
\]
divide \(H_P\) in that ring. The bands are pairwise disjoint. At a normalized transfer root, \(H_P=2^{ma(P-U)}H_U\), so their product divides \(H_U\) too.

Indeed \(b=(a-1)/v,\ \ell=bP+s,\ 0<s<P/v\), and \(aP-1=v\ell+d\) with \(d=P-1-vs\in[0,P)\). Since \(a,P,v,\ell\) are odd, \(d\) is odd. Here \(\ell>P>a>v,\ d<\ell\). By Lucas the nonzero terms modulo \(\ell\) are supported on the strips \(i\ell+k,\ 0\le i\le v,\ 0\le k\le d\); their residues are \(\binom vi\binom dk\). The entire strip is in block \(ib\), since its local positions extend from \(is\) to \(P-1-(v-i)s\). Hence each strip sum separately vanishes by pairing \(k,d-k\), with identical binomial magnitudes and opposite signs. For \(v<w\le a-1\), \((a-1)w\ge(a-1)(v+1)>av\) since \(v<a-1\), proving disjointness. The transfer power of 2 is a unit mod all band primes.

## Short-interval mass

Write \(S(a)=\sum_{v\mid a-1,\ v\ {\rm odd}}1/v\). Suppose the signed profile starts with exactly \(h\) alternating phases, counting the first phase; thus the first mismatch from its initial alternation is at block \(h+1\). At the roots under consideration \(1\le h\le(a-1)/2\): full alternation of the left half and reflection would give the global alternating reference, which cannot be a root. Use the stronger first band \((a-h)P<\ell<aP\) from [the first-run theorem](first-last-sign-runs.md) in place of \(v=1\). Its same proof works for complex phases, since all terms in the first support strip have a common coefficient times the global alternating sign and the reflected strip has the same contribution for the symmetric Franel phases. It is disjoint from the bands \(v\ge3\). Let \(\Delta\) be this augmented prime product. Uniformly as \(p\to\infty\) at \(q\ge2\),
\[
       \log\Delta\ \ge (1-o(1))\,P[\,h+S(a)-1\,].                 \tag{2}
\]
The same bound holds at \(q=1,\ p\ge a^{17/13+\eta}\) for fixed \(\eta>0\).

Here are the details for the divisor summation in (2). We use the same [Guth–Maynard](https://arxiv.org/abs/2405.20552) consequence as in [the one-band theorem](quadratic-prime-region.md): for fixed \(\theta>17/30\), uniform Chebyshev prime mass \((1+o(1))y\) on \((x,x+y)\) for \(x^\theta\le y\le x\). For \(q\ge2\) retain divisors \(v\le a^{1/3}\). Then \(x=(a-1)P/v,\ y=P/v\); \(P\ge a^2\) gives \(y\ge x^{5/8}\) by \(y^{3/8}\ge a^{5/8}\). The first band also meets that condition, or can use the cited one-band proof. For \(q=1\), choose \(0<\delta<\min(1/3,\eta/2)\) and retain \(v\le a^\delta\). Then \(y\ge a^{17/13+\eta-\delta}\), so \(y\ge x^\theta\) for \(\theta=(17/13+\eta-\delta)/(1+17/13+\eta-\delta)>17/30\). Again the first band meets the bound. If the first-run interval has length \(hP\), it starts at \(x=(a-h)P\ge aP/2\), and contains its full length by the same short-interval theorem. All errors are uniform because the least \(x\ge P\to\infty\).

The omitted reciprocal sum is \(o(1)\) as \(a\to\infty\): it is at most \(a^{-\delta}\tau(a-1)\), with the usual elementary bound \(\tau(N)\ll_\varepsilon N^\varepsilon\) (for large prime factors \(r\), \(j+1\le2^j\le r^{\varepsilon j}\); the finitely many small primes cost a bounded product of \(\sup_j(j+1)/r^{\varepsilon j}\)). If \(a\) remains bounded, all its bands meet the short-interval bound once \(p\) is large. Splitting at any sufficiently large fixed multiplier gives the asserted uniform estimate, including mixed sequences.

## Height and the new congruence families

Let \(j\) be the last discrepancy from the *centered* global alternating reference, \(k=a-2j,\ t=k/a,\ R=e^{-D(t)},\ G=\cos(\pi/(2m))\), with \(D(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2\). Put \(B=h+S(a)-1\).
* At \(q\ge2\), a higher root must satisfy
\[
      p[\,k^2+(4/\pi) Bk\,]\le(2\log2+o(1))a^2.                 \tag{3}
\]
All other positive, negative and nonintegral cases are covered exactly as in [the exponent-height theorem](exponent-height.md). In particular a violation of (3), with fixed positive asymptotic slack, gives the standard **complete rational** classification at \(q\ge2\).
* At \(q=1\), for **odd multipliers and signed higher integral roots only**, under \(p\ge a^{17/13+\eta}\),
\[
                p[\,k^2+4 B\,]\le(2\log2+o(1))a^2.               \tag{4}
\]
Thus already \(p\ge(2\log2/5+\epsilon)a^2\) excludes all such roots at sufficiently large \(p\). This does not classify other depth-one parities, negative or nonintegral roots.

For (3), substitute (2) for the original band in the proof of [the exponent-height theorem](exponent-height.md). Explicitly its nonzero ordinary integer parent is divisible by \(\Delta\), and comparison to the child gives
\[
 (1-o(1))\,Bp/(ma)+p\pi^2/(8m^2)\le\log2+o(1).
\]
Its \(m^2\gg p\) bound makes the additive error vanish; \(m<\pi a/(2k)\) gives (3). Boundedness of the first summand allows the relative error to be incorporated in the displayed additive \(o(1)\).

For (4), the [depth-one barrier](depth-nonrepetition.md) implies \(G<R\) at a root (small multipliers are closed). The [no-common-bisection theorem](no-common-bisection.md) makes the parent \(H_1\) nonzero. It need not be an ordinary integer. Nevertheless \(j\) is exactly the same for every algebraic conjugate, because every comparison with the centered phase times a sign is preserved under field automorphisms. With normalized peak at most 1, the last normalized tip is at most \(R^{ap}\) and the earlier tips decay by at least \(e^{-2}\) per block, since \(p>a\). The ordinary Fourier moment is at most \(G^{m(ap-1)}\le2R^{map}\); the paired outer corrections add at most \(4R^{map}/(1-e^{-2m})<5R^{map}\). This proves for *each* conjugate the normalized-child bound
\[
              |\sigma(H_1)|<7\,2^{m(a-1)}R^{map}.
\]
As \(\Delta\) divides this nonzero algebraic integer, taking norms gives \(\Delta\le\max_\sigma|\sigma(H_1)|\). It follows that
\[
  pD(t)+\frac{\log\Delta}{ma}<\log2+\frac{\log7}{ma}.
\]
If \(p\to\infty\) along candidate roots then \(a\to\infty\) by the explicit fixed-multiplier prime bound. Now \(D(t)\ge t^2/2,\ m<a/2\) by the first-depth ceiling. Inserting (2) proves (4); again the boundedness of \(pB/(ma)\) absorbs its relative error uniformly. The exact last norm inequality does not require a short-interval asymptotic.

For every \(\epsilon>0\), there is an odd modulus \(M\) such that, along **all odd multipliers \(a\equiv1\bmod M\)**, all sufficiently large primes \(p\ge\epsilon a^2\) already yield the complete rational classification at \(q\ge2\), and exclude all odd signed higher integer roots at \(q=1\). Indeed choose a fixed product \(M\) of odd primes with \(\sum_{v\mid M}1/v=\prod_{r\mid M}(1+1/r)\) large enough in (3) and (4); such products are unbounded by divergence of the prime reciprocals. Then \(B\ge S(a)\ge\sum_{v\mid M}1/v,\ k\ge1\). The depth-one short-interval condition holds eventually in the quadratic range, for example with \(\eta=1/10\). This is not a uniform \(o(a^2)\) cutoff over unrestricted multipliers.

[Independent strip geometry and residue tests](verify-lucas-bands.cjs) / [replay](lucas-bands.out). No priority or sharpness assertion.