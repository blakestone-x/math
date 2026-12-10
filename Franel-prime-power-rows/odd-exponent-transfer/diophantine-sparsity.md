# A Diophantine sparsity theorem for higher Franel exponents

Let \(a<p\), \(p\) odd prime, \(q\ge3\). Among \(a\le X\), **at most \(O(X^{0.719})\) multipliers can have any integer branch root \(m\ge2\) at any such \(p,q\)**. Among prime multipliers the bound is \(O((\log X)^2)\). In particular, a single density-one set of multipliers excludes every such root simultaneously, irrespective of the prime and depth. This theorem concerns higher integer roots; it does not assert an independent nonintegral-root test. A weaker density-one result includes depth two when \(p\ge a(\log a)^2\) or \(k\ge(\log a)^2\), with \(k\) as defined below. We do not assert density zero for unrestricted depth-two exceptions.

## A prime-independent shrinking target

Any remaining root at any depth \(q\ge2\) has odd \(a>301,\ m\ge24\) by [814](second-depth-301.md) and [the exponent-height theorem](exponent-height.md). Put \(U=p^{q-1},\ k=a-2j,\ t=k/a,\ x=\pi/(2m)\), where \(j\) is the last equal adjacent sign pair. Let \(C(s)=-\log\cos s\), \(D(s)=((1+s)\log(1+s)+(1-s)\log(1-s))/2\). The prior [entropy bound](tilted-entropy-ceiling.md) and [upper resonance bound](resonance-third-depth.md) give \(0<t<x<1/2\) and
\[
 0<\lambda=m[C(x)-D(t)],\qquad \lambda aU<9+\log U.
\]
Indeed \(a<U\) and \(\log5000<9\). The exponent-height inequality also gives \(p<m^2\). For if \(p\ge m^2\), its right side is at most \(0.7m^2+2(10+\log p)\) since \(m/a<2\). At \(p=m^2,\ (9/8-0.7)m^2>2(10+2\log m)\) for \(m\ge24\) (already true at 24 and increasing); thereafter \(9p/8-2\log p\) increases. This contradicts the height inequality \((\pi^2/8)p<m^2\log2+(m/a)(10+\log p)\).

The key cancellation is the common quartic coefficient of \(D(s)\) and \(C(s)\). Indeed \(D(s)=\sum_{r\ge1}s^{2r}/[(2r)(2r-1)]\), while \(C(s)\ge s^2/2+s^4/12\): integrate \(\tan s\ge s+s^3/3\), obtained from \((\tan s)'=1+\tan^2s\ge1+s^2\). Thus \(D(t)-C(t)\le t^6/[30(1-t^2)]<2t^6/45\). Also
\[
 C(x)-C(t)\ge(x^2-t^2)/2\ge x(x-t)/2 .
\]
It follows, with \(C(x)-C(t)=\lambda/m+D(t)-C(t)\), that
\[
 0<\frac{\pi a}{2}-km=am(x-t)
 < \frac4\pi \frac{m(9+\log U)}{U}+\frac{a}{m^4}.              \tag{1}
\]
Here \((4/45)(\pi/2)^5<1\). **The factor \(m\) in the first term is essential.**

At \(q\ge3\) we have \(U>a^2,\ m<\pi a/2\) and \(m^2>p>a\); by monotonicity of \((9+\log U)/U\), this gives the explicit uniform necessary condition
\[
        0<\frac{\pi a}{2}-km<\frac{19+4\log a}{a}.               \tag{2}
\]
In particular \(km=\lfloor \pi a/2\rfloor\) in every residual case: the right side is less than 1 at \(a=303\) and decreases thereafter. At \(q=2,\ U=p\), the same monotonicity, \(m<\pi a/(2k)\), and \(m^2>p\) make (1) \(O(1/\log a)\) if either \(p\ge a(\log a)^2\) or \(k\ge(\log a)^2\). The exceptional multiplier set satisfying this weaker shrinking target has density zero by equidistribution of the irrational rotation \(\{\pi a/2\}\): for each fixed positive threshold \(\delta\), its upper density is at most \(\delta\), then let \(\delta\) decrease to zero.

## Count the reduced approximants, then their multiples

In \(Y\le a<2Y\), (2) puts all rational numbers \(km/a\) in an interval of length \(O((\log Y)/Y^2)\) below \(\pi/2\). Fractions with reduced denominators \(<2Y\) differ by at least \(1/(4Y^2)\) when distinct, so there are only \(O(\log Y)\) **distinct reduced fractions**. If \(a\) is prime, its reduced denominator must equal \(a\) (the alternative denominator one cannot approximate the noninteger \(\pi/2\)). Each fraction gives at most one prime \(a\); summing the dyadic intervals proves the \(O((\log X)^2)\) assertion with no quantitative irrationality estimate.

For arbitrary \(a\), write the fraction as \(u/d\) in lowest terms. We use only the established [Zeilberger–Zudilin, Moscow J. Combin. Number Theory 9 (2020)](https://msp.org/moscow/2020/9-4/moscow-v9-n4-p06-s.pdf) upper bound \(\mu(\pi)<7.104\). It implies \(\lvert\pi/2-u/d\rvert\gg d^{-7.104}\), since \(2u/d\) has reduced denominator at most \(d\). Thus \(d\gg(Y^2/\log Y)^{1/7.104}\), and each fraction contributes only \(O(Y/d)\) multiples of its denominator in this range. Summing gives \(O(Y^{1-2/7.104}(\log Y)^{1+1/7.104})=O(Y^{0.719})\); dyadic summation proves the result. This count makes no assumption on distribution of primes in short intervals.

## Reproducible initial sieve

The accompanying exact sieve checks every odd \(303\le a\le10^6\). It uses a 96-bit outward Machin interval for \(\pi\), checks the unique floor, and conservatively replaces \(\log a\) by \((7/10)\lceil\log_2 a\rceil\). Exactly 290 multiplier indices pass this necessary test, 93 of them already covered by the depth-three proof through 10001. The 197 larger passing indices are candidates, **not** actual zeros. Depth two is not tested by this finite sieve. The theorem and asymptotic bounds do not depend on this sample.

[Exact sieve](verify-diophantine-sparsity.cjs) / [output](diophantine-sparsity.out).